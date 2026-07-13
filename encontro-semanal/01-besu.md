# Sessão 01: Hyperledger Besu - Redes Privadas e Consenso IBFT 2.0

**Data do Encontro:** xx/xx/xx
**Objetivo:** Compreender o funcionamento do Hyperledger Besu em ambientes corporativos, a configuração de redes permissionadas e o funcionamento do mecanismo de consenso IBFT 2.0.

---

### Conteúdo para Estudo

Abaixo estão os materiais selecionados para aprofundamento técnico:

* **Fundamentos do Besu:**
    * [Introdução ao Hyperledger Besu](https://medium.com/@yukeshbaski/hyperledger-besu-explained-bc5d37279ab2) — *Artigo*
    * [O que é Hyperledger Besu](https://www.bbchain.com.br/pt/blockchain-blog/apresentando-o-hyperledger-besu-seu-guia-sobre-o-que-é-e-como-funciona-bbchain-blockchainlab) — *Artigo*
    * [Besu para redes públicas](https://besu.hyperledger.org/public-networks) - *Documentação*
    * [Besu para redes permissionadas](https://besu.hyperledger.org/private-networks) - *Documentação*
* **Mecanismo de Consenso:**
    * [Como funciona o IBFT 2.0?](https://goquorum.readthedocs.io/Consensus/ibft/ibft/) — *Explicação Técnica*
    * [Entendendo Tolerância a Falhas Bizantinas (BFT)](https://www.youtube.com/watch?v=_e4wNoTV3Gw) — *Vídeo Educativo*
* **Configuração e Prática:**
    * [Operando e extendendo Hyperledger Besu Ethereum Client](https://www.youtube.com/watch?v=4pCxwuNRaKg) — *Tutorial Passo a Passo*

---

### Atividades de Fixação

> [!NOTE]
> **Laboratório Prático:** Para experimentar estes conceitos em um ambiente simulado com 4 nós validadores usando Docker Compose, consulte a pasta de [Prática 01 (Hyperledger Besu)](../pratica/01-besu/README.md).

#### **Semana A: Arquitetura e Consenso**
1.  **Mecânica do IBFT 2.0:** Com base na documentação oficial, explique o papel dos "Validadores". Por que este mecanismo elimina a necessidade de mineração (Proof of Work) e como isso impacta o consumo de energia da rede?
2.  **Finalidade Imediata:** O que significa dizer que o IBFT 2.0 possui "finalidade imediata" (immediate finality)? Compare esse conceito com a "finalidade probabilística" do Ethereum Mainnet (PoW/PoS).
3.  **Lógica de Tolerância a Falhas:** Se uma rede possui 4 validadores, quantos nós podem ficar offline sem que a rede pare de processar blocos? Utilize a fórmula de tolerância a falhas do IBFT 2.0 ($N = 3F + 1$) para justificar sua resposta.

#### **Semana B: Implementação e Segurança**
1.  **O Arquivo Genesis:** Analise um exemplo de arquivo `genesis.json` para IBFT 2.0. Qual é a função do campo `extraData` e por que ele é crucial para o início da rede?
2.  **Bootnodes e Descoberta:** Explique a importância dos "Bootnodes" em uma rede privada. O que acontece se um novo nó tentar entrar na rede sem conhecer o endereço de um bootnode?
3.  **Permissões (Permissioning):** O Besu permite o controle de acesso tanto em nível de nó quanto em nível de conta (On-chain Permissioning). Descreva um cenário de negócio onde impedir que certas contas transacionem na rede seria um requisito fundamental de segurança.

---
