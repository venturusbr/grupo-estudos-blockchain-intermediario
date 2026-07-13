# Prática 01: Rede Hyperledger Besu & Consenso IBFT 2.0

Esta pasta contém uma implementação prática e um guia detalhado para explicar e testar o funcionamento do **Hyperledger Besu** e do mecanismo de consenso **IBFT 2.0 (Istanbul Byzantine Fault Tolerance)**.

Aqui você encontrará a infraestrutura necessária para subir uma rede blockchain privada permissionada com **4 nós validadores** rodando em Docker e os roteiros para responder às questões conceituais da [Sessão 01](file:///Users/vntregc/internal_projects/venturus/grupo-estudos-blockchain-intermediario/encontro-semanal/01-besu.md).

---

## Como Executar a Infraestrutura

### 1. Pré-requisitos
*   **Docker** e **Docker Compose** instalados e rodando.
*   **bash** (Linux/macOS) ou Git Bash (Windows) para rodar o script de setup.
*   `curl` instalado para testar as chamadas RPC (ou utilize o script de testes).

### 2. Configurando o Ambiente
Para gerar as chaves criptográficas exclusivas dos validadores e o arquivo `genesis.json` de forma segura e automatizada, execute o script:
```bash
./setup.sh
```

**O que o script `setup.sh` faz?**
1. Executa o utilitário **Besu Operator** em um container temporário para gerar chaves de 4 nós e RLP-codificar os validadores no arquivo `genesis.json`.
2. Cria as pastas de persistência individuais para cada nó validando.
3. Extrai as chaves geradas e calcula os endereços dos validadores e seus `enodes`.
4. Gera um arquivo `static-nodes.json` para auto-descoberta automática entre os nós.
5. Produz o arquivo `docker-compose.yml` para orquestração da rede local.

### 3. Subindo a Rede
Exporte o UID e GID do seu usuário para evitar problemas de permissões com a escrita dos volumes Docker:
```bash
export UID=$(id -u) && export GID=$(id -g)
```
Em seguida, inicialize os nós em segundo plano:
```bash
docker compose up -d
```
Verifique se todos os nós estão ativos e produzindo blocos:
```bash
docker compose ps
docker compose logs -f
```

### 4. Consultando o Estado via JSON-RPC
Para testar a rede e o mecanismo de consenso, você pode rodar o script de testes que faz chamadas RPC diretamente para os nós:
```bash
./test-rpc.sh
```
*(Nota: O script consulta block numbers, número de peers conectados e lista de validadores ativos).*

---

## Explicações Teóricas e Guia de Respostas

Abaixo estão as respostas fundamentadas na prática montada e na documentação oficial para as atividades propostas:

### Semana A: Arquitetura e Consenso

#### 1. Mecânica do IBFT 2.0 e Fim do Proof of Work (PoW)
*   **Papel dos Validadores:** No IBFT 2.0, um conjunto fixo de nós (chamados **Validadores**) se reveza para propor novos blocos. Para cada bloco, um validador é o *Proposer* (Proponente) e os outros são *Validators* que votam na aceitação daquele bloco. O bloco só é gravado na blockchain quando obtém uma supermaioria de votos (mais de 2/3 dos validadores).
*   **Fim da Mineração:** Como a confiança é delegada criptograficamente para este conjunto fechado e conhecido de validadores (definido no genesis e alterável on-chain), não há necessidade de resolver enigmas matemáticos complexos de desperdício de CPU (Proof of Work).
*   **Impacto Energético:** A rede consome uma fração mínima de energia (semelhante a servidores web convencionais), operando com processamento de CPU quase nulo em repouso e sem exigir placas de vídeo (GPUs) ou ASICs.

#### 2. Finalidade Imediata (Immediate Finality)
*   **O que significa:** No IBFT 2.0, uma vez que um bloco é produzido e recebe as assinaturas de >2/3 dos validadores, ele é considerado **final e imutável**. Não há risco de bifurcação (fork) ou reordenação de blocos.
*   **Comparação com Finalidade Probabilística (Ethereum PoW/PoS):**
    *   **Ethereum (PoW/PoS):** Funciona sob a lógica de *longest chain rule* ou *LMD-GHOST*. É possível que múltiplos blocos sejam propostos ao mesmo tempo em ramificações diferentes. Transações só são consideradas "seguras" após alguns blocos de profundidade (por exemplo, 6 blocos no antigo PoW, ou ~2 epochs no PoS atual), pois a certeza de que a transação não será revertida aumenta probabilisticamente com o tempo.
    *   **IBFT 2.0:** Garante finalidade instantânea. Assim que o bloco é gravado, a transação está liquidada. Isso é essencial para aplicações corporativas (ex: ativos tokenizados e RWA) onde o negócio não pode esperar minutos por uma confirmação probabilística.

#### 3. Lógica de Tolerância a Falhas (Byzantine Fault Tolerance)
A fórmula fundamental de segurança do IBFT 2.0 é:
$$N \ge 3F + 1$$
Onde:
*   $N$ é o número total de validadores na rede.
*   $F$ é o número máximo de validadores que podem falhar (ficar offline ou agir de forma maliciosa).

**Para a nossa rede de 4 validadores ($N = 4$):**
$$4 \ge 3F + 1 \implies 3 \ge 3F \implies F = 1$$
*   **Resposta:** Apenas **1 nó** pode ficar offline ou apresentar comportamento anômalo.
*   Se **2 nós** caírem, a rede ficará com apenas 2 validadores ativos. Como 2 não é maior do que $2/3$ de $N$ (que precisaria ser pelo menos 3 validadores ativos para atingir quórum, $\lfloor (2 \times 4)/3 \rfloor + 1 = 3$), a rede **para imediatamente** de processar novas transações e blocos, garantindo consistência total e impedindo bifurcações.

---

### Semana B: Implementação e Segurança

#### 1. O Arquivo Genesis e o Campo `extraData`
No nosso arquivo `config/genesis.json`, o campo `extraData` desempenha um papel crítico:
*   **Função do `extraData`:** É um valor em hexadecimal que armazena a estrutura **RLP-encoded** do consenso IBFT 2.0 no bloco gênese. Ele contém:
    1.  *Vanity Data* (32 bytes de dados livres, geralmente preenchidos com zeros).
    2.  **Lista de endereços dos validadores iniciais** (os nós autorizados a propor e votar em blocos desde a inicialização).
    3.  Assinaturas de validação (vazias no bloco genesis).
*   **Por que é crucial:** Sem o `extraData` preenchido corretamente, os nós iniciados não saberiam quem são os validadores autorizados para iniciar o protocolo de rodadas (round-robin) e a rede nunca produziria o bloco número 1. O script `setup.sh` cuida dessa RLP-codificação de forma dinâmica.

#### 2. Bootnodes e Descoberta de Peers
*   **O que são Bootnodes:** São nós com endereços IP/DNS e chaves públicas conhecidos e fixos, que servem como pontos de contato iniciais para novos nós que desejam entrar na rede.
*   **Se tentar entrar sem bootnode:** O nó ficará isolado no ambiente de rede. Como ele não sabe onde procurar outros nós no protocolo de descoberta (P2P Discovery - Kademlia/UDP), ele não conseguirá baixar a blockchain nem propagar transações.
*   *Nota Prática:* No nosso laboratório, em vez de configurar bootnodes dinâmicos na linha de comando, utilizamos o arquivo **`static-nodes.json`** montado pelo `setup.sh`. O `static-nodes.json` instrui os nós a tentarem se conectar diretamente e permanentemente aos IPs/nomes de domínio definidos no Compose (ex: `node-1`, `node-2`, etc.), eliminando a dependência de um único nó de inicialização estar ativo no primeiro segundo.

#### 3. Permissões (On-chain Permissioning)
O Hyperledger Besu suporta controle fino de acesso a nível de rede (quais IPs/Nós podem se conectar) e de conta (quais chaves de usuário podem submeter transações).
*   **Cenário de Negócio Clássico:**
    *   *Consórcio Financeiro de RWA:* Imagine uma rede blockchain governada por 4 bancos regulados para transacionar títulos de dívida corporativa tokenizados.
    *   *Necessidade de Segurança:* Devido às regras de Prevenção à Lavagem de Dinheiro (PLD) e Conheça seu Cliente (KYC), nenhuma conta não identificada e não autorizada pode deter ou enviar tokens de ativos.
    *   *Solução:* Um contrato inteligente de **On-chain Permissioning** (como o padrão implementado no Besu) garante que apenas contas cadastradas na Whitelist pelo comitê de governança possam executar transações. Qualquer tentativa de carteira externa de enviar fundos falhará no nível do protocolo, impedindo ataques, vazamento de liquidez e violações de conformidade regulatória.

---

## Roteiro de Teste de Resiliência (BFT)

Quer ver a fórmula $N = 3F + 1$ funcionando ao vivo?

1.  **Monitore a produção de blocos:**
    ```bash
    docker compose logs -f node-1
    ```
    *Você verá mensagens como `Produced block ... with 0 transactions` a cada 2 segundos.*
2.  **Derrube o Nó 4 ($F = 1$):**
    ```bash
    docker compose stop node-4
    ```
    *Aguarde alguns segundos. A rede continua funcionando normalmente! Os nós 1, 2 e 3 (3 nós de 4 totalizam > 2/3) ainda mantêm o quórum necessário.*
3.  **Derrube o Nó 3 ($F = 2$):**
    ```bash
    docker compose stop node-3
    ```
    *Observe os logs. A rede **parou de produzir blocos** imediatamente. Ela detecta que não há validadores suficientes para atingir consenso (>2/3) e entra em estado de espera, preservando a consistência e impedindo bifurcações no estado.*
4.  **Recupere o quórum:**
    ```bash
    docker compose start node-3
    ```
    *Em poucos segundos, os nós se conectam de novo, encontram o quórum de 3 nós ativos, e a blockchain retoma a produção de blocos exatamente de onde parou!*
