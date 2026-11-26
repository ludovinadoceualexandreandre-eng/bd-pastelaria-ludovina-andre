USE gestao_pastelaria;

-- 1. SELECT simples (com WHERE e ORDER BY)
SELECT id_cliente, nome, telefone, endereco
FROM cliente
WHERE endereco LIKE '%Matola%'
ORDER BY nome ASC;

SELECT nome, categoria, preco
FROM produto
WHERE categoria = 'Salgado'
ORDER BY preco DESC;

SELECT id_encomenda, id_cliente, data_encomenda, data_entrega, forma_pagamento
FROM encomenda
WHERE estado = 'Pendente'
ORDER BY data_entrega ASC;

-- 2. Consultas com INNER JOIN
SELECT e.id_encomenda, c.nome AS cliente, c.telefone, e.data_entrega, e.estado
FROM encomenda e
INNER JOIN cliente c ON e.id_cliente = c.id_cliente
ORDER BY e.id_encomenda ASC;

SELECT e.id_encomenda, p.nome AS produto, ie.quantidade, ie.preco_unitario,
       (ie.quantidade * ie.preco_unitario) AS subtotal
FROM item_encomenda ie
INNER JOIN encomenda e ON ie.id_encomenda = e.id_encomenda
INNER JOIN produto p ON ie.id_produto = p.id_produto
ORDER BY e.id_encomenda ASC;

-- 3. Comandos UPDATE
UPDATE cliente
SET telefone = '849999001'
WHERE id_cliente = 1;

UPDATE encomenda
SET estado = 'Em preparacao'
WHERE id_encomenda = 9;

-- 4. Comando DELETE
DELETE FROM item_encomenda
WHERE id_item = 20;

-- 5. Teste de integridade referencial (deve falhar por id_cliente 9999 não existir)
INSERT INTO encomenda (id_cliente, data_encomenda, data_entrega, estado, forma_pagamento)
VALUES (9999, '2026-11-26', '2026-11-28', 'Pendente', 'M-Pesa');
