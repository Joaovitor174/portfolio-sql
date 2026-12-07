# Portfólio SQL: João Vitor Felix dos Santos

Três projetos de análise de dados em SQL, com **dados fictícios** e perguntas de negócio reais de operações e vendas.

| Projeto | Pergunta principal | Destaques de SQL |
|---|---|---|
| [01: Divergências de inventário](01-divergencias-inventario/) | Onde, quando e em quais produtos o estoque diverge? | GROUP BY, HAVING, INNER/LEFT JOIN, CASE WHEN, subquery |
| [02: Vendas de e-commerce](02-vendas-ecommerce/) | Quem compra, de onde, como paga e quem nunca comprou? | SUM, AVG, MAX, MIN, HAVING, LEFT JOIN + IS NULL |
| [03: SLA de entregas](03-sla-entregas/) | Qual transportadora cumpre o prazo e qual atrasa? | CASE WHEN, IS NULL / IS NOT NULL, HAVING, subquery |

Cada pasta tem:
- `01_criar_banco.sql`: cria as tabelas e insere os dados fictícios.
- `02_analise.sql`: as consultas, cada uma com a pergunta de negócio em comentário.
- `README.md`: o contexto e as conclusões.

Os projetos rodam em **SQLite** (DB Browser for SQLite ou sqliteonline.com).
