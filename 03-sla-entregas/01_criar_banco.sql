-- ============================================================
-- PREPARAÇÃO DO BANCO (não faz parte da análise)
-- Cria as tabelas e insere DADOS FICTÍCIOS, gerados só para estudo.
-- Rode este arquivo uma vez antes do 02_analise.sql.
-- ============================================================

DROP TABLE IF EXISTS entregas;
DROP TABLE IF EXISTS transportadoras;

CREATE TABLE transportadoras (
    id INTEGER PRIMARY KEY,
    nome TEXT
);

CREATE TABLE entregas (
    id INTEGER PRIMARY KEY,
    transportadora_id INTEGER,
    cidade_destino TEXT,
    data_envio TEXT,       -- formato AAAA-MM-DD
    prazo_dias INTEGER,    -- prazo prometido ao cliente (SLA), em dias
    dias_realizados INTEGER, -- dias que a entrega levou; vazio (NULL) se ainda não chegou
    status TEXT            -- Entregue ou Em trânsito
);

INSERT INTO transportadoras (id, nome) VALUES (1, 'RápidoLog');
INSERT INTO transportadoras (id, nome) VALUES (2, 'Via Express');
INSERT INTO transportadoras (id, nome) VALUES (3, 'TransBrasil Cargas');
INSERT INTO transportadoras (id, nome) VALUES (4, 'Entrega Certa');
INSERT INTO transportadoras (id, nome) VALUES (5, 'Norte Sul Transportes');

INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (1, 4, 'São José dos Campos', '2026-05-20', 2, 1, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (2, 4, 'Recife', '2026-06-23', 3, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (3, 2, 'Recife', '2026-04-18', 3, 2, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (4, 3, 'São Paulo', '2026-05-03', 5, 6, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (5, 1, 'Belo Horizonte', '2026-04-15', 3, 1, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (6, 3, 'Salvador', '2026-06-19', 3, 7, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (7, 2, 'São Paulo', '2026-06-20', 2, 1, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (8, 2, 'Porto Alegre', '2026-05-16', 3, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (9, 1, 'Niterói', '2026-04-09', 5, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (10, 4, 'São Paulo', '2026-05-20', 5, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (11, 4, 'Recife', '2026-04-03', 2, 1, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (12, 2, 'Campinas', '2026-06-14', 2, 1, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (13, 3, 'Salvador', '2026-04-23', 3, 6, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (14, 4, 'Santos', '2026-04-18', 7, 5, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (15, 1, 'São José dos Campos', '2026-04-06', 5, NULL, 'Em trânsito');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (16, 3, 'Curitiba', '2026-05-31', 2, 6, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (17, 1, 'Salvador', '2026-05-13', 7, 7, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (18, 1, 'Belo Horizonte', '2026-05-14', 3, 2, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (19, 4, 'Rio de Janeiro', '2026-04-11', 5, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (20, 3, 'Curitiba', '2026-05-08', 2, 2, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (21, 2, 'Porto Alegre', '2026-05-25', 2, 1, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (22, 1, 'Porto Alegre', '2026-05-26', 5, 7, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (23, 1, 'Salvador', '2026-05-22', 2, NULL, 'Em trânsito');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (24, 2, 'Porto Alegre', '2026-06-26', 7, 7, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (25, 3, 'Niterói', '2026-05-20', 2, 5, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (26, 4, 'Niterói', '2026-05-27', 2, 1, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (27, 3, 'Salvador', '2026-05-06', 5, 8, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (28, 1, 'Santos', '2026-06-03', 2, NULL, 'Em trânsito');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (29, 2, 'Uberlândia', '2026-04-28', 5, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (30, 4, 'Campinas', '2026-04-18', 3, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (31, 4, 'Salvador', '2026-05-11', 5, 5, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (32, 3, 'Curitiba', '2026-05-08', 7, NULL, 'Em trânsito');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (33, 4, 'Santos', '2026-05-17', 3, 1, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (34, 2, 'Uberlândia', '2026-04-04', 2, 2, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (35, 2, 'Santos', '2026-06-18', 5, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (36, 4, 'Uberlândia', '2026-06-07', 2, 1, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (37, 2, 'Salvador', '2026-04-10', 5, 8, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (38, 2, 'Santos', '2026-05-26', 7, 9, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (39, 2, 'Santos', '2026-04-21', 2, 1, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (40, 2, 'Rio de Janeiro', '2026-04-11', 7, 5, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (41, 1, 'Rio de Janeiro', '2026-06-18', 7, 5, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (42, 2, 'Santos', '2026-04-22', 5, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (43, 3, 'São Paulo', '2026-04-04', 7, 12, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (44, 1, 'Porto Alegre', '2026-05-24', 7, 7, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (45, 3, 'Salvador', '2026-05-09', 2, 1, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (46, 2, 'São Paulo', '2026-04-21', 7, 5, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (47, 2, 'Niterói', '2026-05-11', 5, 5, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (48, 3, 'Curitiba', '2026-06-11', 3, 6, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (49, 1, 'Santos', '2026-04-13', 3, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (50, 1, 'Niterói', '2026-06-13', 5, 5, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (51, 3, 'Uberlândia', '2026-06-03', 3, 1, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (52, 4, 'Belo Horizonte', '2026-06-04', 5, NULL, 'Em trânsito');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (53, 2, 'Rio de Janeiro', '2026-06-03', 3, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (54, 2, 'Campinas', '2026-05-26', 7, 7, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (55, 1, 'São Paulo', '2026-05-22', 3, 2, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (56, 1, 'Belo Horizonte', '2026-06-04', 5, 5, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (57, 2, 'Porto Alegre', '2026-04-16', 5, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (58, 1, 'Curitiba', '2026-05-17', 2, 1, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (59, 3, 'São Paulo', '2026-04-05', 3, 4, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (60, 1, 'Porto Alegre', '2026-06-05', 3, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (61, 1, 'Recife', '2026-05-09', 5, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (62, 2, 'Porto Alegre', '2026-05-09', 5, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (63, 2, 'Porto Alegre', '2026-05-10', 2, 1, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (64, 3, 'Uberlândia', '2026-05-04', 7, 5, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (65, 4, 'Uberlândia', '2026-04-22', 5, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (66, 2, 'Salvador', '2026-05-02', 7, 7, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (67, 1, 'Belo Horizonte', '2026-04-20', 7, 9, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (68, 2, 'Recife', '2026-04-08', 3, 2, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (69, 3, 'Curitiba', '2026-05-19', 5, 9, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (70, 2, 'Niterói', '2026-06-26', 3, 1, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (71, 3, 'Porto Alegre', '2026-06-01', 7, 6, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (72, 1, 'Rio de Janeiro', '2026-06-30', 3, 2, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (73, 1, 'Recife', '2026-05-06', 7, 5, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (74, 1, 'Niterói', '2026-04-19', 5, 4, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (75, 1, 'Salvador', '2026-05-03', 3, 5, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (76, 3, 'Recife', '2026-05-05', 3, 1, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (77, 1, 'Salvador', '2026-06-07', 5, 5, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (78, 1, 'Belo Horizonte', '2026-05-13', 3, NULL, 'Em trânsito');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (79, 3, 'Santos', '2026-05-23', 2, 7, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (80, 3, 'Niterói', '2026-05-07', 5, 8, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (81, 3, 'Santos', '2026-05-24', 2, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (82, 4, 'Uberlândia', '2026-04-24', 3, 5, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (83, 4, 'Porto Alegre', '2026-04-14', 3, 6, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (84, 4, 'Curitiba', '2026-06-03', 3, 1, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (85, 4, 'Campinas', '2026-05-13', 3, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (86, 1, 'Recife', '2026-05-14', 5, 5, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (87, 3, 'Salvador', '2026-05-22', 5, 10, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (88, 4, 'Santos', '2026-04-18', 5, 5, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (89, 2, 'Belo Horizonte', '2026-05-01', 3, NULL, 'Em trânsito');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (90, 2, 'Porto Alegre', '2026-04-02', 3, 1, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (91, 1, 'Uberlândia', '2026-05-10', 3, 4, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (92, 1, 'Rio de Janeiro', '2026-06-28', 7, 5, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (93, 1, 'Uberlândia', '2026-04-20', 3, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (94, 2, 'Curitiba', '2026-06-25', 5, 4, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (95, 4, 'Curitiba', '2026-05-28', 3, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (96, 2, 'Porto Alegre', '2026-04-15', 3, NULL, 'Em trânsito');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (97, 1, 'Santos', '2026-04-22', 5, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (98, 2, 'Porto Alegre', '2026-06-02', 5, 3, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (99, 1, 'Curitiba', '2026-05-24', 5, 6, 'Entregue');
INSERT INTO entregas (id, transportadora_id, cidade_destino, data_envio, prazo_dias, dias_realizados, status) VALUES (100, 2, 'Recife', '2026-04-03', 2, 1, 'Entregue');
