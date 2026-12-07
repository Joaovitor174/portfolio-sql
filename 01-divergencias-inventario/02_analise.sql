-- ============================================================
-- PROJETO 1: Divergências de inventário em um centro de distribuição
-- Dados fictícios (jan. a mar. de 2026)
-- Tabelas: produtos, divergencias
-- ============================================================


-- 1) Primeira olhada nos dados: 10 registros de divergência
SELECT *
FROM divergencias
LIMIT 10;


-- 2) Quantas divergências foram registradas no trimestre?
SELECT COUNT(*) AS total_divergencias
FROM divergencias;


-- 3) Quais divergências ainda estão pendentes no turno C?
SELECT *
FROM divergencias
WHERE status = 'Pendente' AND turno = 'C'
ORDER BY data_registro ASC;


-- 4) Quais divergências NÃO estão resolvidas? (usando "diferente")
SELECT COUNT(*) AS total_nao_resolvidas
FROM divergencias
WHERE status <> 'Resolvida';


-- 5) Divergências de falta OU de avaria (as que geram prejuízo)
SELECT *
FROM divergencias
WHERE tipo = 'Falta' OR tipo = 'Avaria'
ORDER BY quantidade DESC;


-- 6) A mesma pergunta usando IN (mais curto)
SELECT COUNT(*) AS faltas_e_avarias
FROM divergencias
WHERE tipo IN ('Falta', 'Avaria');


-- 7) Divergências registradas só em janeiro de 2026
SELECT *
FROM divergencias
WHERE data_registro BETWEEN '2026-01-01' AND '2026-01-31'
ORDER BY data_registro ASC;


-- 8) Divergências grandes: 10 unidades ou mais
SELECT *
FROM divergencias
WHERE quantidade >= 10
ORDER BY quantidade DESC;


-- 9) Qual turno registra mais divergências?
SELECT turno, COUNT(*) AS total_divergencias
FROM divergencias
GROUP BY turno
ORDER BY total_divergencias DESC;


-- 10) Quantas unidades foram afetadas por tipo de divergência?
SELECT tipo, COUNT(*) AS ocorrencias, SUM(quantidade) AS unidades_afetadas
FROM divergencias
GROUP BY tipo
ORDER BY unidades_afetadas DESC;


-- 11) Maior, menor e média de unidades por divergência
SELECT MAX(quantidade) AS maior_divergencia,
       MIN(quantidade) AS menor_divergencia,
       AVG(quantidade) AS media_unidades
FROM divergencias;


-- 12) Divergências com o nome e a categoria do produto (INNER JOIN)
SELECT divergencias.id, divergencias.data_registro, produtos.nome, produtos.categoria,
       divergencias.tipo, divergencias.quantidade
FROM divergencias
INNER JOIN produtos
ON divergencias.produto_id = produtos.id
ORDER BY divergencias.data_registro ASC;


-- 13) Categorias com mais de 10 divergências (HAVING filtra os grupos)
SELECT produtos.categoria, COUNT(*) AS total_divergencias
FROM divergencias
INNER JOIN produtos
ON divergencias.produto_id = produtos.id
GROUP BY produtos.categoria
HAVING COUNT(*) > 10
ORDER BY total_divergencias DESC;


-- 14) Top 5 produtos com mais divergências
SELECT produtos.nome, COUNT(*) AS total_divergencias
FROM divergencias
INNER JOIN produtos
ON divergencias.produto_id = produtos.id
GROUP BY produtos.nome
ORDER BY total_divergencias DESC
LIMIT 5;


-- 15) Divergências de produtos com "USB" no nome (LIKE)
SELECT produtos.nome, divergencias.tipo, divergencias.quantidade
FROM divergencias
INNER JOIN produtos
ON divergencias.produto_id = produtos.id
WHERE produtos.nome LIKE '%USB%';


-- 16) Produtos que NUNCA tiveram divergência (LEFT JOIN + IS NULL)
SELECT produtos.nome, produtos.categoria
FROM produtos
LEFT JOIN divergencias
ON produtos.id = divergencias.produto_id
WHERE divergencias.id IS NULL;


-- 17) Classificação de cada divergência: crítica (mais de 10 unidades) ou normal
SELECT id, tipo, quantidade,
CASE
    WHEN quantidade > 10 THEN 'Crítica'
    ELSE 'Normal'
END AS gravidade
FROM divergencias
ORDER BY quantidade DESC;


-- 18) Divergências acima da média de unidades (subquery)
SELECT id, produto_id, tipo, quantidade
FROM divergencias
WHERE quantidade > (
    SELECT AVG(quantidade)
    FROM divergencias
)
ORDER BY quantidade DESC;
