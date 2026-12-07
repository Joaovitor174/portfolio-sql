# Cumprimento de prazo (SLA) das transportadoras

> **Dados fictícios**, criados para estudo.

## Problema de negócio
A empresa promete um prazo de entrega ao cliente (SLA) e trabalha com várias transportadoras. Ela quer saber **quem cumpre o prazo, quem atrasa e quanto atrasa**, para decidir com quem renegociar.

## Dados
| Tabela | O que guarda |
|---|---|
| `transportadoras` | 5 transportadoras |
| `entregas` | 100 entregas de abr. a jun. de 2026: destino, data de envio, prazo prometido, dias que levou e status |

## Perguntas respondidas (arquivo `02_analise.sql`)
1. Quantas entregas foram concluídas, quantas atrasaram e quantas ainda estão em trânsito?
2. Qual transportadora mais atrasa e qual tem o menor tempo médio?
3. Quais transportadoras têm 5 atrasos ou mais?
4. Para quais capitais do Sudeste há atrasos?
5. Existe transportadora cadastrada sem nenhuma entrega?
6. Quais entregas foram mais lentas que a média?

## Principais resultados
- **92 entregas concluídas**: **69 no prazo** e **23 atrasadas**. Outras **8** seguem em trânsito.
- A **TransBrasil Cargas** responde por **14 dos 23 atrasos**, mesmo com só 20 entregas concluídas. Também tem o pior tempo médio (5,65 dias) e a entrega mais lenta (12 dias).
- A **Entrega Certa** tem o melhor tempo médio (2,94 dias) e só 2 atrasos.
- Nas entregas atrasadas da TransBrasil, a soma dos prazos prometidos era de 52 dias, mas as entregas levaram 97.
- A **Norte Sul Transportes** está cadastrada e ainda não fez nenhuma entrega.

**Recomendação:** renegociar ou reduzir o volume da TransBrasil Cargas e passar mais entregas para a Entrega Certa e a Via Express.

## SQL usado
`SELECT` · `FROM` · `WHERE` · `AND` · `>` · `<` · `<=` · `IN` · `BETWEEN` · `LIKE` · `ORDER BY` · `LIMIT` · `COUNT` · `SUM` · `AVG` · `MAX` · `MIN` · `AS` · `GROUP BY` · `HAVING` · `INNER JOIN` · `LEFT JOIN` · `IS NULL` · `IS NOT NULL` · `CASE WHEN` · subquery

## Como rodar
1. Abra um banco SQLite (por exemplo no **DB Browser for SQLite** ou em sqliteonline.com).
2. Rode `01_criar_banco.sql` uma vez para criar as tabelas com os dados.
3. Rode as consultas de `02_analise.sql`, uma de cada vez.
