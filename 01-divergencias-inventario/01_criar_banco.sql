-- ============================================================
-- PREPARAÇÃO DO BANCO (não faz parte da análise)
-- Cria as tabelas e insere DADOS FICTÍCIOS, gerados só para estudo.
-- Rode este arquivo uma vez antes do 02_analise.sql.
-- ============================================================

DROP TABLE IF EXISTS divergencias;
DROP TABLE IF EXISTS produtos;

CREATE TABLE produtos (
    id INTEGER PRIMARY KEY,
    nome TEXT,
    categoria TEXT,
    preco_unitario REAL
);

CREATE TABLE divergencias (
    id INTEGER PRIMARY KEY,
    produto_id INTEGER,
    data_registro TEXT,   -- formato AAAA-MM-DD
    turno TEXT,           -- A, B ou C
    tipo TEXT,            -- Falta, Sobra ou Avaria
    quantidade INTEGER,   -- unidades com divergência
    status TEXT           -- Resolvida ou Pendente
);

INSERT INTO produtos (id, nome, categoria, preco_unitario) VALUES (1, 'Fone de Ouvido Bluetooth', 'Eletrônicos', 149.9);
INSERT INTO produtos (id, nome, categoria, preco_unitario) VALUES (2, 'Fone de Ouvido com Fio', 'Eletrônicos', 39.9);
INSERT INTO produtos (id, nome, categoria, preco_unitario) VALUES (3, 'Cabo USB-C 1m', 'Acessórios', 24.9);
INSERT INTO produtos (id, nome, categoria, preco_unitario) VALUES (4, 'Carregador USB 20W', 'Acessórios', 79.9);
INSERT INTO produtos (id, nome, categoria, preco_unitario) VALUES (5, 'Mouse Sem Fio', 'Informática', 59.9);
INSERT INTO produtos (id, nome, categoria, preco_unitario) VALUES (6, 'Teclado Mecânico', 'Informática', 289.9);
INSERT INTO produtos (id, nome, categoria, preco_unitario) VALUES (7, 'Monitor 24 Polegadas', 'Informática', 899.0);
INSERT INTO produtos (id, nome, categoria, preco_unitario) VALUES (8, 'Garrafa Térmica 1L', 'Casa', 69.9);
INSERT INTO produtos (id, nome, categoria, preco_unitario) VALUES (9, 'Jogo de Panelas', 'Casa', 349.0);
INSERT INTO produtos (id, nome, categoria, preco_unitario) VALUES (10, 'Luminária de Mesa', 'Casa', 119.9);
INSERT INTO produtos (id, nome, categoria, preco_unitario) VALUES (11, 'Livro de SQL para Iniciantes', 'Livros', 59.0);
INSERT INTO produtos (id, nome, categoria, preco_unitario) VALUES (12, 'Livro de Excel Avançado', 'Livros', 74.0);
INSERT INTO produtos (id, nome, categoria, preco_unitario) VALUES (13, 'Smartwatch Esportivo', 'Eletrônicos', 499.0);
INSERT INTO produtos (id, nome, categoria, preco_unitario) VALUES (14, 'Hub USB 4 Portas', 'Acessórios', 54.9);
INSERT INTO produtos (id, nome, categoria, preco_unitario) VALUES (15, 'Cadeira Gamer', 'Informática', 1199.0);

INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (1, 8, '2026-01-14', 'A', 'Falta', 15, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (2, 8, '2026-01-04', 'A', 'Sobra', 8, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (3, 1, '2026-03-25', 'C', 'Falta', 8, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (4, 9, '2026-01-01', 'B', 'Sobra', 2, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (5, 11, '2026-01-28', 'B', 'Avaria', 15, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (6, 11, '2026-02-14', 'B', 'Falta', 1, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (7, 7, '2026-02-18', 'C', 'Falta', 1, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (8, 1, '2026-03-15', 'C', 'Sobra', 12, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (9, 2, '2026-01-11', 'C', 'Sobra', 1, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (10, 13, '2026-02-16', 'B', 'Falta', 1, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (11, 2, '2026-03-29', 'C', 'Falta', 2, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (12, 8, '2026-01-21', 'A', 'Falta', 12, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (13, 5, '2026-02-11', 'C', 'Falta', 12, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (14, 13, '2026-02-10', 'A', 'Sobra', 1, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (15, 4, '2026-02-10', 'C', 'Falta', 2, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (16, 2, '2026-01-19', 'C', 'Sobra', 5, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (17, 3, '2026-03-16', 'B', 'Falta', 15, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (18, 4, '2026-01-18', 'B', 'Avaria', 5, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (19, 5, '2026-03-22', 'A', 'Falta', 20, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (20, 2, '2026-03-18', 'B', 'Sobra', 5, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (21, 5, '2026-01-15', 'C', 'Sobra', 8, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (22, 8, '2026-01-15', 'A', 'Avaria', 20, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (23, 3, '2026-02-03', 'A', 'Falta', 6, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (24, 5, '2026-02-08', 'C', 'Sobra', 8, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (25, 13, '2026-01-21', 'A', 'Sobra', 10, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (26, 5, '2026-03-04', 'C', 'Avaria', 8, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (27, 1, '2026-02-09', 'C', 'Falta', 4, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (28, 3, '2026-03-04', 'C', 'Falta', 10, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (29, 13, '2026-03-26', 'B', 'Falta', 20, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (30, 5, '2026-02-24', 'A', 'Avaria', 2, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (31, 2, '2026-02-09', 'C', 'Avaria', 20, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (32, 4, '2026-02-27', 'B', 'Avaria', 12, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (33, 1, '2026-01-30', 'B', 'Falta', 1, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (34, 6, '2026-01-09', 'C', 'Falta', 1, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (35, 14, '2026-03-27', 'A', 'Falta', 4, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (36, 5, '2026-03-15', 'C', 'Falta', 2, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (37, 5, '2026-01-13', 'C', 'Falta', 6, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (38, 8, '2026-01-07', 'B', 'Falta', 5, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (39, 8, '2026-02-13', 'A', 'Sobra', 12, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (40, 13, '2026-01-18', 'A', 'Avaria', 2, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (41, 4, '2026-02-26', 'A', 'Falta', 6, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (42, 13, '2026-03-11', 'A', 'Avaria', 8, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (43, 13, '2026-01-22', 'C', 'Falta', 1, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (44, 4, '2026-01-22', 'C', 'Falta', 2, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (45, 4, '2026-02-28', 'A', 'Falta', 5, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (46, 3, '2026-03-04', 'C', 'Falta', 15, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (47, 2, '2026-03-11', 'C', 'Falta', 2, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (48, 1, '2026-03-09', 'A', 'Sobra', 1, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (49, 2, '2026-03-18', 'A', 'Falta', 8, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (50, 1, '2026-03-14', 'B', 'Sobra', 2, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (51, 3, '2026-03-16', 'C', 'Sobra', 1, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (52, 6, '2026-01-31', 'A', 'Sobra', 3, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (53, 3, '2026-01-10', 'C', 'Falta', 12, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (54, 1, '2026-01-28', 'C', 'Falta', 10, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (55, 5, '2026-02-17', 'C', 'Falta', 4, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (56, 3, '2026-03-25', 'C', 'Falta', 8, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (57, 5, '2026-01-18', 'A', 'Falta', 8, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (58, 3, '2026-02-06', 'C', 'Falta', 1, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (59, 7, '2026-02-03', 'A', 'Falta', 4, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (60, 5, '2026-02-05', 'A', 'Falta', 1, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (61, 1, '2026-01-21', 'A', 'Falta', 20, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (62, 11, '2026-01-10', 'B', 'Falta', 15, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (63, 15, '2026-03-16', 'B', 'Avaria', 2, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (64, 6, '2026-01-06', 'A', 'Falta', 2, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (65, 14, '2026-03-13', 'A', 'Falta', 12, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (66, 14, '2026-01-31', 'C', 'Avaria', 10, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (67, 14, '2026-01-04', 'C', 'Falta', 20, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (68, 2, '2026-03-27', 'C', 'Sobra', 4, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (69, 14, '2026-01-14', 'A', 'Sobra', 2, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (70, 4, '2026-02-28', 'A', 'Avaria', 6, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (71, 4, '2026-03-26', 'C', 'Falta', 20, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (72, 2, '2026-02-05', 'C', 'Falta', 3, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (73, 4, '2026-02-12', 'C', 'Sobra', 5, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (74, 15, '2026-02-03', 'A', 'Falta', 3, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (75, 1, '2026-02-25', 'B', 'Falta', 5, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (76, 7, '2026-02-02', 'B', 'Avaria', 1, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (77, 1, '2026-03-29', 'B', 'Sobra', 1, 'Pendente');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (78, 11, '2026-01-09', 'C', 'Avaria', 15, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (79, 15, '2026-01-16', 'C', 'Sobra', 4, 'Resolvida');
INSERT INTO divergencias (id, produto_id, data_registro, turno, tipo, quantidade, status) VALUES (80, 11, '2026-02-21', 'B', 'Avaria', 8, 'Resolvida');
