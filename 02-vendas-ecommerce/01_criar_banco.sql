-- ============================================================
-- PREPARAÇÃO DO BANCO (não faz parte da análise)
-- Cria as tabelas e insere DADOS FICTÍCIOS, gerados só para estudo.
-- Rode este arquivo uma vez antes do 02_analise.sql.
-- ============================================================

DROP TABLE IF EXISTS pedidos;
DROP TABLE IF EXISTS clientes;

CREATE TABLE clientes (
    id INTEGER PRIMARY KEY,
    nome TEXT,
    cidade TEXT,
    estado TEXT,
    data_cadastro TEXT    -- formato AAAA-MM-DD
);

CREATE TABLE pedidos (
    id INTEGER PRIMARY KEY,
    cliente_id INTEGER,
    data_pedido TEXT,     -- formato AAAA-MM-DD
    valor REAL,
    status TEXT,          -- Entregue, Cancelado ou Em transporte
    forma_pagamento TEXT, -- Pix, Cartão de crédito ou Boleto
    cupom TEXT            -- vazio (NULL) quando o cliente não usou cupom
);

INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (1, 'Ana Souza', 'Recife', 'PE', '2025-06-01');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (2, 'Bruno Lima', 'Curitiba', 'PR', '2025-03-07');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (3, 'Carla Mendes', 'São José dos Campos', 'SP', '2025-08-04');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (4, 'Daniel Rocha', 'Salvador', 'BA', '2025-07-14');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (5, 'Eduarda Alves', 'Salvador', 'BA', '2025-03-31');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (6, 'Felipe Costa', 'Porto Alegre', 'RS', '2025-10-19');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (7, 'Gabriela Nunes', 'Rio de Janeiro', 'RJ', '2025-07-27');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (8, 'Henrique Dias', 'Curitiba', 'PR', '2025-01-01');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (9, 'Isabela Ramos', 'Rio de Janeiro', 'RJ', '2025-05-27');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (10, 'João Pereira', 'São José dos Campos', 'SP', '2025-08-09');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (11, 'Juliana Martins', 'Porto Alegre', 'RS', '2025-11-07');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (12, 'Lucas Ferreira', 'Salvador', 'BA', '2025-06-14');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (13, 'Mariana Gomes', 'Uberlândia', 'MG', '2025-08-15');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (14, 'Nicolas Barbosa', 'Uberlândia', 'MG', '2025-12-12');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (15, 'Patrícia Ribeiro', 'São José dos Campos', 'SP', '2025-09-19');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (16, 'Rafael Cardoso', 'Uberlândia', 'MG', '2025-03-28');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (17, 'Sabrina Teixeira', 'Salvador', 'BA', '2025-02-13');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (18, 'Thiago Moreira', 'Rio de Janeiro', 'RJ', '2025-09-21');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (19, 'Vanessa Castro', 'Salvador', 'BA', '2025-11-21');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (20, 'Wesley Araújo', 'Porto Alegre', 'RS', '2025-06-21');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (21, 'Ana Clara Pinto', 'Campinas', 'SP', '2025-05-01');
INSERT INTO clientes (id, nome, cidade, estado, data_cadastro) VALUES (22, 'Marcos Vieira', 'Salvador', 'BA', '2025-06-08');

INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (101, 8, '2026-04-17', 288.41, 'Entregue', 'Cartão de crédito', 'BEMVINDO10');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (102, 19, '2026-04-19', 63.05, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (103, 8, '2026-04-27', 59.9, 'Entregue', 'Boleto', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (104, 5, '2026-06-06', 600.55, 'Entregue', 'Cartão de crédito', 'BEMVINDO10');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (105, 17, '2026-03-05', 102.55, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (106, 9, '2026-03-11', 160.19, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (107, 11, '2026-01-17', 84.35, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (108, 14, '2026-06-28', 99.29, 'Cancelado', 'Pix', 'BLACK20');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (109, 1, '2026-04-18', 175.64, 'Em transporte', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (110, 18, '2026-01-08', 157.08, 'Entregue', 'Pix', 'BEMVINDO10');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (111, 13, '2026-05-17', 87.14, 'Cancelado', 'Boleto', 'BLACK20');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (112, 1, '2026-02-16', 184.18, 'Entregue', 'Pix', 'BEMVINDO10');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (113, 2, '2026-03-06', 74.23, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (114, 3, '2026-01-08', 109.95, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (115, 8, '2026-04-30', 63.89, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (116, 9, '2026-03-21', 1832.32, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (117, 4, '2026-06-01', 757.33, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (118, 8, '2026-01-11', 663.49, 'Cancelado', 'Cartão de crédito', 'BLACK20');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (119, 12, '2026-01-28', 917.23, 'Entregue', 'Cartão de crédito', 'BEMVINDO10');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (120, 14, '2026-06-16', 2208.8, 'Entregue', 'Pix', 'FRETEGRATIS');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (121, 9, '2026-03-24', 751.77, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (122, 8, '2026-03-28', 171.22, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (123, 1, '2026-06-29', 114.03, 'Entregue', 'Pix', 'BLACK20');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (124, 9, '2026-06-26', 124.48, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (125, 16, '2026-03-20', 139.8, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (126, 19, '2026-03-11', 1384.39, 'Entregue', 'Pix', 'BEMVINDO10');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (127, 10, '2026-02-19', 72.74, 'Entregue', 'Boleto', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (128, 7, '2026-03-17', 365.9, 'Entregue', 'Boleto', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (129, 8, '2026-03-16', 91.35, 'Entregue', 'Boleto', 'FRETEGRATIS');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (130, 5, '2026-03-29', 138.44, 'Entregue', 'Cartão de crédito', 'BEMVINDO10');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (131, 6, '2026-05-28', 194.13, 'Cancelado', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (132, 2, '2026-06-05', 55.79, 'Em transporte', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (133, 20, '2026-04-20', 335.41, 'Em transporte', 'Pix', 'BLACK20');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (134, 10, '2026-03-09', 126.67, 'Em transporte', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (135, 3, '2026-03-16', 56.7, 'Entregue', 'Cartão de crédito', 'BEMVINDO10');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (136, 2, '2026-06-10', 624.17, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (137, 19, '2026-02-06', 760.2, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (138, 3, '2026-06-26', 675.58, 'Em transporte', 'Cartão de crédito', 'BEMVINDO10');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (139, 10, '2026-03-24', 765.61, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (140, 20, '2026-05-28', 254.8, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (141, 2, '2026-04-22', 305.11, 'Em transporte', 'Pix', 'BLACK20');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (142, 16, '2026-04-16', 194.74, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (143, 16, '2026-03-24', 767.12, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (144, 4, '2026-01-14', 194.93, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (145, 7, '2026-02-03', 573.58, 'Entregue', 'Pix', 'FRETEGRATIS');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (146, 10, '2026-03-21', 1006.42, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (147, 18, '2026-05-08', 32.32, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (148, 10, '2026-02-18', 364.05, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (149, 20, '2026-05-10', 116.4, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (150, 9, '2026-04-25', 369.7, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (151, 18, '2026-06-28', 399.46, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (152, 8, '2026-04-09', 127.21, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (153, 5, '2026-01-26', 222.21, 'Entregue', 'Pix', 'BEMVINDO10');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (154, 17, '2026-03-28', 1045.06, 'Em transporte', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (155, 20, '2026-06-10', 2248.0, 'Cancelado', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (156, 16, '2026-01-24', 916.32, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (157, 14, '2026-01-12', 196.32, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (158, 11, '2026-02-13', 165.34, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (159, 6, '2026-04-29', 43.42, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (160, 9, '2026-01-19', 600.1, 'Em transporte', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (161, 15, '2026-02-20', 792.59, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (162, 13, '2026-01-06', 175.07, 'Entregue', 'Boleto', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (163, 13, '2026-03-15', 1965.86, 'Em transporte', 'Boleto', 'BEMVINDO10');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (164, 8, '2026-06-10', 411.39, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (165, 4, '2026-01-24', 587.8, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (166, 10, '2026-03-11', 449.3, 'Cancelado', 'Pix', 'FRETEGRATIS');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (167, 6, '2026-04-30', 73.68, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (168, 3, '2026-04-04', 2262.24, 'Entregue', 'Pix', 'FRETEGRATIS');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (169, 3, '2026-05-30', 208.35, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (170, 13, '2026-03-25', 169.81, 'Entregue', 'Cartão de crédito', 'FRETEGRATIS');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (171, 20, '2026-01-12', 2200.55, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (172, 2, '2026-04-18', 495.57, 'Entregue', 'Cartão de crédito', 'FRETEGRATIS');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (173, 19, '2026-01-09', 156.19, 'Cancelado', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (174, 12, '2026-06-15', 66.94, 'Entregue', 'Cartão de crédito', 'FRETEGRATIS');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (175, 12, '2026-01-06', 365.53, 'Entregue', 'Pix', 'BLACK20');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (176, 2, '2026-02-23', 346.14, 'Entregue', 'Cartão de crédito', 'FRETEGRATIS');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (177, 19, '2026-02-07', 66.71, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (178, 5, '2026-05-31', 121.84, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (179, 11, '2026-04-25', 359.22, 'Entregue', 'Cartão de crédito', 'BEMVINDO10');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (180, 12, '2026-03-19', 265.43, 'Entregue', 'Cartão de crédito', 'FRETEGRATIS');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (181, 15, '2026-01-19', 218.69, 'Entregue', 'Pix', 'BEMVINDO10');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (182, 3, '2026-04-08', 289.0, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (183, 20, '2026-02-25', 120.19, 'Entregue', 'Pix', 'FRETEGRATIS');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (184, 14, '2026-04-20', 337.1, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (185, 11, '2026-04-21', 424.58, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (186, 4, '2026-06-21', 156.58, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (187, 4, '2026-06-03', 724.16, 'Cancelado', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (188, 10, '2026-05-23', 1161.66, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (189, 12, '2026-06-07', 367.14, 'Cancelado', 'Boleto', 'BLACK20');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (190, 18, '2026-03-28', 34.46, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (191, 12, '2026-01-24', 721.92, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (192, 17, '2026-06-02', 66.57, 'Entregue', 'Pix', 'BLACK20');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (193, 3, '2026-05-05', 180.17, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (194, 20, '2026-05-05', 105.15, 'Entregue', 'Pix', 'BLACK20');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (195, 17, '2026-02-05', 227.25, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (196, 9, '2026-05-09', 271.99, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (197, 18, '2026-03-22', 922.53, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (198, 19, '2026-02-13', 102.98, 'Entregue', 'Pix', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (199, 20, '2026-04-13', 613.77, 'Cancelado', 'Pix', 'BLACK20');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (200, 17, '2026-06-12', 43.37, 'Entregue', 'Pix', 'FRETEGRATIS');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (201, 4, '2026-03-02', 120.2, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (202, 4, '2026-04-29', 1824.08, 'Entregue', 'Boleto', 'BEMVINDO10');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (203, 19, '2026-06-10', 469.34, 'Entregue', 'Boleto', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (204, 11, '2026-05-10', 55.66, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (205, 3, '2026-06-07', 82.77, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (206, 20, '2026-06-16', 1742.34, 'Cancelado', 'Cartão de crédito', 'BLACK20');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (207, 7, '2026-01-22', 84.66, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (208, 17, '2026-04-06', 223.49, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (209, 10, '2026-03-26', 95.86, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (210, 4, '2026-03-27', 1228.39, 'Em transporte', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (211, 3, '2026-01-22', 1394.7, 'Entregue', 'Pix', 'BLACK20');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (212, 10, '2026-01-24', 125.02, 'Entregue', 'Cartão de crédito', 'FRETEGRATIS');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (213, 14, '2026-02-27', 116.44, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (214, 5, '2026-01-10', 377.48, 'Entregue', 'Cartão de crédito', 'FRETEGRATIS');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (215, 11, '2026-02-12', 178.99, 'Entregue', 'Cartão de crédito', 'BLACK20');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (216, 15, '2026-03-01', 418.58, 'Entregue', 'Cartão de crédito', 'BEMVINDO10');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (217, 18, '2026-04-29', 70.66, 'Entregue', 'Boleto', 'BEMVINDO10');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (218, 10, '2026-03-06', 162.28, 'Cancelado', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (219, 2, '2026-03-14', 139.0, 'Entregue', 'Cartão de crédito', NULL);
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, forma_pagamento, cupom) VALUES (220, 3, '2026-04-26', 159.73, 'Cancelado', 'Pix', NULL);
