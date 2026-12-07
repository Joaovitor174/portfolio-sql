# Análise de vendas de um e-commerce

> **Dados fictícios**, criados para estudo.

## Problema de negócio
A loja quer entender o **faturamento do semestre**: quem são os melhores clientes, de onde vêm as vendas, quais formas de pagamento e cupons são usados e quem se cadastrou mas nunca comprou.

## Dados
| Tabela | O que guarda |
|---|---|
| `clientes` | 22 clientes com cidade, estado e data de cadastro |
| `pedidos` | 120 pedidos de jan. a jun. de 2026: valor, status, forma de pagamento e cupom |

## Perguntas respondidas (arquivo `02_analise.sql`)
1. Qual foi o faturamento, o ticket médio, o maior e o menor pedido?
2. Quais são os 5 maiores pedidos e os 5 clientes que mais gastaram?
3. Quanto cada estado e cada cidade faturou?
4. Qual forma de pagamento é mais usada e qual tem o maior ticket médio?
5. Quantos pedidos usaram cupom, e qual cupom?
6. Quais clientes nunca compraram?
7. Quais pedidos são de compra alta (mais de R$ 500) e quais estão acima do ticket médio?

## Principais resultados
- **107 pedidos válidos** (13 cancelados), com faturamento de **R$ 45.812,74** e ticket médio de **R$ 428,16**.
- O 1º trimestre respondeu por **R$ 28.061,15** (60 pedidos).
- **Bahia** lidera o faturamento (R$ 13.221,84), seguida de **São Paulo** (R$ 10.407,35). Quatro cidades passaram de R$ 5.000.
- **Cartão de crédito** é a forma mais usada (56 pedidos), mas o **boleto** tem o maior ticket médio (R$ 566,10).
- **44 pedidos** usaram cupom; o mais usado foi o BEMVINDO10 (16).
- A cliente que mais gastou somou **R$ 5.259,46** em 9 pedidos.
- **2 clientes** se cadastraram e nunca compraram: público para uma campanha de primeira compra.
- 30 pedidos ficaram acima do ticket médio.

## SQL usado
`SELECT` · `FROM` · `WHERE` · `AND` · `=` · `<>` · `>` · `IN` · `BETWEEN` · `LIKE` · `ORDER BY` · `LIMIT` · `COUNT` · `SUM` · `AVG` · `MAX` · `MIN` · `AS` · `GROUP BY` · `HAVING` · `INNER JOIN` · `LEFT JOIN` · `IS NULL` · `IS NOT NULL` · `CASE WHEN` · subquery

## Como rodar
1. Abra um banco SQLite (por exemplo no **DB Browser for SQLite** ou em sqliteonline.com).
2. Rode `01_criar_banco.sql` uma vez para criar as tabelas com os dados.
3. Rode as consultas de `02_analise.sql`, uma de cada vez.
