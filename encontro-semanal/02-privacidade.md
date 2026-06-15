# Sessão 02: Privacidade de Dados - Transações Privadas e Grupos de Privacidade

**Data do Encontro:** xx/xx/xx
**Objetivo:** Compreender a arquitetura de transações privadas no Hyperledger Besu utilizando o gerenciador de privacidade Tessera, o funcionamento dos grupos de privacidade, os desafios operacionais dessa abordagem e o cenário atual de depreciação desse modelo em favor de novas tecnologias.

---

### Conteúdo para Estudo

Abaixo estão os materiais selecionados para aprofundamento técnico:

* **Privacidade e Transações Privadas no Besu:**
    * [Conceitos de Privacidade no Besu](https://besu.hyperledger.org/private-networks/concepts/privacy) — *Documentação Oficial (Inglês)*
    * [Como Utilizar Transações Privadas no Besu](https://besu.hyperledger.org/private-networks/how-to/use-privacy) — *Documentação Oficial (Inglês)*
* **Tessera (Gerenciador de Transações Privadas):**
    * [Documentação Oficial do Tessera](https://docs.tessera.consensys.net/) — *Referência Técnica (Inglês)*
    * [Arquitetura de Privacidade do ConsenSys Quorum e Tessera](https://consensys.io/blog/privacy-in-enterprise-blockchain-quorum-and-tessera) — *Blog Técnico / Artigo (Inglês)*
* **Evolução, Depreciação e Futuro da Privacidade:**
    * [Discussão sobre a Depreciação do Tessera no Besu](https://lists.hyperledger.org/g/besu/message/768) — *Discussão da Comunidade (Inglês)*
    * [Introdução a Provas de Conhecimento Zero (ZKPs)](https://ethereum.org/pt/zero-knowledge-proofs/) — *Artigo de Referência Ethereum (Português)*

---

### Atividades de Fixação

#### **Semana A: Conceitos e Arquitetura de Privacidade**
1.  **Separação de Estados (Public vs. Private State):** Como o Hyperledger Besu diferencia o estado público do estado privado em transações que utilizam o Tessera? Explique o conceito de *Privacy Marker Transaction (PMT)* e como ele permite manter o consenso global na rede sem expor os dados reais da transação aos nós não participantes.
2.  **Grupos de Privacidade (Privacy Groups):** O que é um grupo de privacidade (`privacyGroupId`), como ele é identificado e de que forma os participantes gerenciam a adesão de novos membros de maneira segura?
3.  **Fluxo de Transação com Tessera:** Descreva o ciclo de vida completo de uma transação privada, detalhando a interação entre o cliente dApp, o nó Besu, o gerenciador de transações Tessera (e seu enclave criptográfico) e a distribuição do payload criptografado.

#### **Semana B: Desafios, Depreciação e Novas Fronteiras**
1.  **Transição de Orion para Tessera:** Historicamente, o Besu utilizava o Orion como gerenciador de privacidade antes de migrar e padronizar no Tessera. Explique os motivos técnicos e de ecossistema por trás dessa migração.
2.  **Depreciação da Privacidade Nativa no Besu:** A comunidade do Hyperledger Besu anunciou a depreciação e futura remoção do suporte nativo ao Tessera para simplificar o cliente e focar em soluções em camada de aplicação. Quais são os principais argumentos para essa decisão e quais alternativas de privacidade são recomendadas para novos projetos corporativos?
3.  **Desafios Operacionais (DevOps & Resiliência):** Quais são as principais dificuldades e riscos de se operar clusters Tessera em produção (por exemplo, em termos de backup de chaves do enclave, sincronização de estado privado pós-downtime e recuperação de desastres)?

---
