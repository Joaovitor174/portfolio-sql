-- ============================================================
-- PROJETO 3: Cumprimento de prazo (SLA) das transportadoras
-- Dados fictícios (abr. a jun. de 2026)
-- Tabelas: transportadoras, entregas
-- ============================================================


-- 1) Primeira olhada nas entregas
SELECT *
FROM entregas
LIMIT 10;


-- 2) Entregas que ainda não chegaram (dias_realizados vazio = IS NULL)
SELECT id, transportadora_id, cidade_destino, data_envio, prazo_dias
FROM entregas
WHERE dias_realizados IS NULL
ORDER BY data_envio ASC;


-- 3) Total de entregas já concluídas (IS NOT NULL)
SELECT COUNT(*) AS entregas_concluidas
FROM entregas
WHERE dias_realizados IS NOT NULL;


-- 4) Entregas concluídas em ATRASO (levaram mais dias que o prazo)
SELECT COUNT(*) AS entregas_atrasadas
FROM entregas
WHERE dias_realizados > prazo_dias;


-- 5) Entregas concluídas NO PRAZO
SELECT COUNT(*) AS entregas_no_prazo
FROM entregas
WHERE dias_realizados <= prazo_dias;


-- 6) Situação de cada entrega concluída (CASE WHEN)
SELECT id, cidade_destino, prazo_dias, dias_realizados,
CASE
    WHEN dias_realizados > prazo_dias THEN 'Atrasada'
    ELSE 'No prazo'
END AS situacao
FROM entregas
WHERE dias_realizados IS NOT NULL
ORDER BY dias_realizados DESC;


-- 7) Entregas com a transportadora (INNER JOIN)
SELECT entregas.id, transportadoras.nome, entregas.cidade_destino,
       entregas.prazo_dias, entregas.dias_realizados
FROM entregas
INNER JOIN transportadoras
ON entregas.transportadora_id = transportadoras.id
ORDER BY entregas.id ASC;


-- 8) Total de entregas concluídas por transportadora
SELECT transportadoras.nome, COUNT(*) AS entregas_concluidas
FROM entregas
INNER JOIN transportadoras
ON entregas.transportadora_id = transportadoras.id
WHERE entregas.dias_realizados IS NOT NULL
GROUP BY transportadoras.nome
ORDER BY entregas_concluidas DESC;


-- 9) Atrasos por transportadora (quem mais atrasa?)
SELECT transportadoras.nome, COUNT(*) AS entregas_atrasadas
FROM entregas
INNER JOIN transportadoras
ON entregas.transportadora_id = transportadoras.id
WHERE entregas.dias_realizados > entregas.prazo_dias
GROUP BY transportadoras.nome
ORDER BY entregas_atrasadas DESC;


-- 10) Transportadoras com 5 atrasos ou mais (HAVING)
SELECT transportadoras.nome, COUNT(*) AS entregas_atrasadas
FROM entregas
INNER JOIN transportadoras
ON entregas.transportadora_id = transportadoras.id
WHERE entregas.dias_realizados > entregas.prazo_dias
GROUP BY transportadoras.nome
HAVING COUNT(*) >= 5
ORDER BY entregas_atrasadas DESC;


-- 11) Tempo médio, maior e menor tempo de entrega por transportadora
SELECT transportadoras.nome,
       AVG(entregas.dias_realizados) AS media_dias,
       MAX(entregas.dias_realizados) AS maior_tempo,
       MIN(entregas.dias_realizados) AS menor_tempo
FROM entregas
INNER JOIN transportadoras
ON entregas.transportadora_id = transportadoras.id
WHERE entregas.dias_realizados IS NOT NULL
GROUP BY transportadoras.nome
ORDER BY media_dias ASC;


-- 12) Nas entregas atrasadas: soma dos prazos prometidos x soma dos dias que realmente levaram
SELECT transportadoras.nome,
       SUM(entregas.prazo_dias) AS soma_prazos,
       SUM(entregas.dias_realizados) AS soma_dias_realizados
FROM entregas
INNER JOIN transportadoras
ON entregas.transportadora_id = transportadoras.id
WHERE entregas.dias_realizados > entregas.prazo_dias
GROUP BY transportadoras.nome
ORDER BY soma_dias_realizados DESC;


-- 13) Atrasos em entregas para as capitais do Sudeste (IN)
SELECT cidade_destino, COUNT(*) AS entregas_atrasadas
FROM entregas
WHERE cidade_destino IN ('São Paulo', 'Rio de Janeiro', 'Belo Horizonte')
AND dias_realizados > prazo_dias
GROUP BY cidade_destino
ORDER BY entregas_atrasadas DESC;


-- 14) Entregas enviadas em maio de 2026 com prazo curto (menos de 5 dias)
SELECT id, cidade_destino, data_envio, prazo_dias, dias_realizados
FROM entregas
WHERE data_envio BETWEEN '2026-05-01' AND '2026-05-31'
AND prazo_dias < 5
ORDER BY data_envio ASC;


-- 15) Entregas para cidades com "São" no nome (LIKE)
SELECT cidade_destino, COUNT(*) AS total_entregas
FROM entregas
WHERE cidade_destino LIKE '%São%'
GROUP BY cidade_destino;


-- 16) Transportadora cadastrada que ainda não fez nenhuma entrega (LEFT JOIN + IS NULL)
SELECT transportadoras.nome
FROM transportadoras
LEFT JOIN entregas
ON transportadoras.id = entregas.transportadora_id
WHERE entregas.id IS NULL;


-- 17) Entregas mais lentas que a média geral (subquery)
SELECT id, transportadora_id, cidade_destino, dias_realizados
FROM entregas
WHERE dias_realizados > (
    SELECT AVG(dias_realizados)
    FROM entregas
)
ORDER BY dias_realizados DESC;
