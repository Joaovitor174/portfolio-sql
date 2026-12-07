# Divergências de inventário em um centro de distribuição

> **Dados fictícios**, criados para estudo. O cenário se inspira na rotina de Problem Solve de um centro de distribuição.

## Problema de negócio
O time de operações registra toda divergência de estoque (falta, sobra ou avaria). A gerência quer saber **onde, quando e em quais produtos** as divergências se concentram, para atacar a causa raiz.

## Dados
| Tabela | O que guarda |
|---|---|
| `produtos` | 15 produtos com nome, categoria e preço |
| `divergencias` | 80 registros de jan. a mar. de 2026: produto, data, turno (A, B, C), tipo, quantidade e status |

## Perguntas respondidas (arquivo `02_analise.sql`)
1. Quantas divergências houve no trimestre e quantas seguem sem resolução?
2. Qual turno registra mais divergências?
3. Quantas unidades foram afetadas por tipo (falta, sobra, avaria)?
4. Quais categorias e produtos concentram os problemas?
5. Quais produtos nunca tiveram divergência?
6. Quais divergências são críticas (mais de 10 unidades) e quais estão acima da média?

## Principais resultados
- **80 divergências** no trimestre, sendo **30 ainda não resolvidas**.
- O **turno C** concentra **35 das 80** ocorrências (44%), contra 27 do A e 18 do B.
- **Faltas** são o tipo mais comum: 45 ocorrências e **335 unidades** afetadas, mais que avarias (134) e sobras (95) somadas.
- **Eletrônicos** (26), **Acessórios** (22) e **Informática** (20) são as categorias com mais de 10 divergências.
- Os produtos com mais divergências são **Mouse Sem Fio (11)** e **Fone de Ouvido Bluetooth (10)**.
- Luminária de Mesa e Livro de Excel Avançado **nunca** tiveram divergência.
- A média é de 7 unidades por divergência; 34 registros ficam acima dela.

**Recomendação:** começar a auditoria pelo turno C e pelos itens pequenos de alto giro (fones, mouse, cabos e carregadores USB).

## SQL usado
`SELECT` · `FROM` · `WHERE` · `AND` / `OR` · `<>` · `>=` · `IN` · `BETWEEN` · `LIKE` · `ORDER BY` · `LIMIT` · `COUNT` · `SUM` · `AVG` · `MAX` · `MIN` · `AS` · `GROUP BY` · `HAVING` · `INNER JOIN` · `LEFT JOIN` · `IS NULL` · `CASE WHEN` · subquery

## Como rodar
1. Abra um banco SQLite (por exemplo no **DB Browser for SQLite** ou em sqliteonline.com).
2. Rode `01_criar_banco.sql` uma vez para criar as tabelas com os dados.
3. Rode as consultas de `02_analise.sql`, uma de cada vez.
