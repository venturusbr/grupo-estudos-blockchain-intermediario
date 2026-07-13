# Sessão 02: Privacidade de Dados - Transações Privadas e Grupos de Privacidade

**Data do Encontro:** xx/xx/xx
**Objetivo:** Compreender a arquitetura de transações privadas no Hyperledger Besu utilizando o gerenciador de privacidade Tessera, o funcionamento dos grupos de privacidade, os desafios operacionais dessa abordagem e o cenário atual de depreciação desse modelo em favor de novas tecnologias.

---

### Conteúdo para Estudo

Abaixo estão os materiais selecionados para aprofundamento técnico:

* **Privacidade e Transações Privadas no Besu:**
    * [Conceitos de Privacidade no Besu](https://besu.hyperledger.org/private-networks/concepts/privacy) — *Documentação Oficial (Inglês)*
    * [Criar e gerenciar Grupos de Privacidade](https://besu.hyperledger.org/private-networks/how-to/use-privacy/privacy-groups) — *Documentação Oficial (Inglês)*
    * [Rodando Tessera com o Besu](https://besu.hyperledger.org/private-networks/how-to/use-privacy/tessera) — *Documentação Oficial (Inglês)*
    * [Quickstart: Criando uma rede com privacidade habilitada](https://besu.hyperledger.org/en/stable/private-networks/tutorials/privacy/quickstart/) — *Tutorial Oficial (Inglês)*
* **Contexto Histórico (Orion → Tessera):**
    * [Transações privadas com Besu e Orion](https://www.kaleido.io/blockchain-blog/private-transactions-on-blockchain-with-hyperledger-besu-and-orion) — *Artigo Kaleido (Inglês)*
    * [Guia de configuração de privacidade com Tessera](https://chainlaunch.dev/blog/hyperledger-besu-tessera-privacy-guide) — *Artigo ChainLaunch (Inglês)*
* **Evolução, Depreciação e Futuro da Privacidade:**
    * [Sunsetting Tessera and Simplifying Besu](https://www.lfdecentralizedtrust.org/blog/sunsetting-tessera-and-simplifying-hyperledger-besu) — *Anúncio Oficial LF Decentralized Trust (Inglês)*
    * [Introdução a Provas de Conhecimento Zero (ZKPs)](https://ethereum.org/zero-knowledge-proofs) — *Artigo de Referência Ethereum (Português)*

---

### Atividades de Fixação

#### **Semana A: Conceitos e Arquitetura de Privacidade**
1.  **Separação de Estados (Public vs. Private State):** Com base na documentação de *Conceitos de Privacidade*, como o Hyperledger Besu diferencia o estado público do estado privado em transações que utilizam o Tessera? Explique o conceito de *Privacy Marker Transaction (PMT)* e como ele permite manter o consenso global na rede sem expor os dados reais da transação aos nós não participantes.
2.  **Grupos de Privacidade On-chain vs. Off-chain:** Usando o guia *Criar e gerenciar Grupos de Privacidade*, explique a diferença entre um grupo de privacidade *on-chain* e um *off-chain*. Como o `privacyGroupId` é gerado e de que forma os participantes gerenciam a adesão (adição/remoção) de novos membros em cada modelo?
3.  **Fluxo de Transação com Tessera:** A partir do tutorial *Quickstart* e da página *Rodando Tessera com o Besu*, descreva o ciclo de vida completo de uma transação privada, detalhando a interação entre o cliente dApp (via `eea_sendRawTransaction`), o nó Besu, o gerenciador de transações Tessera (e seu enclave criptográfico) e a distribuição do payload criptografado.

#### **Semana B: Desafios, Depreciação e Novas Fronteiras**
1.  **Transição de Orion para Tessera:** Com base no artigo da Kaleido sobre Besu e Orion, explique como funcionava o modelo original de privacidade e quais motivos técnicos e de ecossistema levaram à consolidação em torno do Tessera como gerenciador único.
2.  **Depreciação da Privacidade Nativa no Besu:** Segundo o anúncio oficial *Sunsetting Tessera and Simplifying Besu*, quais são os principais argumentos (técnicos e de manutenção) para a depreciação da privacidade nativa via Tessera? Descreva as fases do cronograma de transição e quais alternativas (camada de aplicação, plugin API, novo projeto de privacidade programável para EVM) são recomendadas para novos projetos corporativos.
3.  **Desafios Operacionais (DevOps & Resiliência):** Com base no guia de configuração da ChainLaunch, quais são as principais dificuldades e riscos de se operar clusters Tessera em produção (por exemplo, em termos de backup de chaves do enclave, sincronização de estado privado pós-downtime e recuperação de desastres)?
4.  **Privacidade via ZKPs:** A partir do artigo da Ethereum.org sobre Provas de Conhecimento Zero, explique como ZK-SNARKs ou ZK-STARKs poderiam substituir uma abordagem como a do Tessera para alcançar privacidade, e quais trade-offs (custo computacional, necessidade de trusted setup) essa alternativa introduz.

---
