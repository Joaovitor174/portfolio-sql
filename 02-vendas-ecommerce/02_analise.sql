-- ============================================================
-- PROJETO 2: Análise de vendas de um e-commerce
-- Dados fictícios (jan. a jun. de 2026)
-- Tabelas: clientes, pedidos
-- ============================================================


-- 1) Primeira olhada nos pedidos
SELECT *
FROM pedidos
LIMIT 10;


-- 2) Os 5 maiores pedidos do semestre
SELECT id, cliente_id, data_pedido, valor
FROM pedidos
ORDER BY valor DESC
LIMIT 5;


-- 3) Faturamento, ticket médio, maior e menor pedido (sem os cancelados)
SELECT COUNT(*) AS total_pedidos,
       SUM(valor) AS faturamento,
       AVG(valor) AS ticket_medio,
       MAX(valor) AS maior_pedido,
       MIN(valor) AS menor_pedido
FROM pedidos
WHERE status <> 'Cancelado';


-- 4) Pedidos do 1º trimestre de 2026
SELECT COUNT(*) AS pedidos_1o_trimestre, SUM(valor) AS faturamento_1o_trimestre
FROM pedidos
WHERE data_pedido BETWEEN '2026-01-01' AND '2026-03-31'
AND status <> 'Cancelado';


-- 5) Qual forma de pagamento é mais usada e qual tem o maior ticket médio?
SELECT forma_pagamento, COUNT(*) AS total_pedidos, AVG(valor) AS ticket_medio
FROM pedidos
WHERE status <> 'Cancelado'
GROUP BY forma_pagamento
ORDER BY total_pedidos DESC;


-- 6) Quantos pedidos foram cancelados?
SELECT COUNT(*) AS pedidos_cancelados
FROM pedidos
WHERE status = 'Cancelado';


-- 7) Pedidos que usaram cupom de desconto (IS NOT NULL)
SELECT cupom, COUNT(*) AS pedidos_com_cupom
FROM pedidos
WHERE cupom IS NOT NULL
GROUP BY cupom
ORDER BY pedidos_com_cupom DESC;


-- 8) Pedidos com o nome e a cidade do cliente (INNER JOIN)
SELECT pedidos.id, clientes.nome, clientes.cidade, clientes.estado, pedidos.valor
FROM pedidos
INNER JOIN clientes
ON pedidos.cliente_id = clientes.id
ORDER BY pedidos.valor DESC;


-- 9) Faturamento por estado
SELECT clientes.estado, COUNT(*) AS total_pedidos, SUM(pedidos.valor) AS faturamento
FROM pedidos
INNER JOIN clientes
ON pedidos.cliente_id = clientes.id
WHERE pedidos.status <> 'Cancelado'
GROUP BY clientes.estado
ORDER BY faturamento DESC;


-- 10) Faturamento só da região Sudeste (IN)
SELECT clientes.estado, SUM(pedidos.valor) AS faturamento
FROM pedidos
INNER JOIN clientes
ON pedidos.cliente_id = clientes.id
WHERE clientes.estado IN ('SP', 'RJ', 'MG', 'ES')
AND pedidos.status <> 'Cancelado'
GROUP BY clientes.estado
ORDER BY faturamento DESC;


-- 11) Cidades que faturaram mais de R$ 5.000 (HAVING)
SELECT clientes.cidade, SUM(pedidos.valor) AS faturamento
FROM pedidos
INNER JOIN clientes
ON pedidos.cliente_id = clientes.id
WHERE pedidos.status <> 'Cancelado'
GROUP BY clientes.cidade
HAVING SUM(pedidos.valor) > 5000
ORDER BY faturamento DESC;


-- 12) Top 5 clientes que mais gastaram
SELECT clientes.nome, COUNT(*) AS total_pedidos, SUM(pedidos.valor) AS total_gasto
FROM pedidos
INNER JOIN clientes
ON pedidos.cliente_id = clientes.id
WHERE pedidos.status <> 'Cancelado'
GROUP BY clientes.nome
ORDER BY total_gasto DESC
LIMIT 5;


-- 13) Clientes que se cadastraram e NUNCA compraram (LEFT JOIN + IS NULL)
SELECT clientes.nome, clientes.cidade, clientes.data_cadastro
FROM clientes
LEFT JOIN pedidos
ON clientes.id = pedidos.cliente_id
WHERE pedidos.id IS NULL;


-- 14) Clientes de cidades que começam com "São" (LIKE)
SELECT nome, cidade, estado
FROM clientes
WHERE cidade LIKE 'São%'
ORDER BY nome ASC;


-- 15) Classificação dos pedidos: compra alta (acima de R$ 500) ou baixa
SELECT id, valor,
CASE
    WHEN valor > 500 THEN 'Compra Alta'
    ELSE 'Compra Baixa'
END AS categoria
FROM pedidos
WHERE status <> 'Cancelado'
ORDER BY valor DESC;


-- 16) Pedidos acima do ticket médio (subquery)
SELECT id, cliente_id, valor
FROM pedidos
WHERE status <> 'Cancelado'
AND valor > (
    SELECT AVG(valor)
    FROM pedidos
    WHERE status <> 'Cancelado'
)
ORDER BY valor DESC;
