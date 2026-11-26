# Modelo Relacional — `gestao_pastelaria`

* **cliente** (<ins>id_cliente</ins> [PK], nome, telefone [UNIQUE], email [UNIQUE], endereco)
* **produto** (<ins>id_produto</ins> [PK], nome, categoria, preco, disponivel)
* **encomenda** (<ins>id_encomenda</ins> [PK], *id_cliente* [FK -> `cliente.id_cliente`], data_encomenda, data_entrega, estado, forma_pagamento)
* **item_encomenda** (<ins>id_item</ins> [PK], *id_encomenda* [FK -> `encomenda.id_encomenda`], *id_produto* [FK -> `produto.id_produto`], quantidade, preco_unitario)
