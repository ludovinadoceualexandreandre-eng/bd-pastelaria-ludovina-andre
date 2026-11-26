# Gestão de Pastelaria (`gestao_pastelaria`)

* **Instituição:** Universidade Licungo — Licenciatura em Informática (2º Ano)
* **Disciplina:** Tecnologias de Base de Dados
* **Estudante:** Ludovina do Céu Alexandre André 
* **Vídeo (YouTube):** [Colar link do vídeo]

## 1. Descrição
Base de dados relacional para gerir clientes, produtos, encomendas e itens de encomenda numa pastelaria, evitando falhas no controlo de pedidos e servindo de base a uma aplicação web futura (registo de pedidos, produtos e estados de entrega).

## 2. Regras de Negócio
* Cada cliente tem contacto único e pode fazer várias encomendas.
* Cada produto tem categoria (`Doce`, `Salgado`, `Bebida`), preço e disponibilidade.
* Cada encomenda tem data do pedido, data de entrega, estado e forma de pagamento.
* A tabela `item_encomenda` liga encomendas e produtos com quantidade e preço unitário.
* Chaves estrangeiras impedem encomendas ou itens sem registo pai válido.

## 3. Ficheiros do Repositório
* `README.md`
* `diagrama_er.png`
* `modelo_relacional.md`
* `01_criacao_e_insercao.sql`
* `02_manipulacao.sql`
# bd-pastelaria-ludovina-andre