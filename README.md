# Grupo de Estudos Web3: Arquitetura e Segurança

Este grupo de estudos tem como objetivo aprofundar conhecimentos em **arquitetura e segurança de blockchain**, com foco em soluções industriais, conformidade e tecnologias emergentes de 2026.
Nosso grupo reúne profissionais de nível intermediário que buscam dominar o uso de Hyperledger, auditoria de contratos inteligentes e integração de ativos reais (RWA) ao ecossistema descentralizado.

Com uma abordagem voltada para o mercado corporativo, nossos encontros quinzenais combinam infraestrutura robusta, análise de vulnerabilidades e conectividade entre redes.
Ao final, os participantes estarão aptos a desenhar arquiteturas escaláveis, implementar estratégias de SecOps e integrar agentes de IA a protocolos financeiros.

---

## Estrutura do Estudo

Nosso cronograma está organizado em 15 sessões técnicas, com demonstrações avançadas e foco em implementações de nível de produção:

## Cronograma de Sessões Quinzenais

### Fase 1: Arquitetura Empresarial
* [Sessão 01: Hyperledger Besu - Configuração de redes privadas e consenso IBFT 2.0.](encontro-semanal/01-besu.md) — [(Prática)](pratica/01-besu/README.md)
* [Sessão 02: Privacidade de Dados - Transações privadas e grupos de privacidade.](encontro-semanal/02-privacidade.md)
* Sessão 03: Interoperabilidade - Conexão entre redes privadas e redes públicas (L2s).

### Fase 2: Economia Web3 e RWA
* Sessão 05: DeFi Corporativo - Implementação de AMMs e Pools para ativos internos.
* Sessão 06: Real World Assets (RWA) - Tokenização de ativos sob normas de conformidade.
* Sessão 07: Oráculos e Dados - Integração de APIs legadas com redes blockchain.
* Sessão 08: Pontes (Bridges) - Interoperabilidade entre a rede da empresa e Mainnets.

### Fase 3: Cybersegurança e Auditoria
* Sessão 09: Vetores de Ataque - Reentrancy, Overflow e Manipulação de Oráculo.
* Sessão 10: Ferramentas de Auditoria - Uso do Eagle Audit no CI/CD.
* Sessão 11: Testes de Invariantes - Fuzzing avançado com Foundry.
* Sessão 12: Security Operations (SecOps) - Monitoramento e resposta a incidentes.

### Fase 4: Novas Fronteiras e Deploy
* Sessão 13: AI Agents + Web3 - Integração de agentes autônomos com execução financeira.
* Sessão 14: Hyperledger Fabric - Arquitetura de canais para isolamento total de dados.
* Sessão 15: Cloud & DevOps - Deploy em Kubernetes e monitoramento via Grafana.

### Evento de Encerramento
* Demo Day: Apresentação do projeto final desenvolvido pelos grupos ao longo do ano.

---

## Abordagem

### Teoria
Exploração de soluções industriais e protocolos de segurança avançados, focando em como a tecnologia blockchain resolve problemas de confiança e eficiência em larga escala.

### Prática
Uso extensivo de Docker, ferramentas de auditoria automatizada e frameworks de desenvolvimento como Foundry e Hyperledger Besu para simular ambientes de produção reais.

### Compartilhamento
Discussões técnicas sobre vetores de ataque, conformidade regulatória e o impacto das novas tecnologias de 2026 no desenvolvimento de software empresarial.

---

## Estrutura de Desafios Mensais

Cada mês conta com tarefas práticas, divididas entre operações básicas e configurações complexas.

### Exemplo de Atividades

#### Atividades Fáceis
1. Rodar um nó Besu local via Docker e conectar uma carteira (Metamask).
2. Realizar uma transferência de ativos entre contas na rede privada via CLI.
3. Consultar o estado do consenso via chamadas JSON-RPC.
4. Fazer o deploy de um contrato simples de registro na rede local.

#### Atividades Intermediárias
5. Configurar uma rede com 4 nós validadores distintos usando Docker Compose.
6. Customizar o arquivo genesis.json para definir parâmetros de taxas e permissões iniciais.
7. Implementar um contrato de Whitelist que bloqueia chamadas de endereços não autorizados.
8. Configurar um explorador de blocos privado (BlockScout) integrado à rede Besu local.

---

## Projeto Final (Novembro)

O projeto deve ser realizado em grupos e integrar os três pilares do curso:
* **Arquitetura Escalável:** Utilização de Hyperledger Besu ou Fabric.
* **Segurança Comprovada:** Relatório de auditoria detalhado e testes de fuzzing.
* **Valor de Negócio:** Aplicação prática de RWA, DeFi ou integração com Agentes de IA.

---

## Organização

Este grupo de estudos foi idealizado pela empresa [Venturus](https://venturus.org.br/) e mediado por [Renato Carneiro](https://github.com/rgcarneiro).

---

> *"I’m late, I’m late, I’m late!" - White Rabbit*
