DROP DATABASE IF EXISTS memorias;
CREATE DATABASE memorias;
USE memorias;

CREATE TABLE categoria (
    idCategoria INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE origem (
    idOrigem INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE pessoa (
    idPessoa INT PRIMARY KEY AUTO_INCREMENT,
    Apelido VARCHAR(50),
    relacao VARCHAR(50)
);

CREATE TABLE prato (
    idPrato INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL UNIQUE,
    fkCategoria INT NOT NULL,
    fkOrigem INT NOT NULL,
    fkPessoa INT,
    dificuldade INT NOT NULL,                    
    tempoPreparo INT NOT NULL,
    notaPessoal INT NOT NULL,
    foto VARCHAR(50),
    CONSTRAINT chkDificuldade CHECK (dificuldade IN(1,2,3,4,5)),
    CONSTRAINT chkNotaPessoal CHECK (notaPessoal IN(1,2,3,4,5)),
    FOREIGN KEY (fkCategoria) REFERENCES categoria(idCategoria),
    FOREIGN KEY (fkOrigem) REFERENCES origem(idOrigem),
    FOREIGN KEY (fkPessoa) REFERENCES pessoa(idPessoa)
);

CREATE TABLE ingrediente (
    idIngrediente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL UNIQUE,
    tipo VARCHAR(50)
);                                                  

CREATE TABLE prato_ingrediente (
    fkPrato INT,
    fkIngrediente INT,
    PRIMARY KEY(fkPrato, fkIngrediente),           
    FOREIGN KEY (fkPrato) REFERENCES prato(idPrato),
    FOREIGN KEY (fkIngrediente) REFERENCES ingrediente(idIngrediente)
);

CREATE TABLE memoria (
    idMemoria INT PRIMARY KEY AUTO_INCREMENT,       
    fkPrato INT,
    titulo VARCHAR(50),
    descricao VARCHAR(255),                       
    ano YEAR,                                      
    FOREIGN KEY (fkPrato) REFERENCES prato(idPrato)
);

CREATE TABLE usuario (
    idUsuario INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50),
    email VARCHAR(50) UNIQUE,                      
    senha VARCHAR(255),               
    autorizado BOOLEAN DEFAULT FALSE,              
    CONSTRAINT chkEmail CHECK (email LIKE '%@%')
);

INSERT INTO categoria (nome) VALUES
('Churrasco'), -- 1
('Prato do dia'), -- 2
('Massas'), -- 3
('Doces'), -- 4
('Lanches'), -- 5
('Saladas'), -- 6
('Sopas e caldos'), -- 7
('Carnes'), -- 8
('Aves'), -- 9
('Peixes e frutos do mar'), -- 10
('Pães e salgados'), -- 11
('Acompanhamentos'), -- 12
('Molhos'), -- 13
('Bebidas'), -- 14
('Café da manhã e da tarde'); -- 15

INSERT INTO origem (nome) VALUES
('Brasil'), -- 1
('Argentina'), -- 2
('Uruguai'), -- 3
('Itália'), -- 4
('Portugal'), -- 5
('Espanha'), -- 6
('França'), -- 7
('Alemanha'), -- 8
('Estados Unidos'), -- 9
('México'), -- 10
('Peru'), -- 11
('Japão'), -- 12
('China'), -- 13
('Líbano'), -- 14
('Grécia'); -- 15

-- só apelidos, sem dados pessoais
INSERT INTO pessoa (Apelido, relacao) VALUES
('Vó', 'Avó'), -- 1
('Mãe', 'Mãe'), -- 2
('Pai', 'Pai'), -- 3
('Tia', 'Tia'), -- 4
('Sogra', 'Sogra'), -- 5
('Namorada', 'Namorada'); -- 6

-- temperos e gorduras ficam fora do gráfico
INSERT INTO ingrediente (nome, tipo) VALUES
('Sal', 'Tempero'), -- 1
('Sal grosso', 'Tempero'), -- 2
('Alho', 'Tempero'), -- 3
('Pimenta-do-reino', 'Tempero'), -- 4
('Pimenta calabresa', 'Tempero'), -- 5
('Orégano', 'Tempero'), -- 6
('Salsinha', 'Tempero'), -- 7
('Coentro', 'Tempero'), -- 8
('Cominho', 'Tempero'), -- 9
('Canela', 'Tempero'), -- 10
('Hortelã', 'Tempero'), -- 11
('Tomilho', 'Tempero'), -- 12
('Sálvia', 'Tempero'), -- 13
('Alcaparra', 'Tempero'), -- 14
('Essência de baunilha', 'Tempero'), -- 15
('Vinagre', 'Tempero'), -- 16
('Vinagre de arroz', 'Tempero'), -- 17
('Óleo', 'Gordura'), -- 18
('Azeite', 'Gordura'), -- 19
('Margarina', 'Gordura'), -- 20
('Azeite de dendê', 'Gordura'), -- 21
('Cebola', 'Hortifruti'), -- 22
('Cebola roxa', 'Hortifruti'), -- 23
('Tomate', 'Hortifruti'), -- 24
('Batata', 'Hortifruti'), -- 25
('Pimentão', 'Hortifruti'), -- 26
('Abacate', 'Hortifruti'), -- 27
('Limão', 'Hortifruti'), -- 28
('Maracujá', 'Hortifruti'), -- 29
('Abacaxi', 'Hortifruti'), -- 30
('Manga', 'Hortifruti'), -- 31
('Berinjela', 'Hortifruti'), -- 32
('Abobrinha', 'Hortifruti'), -- 33
('Mandioca', 'Hortifruti'), -- 34
('Azeitona', 'Hortifruti'), -- 35
('Alface', 'Hortifruti'), -- 36
('Rúcula', 'Hortifruti'), -- 37
('Leite', 'Laticínio'), -- 38
('Leite condensado', 'Laticínio'), -- 39
('Creme de leite', 'Laticínio'), -- 40
('Manteiga', 'Laticínio'), -- 41
('Mussarela', 'Laticínio'), -- 42
('Requeijão cremoso', 'Laticínio'), -- 43
('Queijo parmesão', 'Laticínio'), -- 44
('Queijo coalho', 'Laticínio'), -- 45
('Ricota', 'Laticínio'), -- 46
('Queijo cheddar', 'Laticínio'), -- 47
('Carne moída', 'Carne'), -- 48
('Picanha', 'Carne'), -- 49
('Fraldinha', 'Carne'), -- 50
('Costela', 'Carne'), -- 51
('Linguiça toscana', 'Carne'), -- 52
('Lombo suíno', 'Carne'), -- 53
('Presunto', 'Carne'), -- 54
('Bacon', 'Carne'), -- 55
('Peito de frango', 'Carne'), -- 56
('Frango em pedaços', 'Carne'), -- 57
('Coração de frango', 'Carne'), -- 58
('Filé mignon', 'Carne'), -- 59
('Salmão', 'Peixe e fruto do mar'), -- 60
('Filé de peixe', 'Peixe e fruto do mar'), -- 61
('Camarão', 'Peixe e fruto do mar'), -- 62
('Arroz', 'Grão'), -- 63
('Arroz japonês', 'Grão'), -- 64
('Feijão', 'Grão'), -- 65
('Trigo para quibe', 'Grão'), -- 66
('Farinha de trigo', 'Farinha'), -- 67
('Farinha de rosca', 'Farinha'), -- 68
('Farinha de mandioca', 'Farinha'), -- 69
('Massa de lasanha', 'Massa'), -- 70
('Massa de pastel', 'Massa'), -- 71
('Ovo', 'Ovo'), -- 72
('Açúcar', 'Açúcar'), -- 73
('Fermento químico', 'Fermentação'), -- 74
('Fermento biológico', 'Fermentação'), -- 75
('Molho de tomate', 'Molho'), -- 76
('Maionese', 'Molho'), -- 77
('Shoyu', 'Molho'), -- 78
('Pão francês', 'Padaria'), -- 79
('Chocolate em pó', 'Doce'), -- 80
('Chocolate meio amargo', 'Doce'), -- 81
('Gotas de chocolate', 'Doce'), -- 82
('Chocolate granulado', 'Doce'), -- 83
('Doce de leite', 'Doce'), -- 84
('Paçoca', 'Doce'), -- 85
('Creme de amendoim', 'Doce'), -- 86
('Bolacha maisena', 'Mercearia'), -- 87
('Doritos', 'Mercearia'), -- 88
('Leite de coco', 'Mercearia'), -- 89
('Alga nori', 'Mercearia'), -- 90
('Tortilha', 'Mercearia'); -- 91

-- (nome, categoria, origem, pessoa, dificuldade, tempo, SUA NOTA)
INSERT INTO prato (nome, fkCategoria, fkOrigem, fkPessoa, dificuldade, tempoPreparo, notaPessoal) VALUES
('Brigadeiro gourmet', 4, 1, 1, 2, 40, 5), -- 1 | Doces | Brasil | Vó
('Cookie', 4, 9, 1, 2, 40, 5), -- 2 | Doces | Estados Unidos | Vó
('Pavê de amendoim', 4, 1, 1, 2, 40, 4), -- 3 | Doces | Brasil | Vó
('Pão recheado', 11, 1, 1, 3, 100, 4), -- 4 | Pães e salgados | Brasil | Vó
('Bolo de chocolate com brigadeiro', 4, 1, 1, 3, 90, 4), -- 5 | Doces | Brasil | Vó
('Pudim de leite condensado', 4, 1, 1, 2, 90, 5), -- 6 | Doces | Brasil | Vó
('Mousse de maracujá', 4, 1, 1, 1, 15, 5), -- 7 | Doces | Brasil | Vó
('Mousse de limão', 4, 1, 1, 1, 15, 4), -- 8 | Doces | Brasil | Vó
('Brownie', 4, 9, 1, 2, 50, 5), -- 9 | Doces | Estados Unidos | Vó
('Pastel de queijo', 11, 1, 1, 2, 40, 4), -- 10 | Pães e salgados | Brasil | Vó
('Coxinha de frango', 11, 1, 1, 4, 120, 3), -- 11 | Pães e salgados | Brasil | Vó
('Lasanha de carne', 3, 4, 1, 3, 90, 5), -- 12 | Massas | Itália | Vó
('Bolinho de chuva', 4, 1, 1, 1, 30, 5), -- 13 | Doces | Brasil | Vó
('Batata recheada', 5, 9, 2, 2, 70, 5), -- 14 | Lanches | Estados Unidos | Mãe
('Chili mexicano com Doritos', 8, 10, 2, 2, 60, 5), -- 15 | Carnes | México | Mãe
('Guacamole', 12, 10, 2, 1, 15, 4), -- 16 | Acompanhamentos | México | Mãe
('Pizza barquinha', 5, 1, 2, 3, 90, 4), -- 17 | Lanches | Brasil | Mãe
('Sushi', 10, 12, 2, 4, 90, 5), -- 18 | Peixes e frutos do mar | Japão | Mãe
('Frango à milanesa com arroz e batata frita', 2, 1, 2, 3, 60, 5), -- 19 | Prato do dia | Brasil | Mãe
('Esfiha de carne', 11, 14, 2, 3, 120, 3), -- 20 | Pães e salgados | Líbano | Mãe
('Esfiha de queijo', 11, 14, 2, 3, 120, 5), -- 21 | Pães e salgados | Líbano | Mãe
('Kibe frito', 11, 14, 2, 3, 90, 3), -- 22 | Pães e salgados | Líbano | Mãe
('Rabanada', 4, 5, 2, 1, 30, 5), -- 23 | Doces | Portugal | Mãe
('Frango a passarinho com batata frita', 9, 1, 2, 2, 50, 5), -- 24 | Aves | Brasil | Mãe
('Picanha', 1, 1, 3, 2, 60, 5), -- 25 | Churrasco | Brasil | Pai
('Fraldinha', 1, 1, 3, 2, 60,5), -- 26 | Churrasco | Brasil | Pai
('Costela no bafo', 1, 1, 3, 4, 300, 5), -- 27 | Churrasco | Brasil | Pai
('Linguiça toscana', 1, 1, 3, 1, 30, 5), -- 28 | Churrasco | Brasil | Pai
('Coração de frango', 1, 1, 3, 1, 30, 4), -- 29 | Churrasco | Brasil | Pai
('Pão de alho', 1, 1, 3, 1, 20, 4), -- 30 | Churrasco | Brasil | Pai
('Queijo coalho', 1, 1, 3, 1, 15, 4), -- 31 | Churrasco | Brasil | Pai
('Farofa', 12, 1, 3, 1, 20, 4), -- 32 | Acompanhamentos | Brasil | Pai
('Vinagrete', 12, 1, 3, 1, 15, 4), -- 33 | Acompanhamentos | Brasil | Pai
('Tacos', 5, 10, 3, 2, 40, 5), -- 34 | Lanches | México | Pai
('Pizza', 5, 4, 3, 3, 120, 4), -- 35 | Lanches | Itália | Pai
('Carpaccio', 8, 4, 3, 2, 20, 3), -- 36 | Carnes | Itália | Pai
('Ravioli na manteiga e sálvia', 3, 4, 3, 4, 90, 3), -- 37 | Massas | Itália | Pai
('Salmão grelhado', 10, 1, 4, 2, 30, 5), -- 38 | Peixes e frutos do mar | Brasil | Tia
('Moqueca de peixe', 10, 1, 4, 3, 60, 5), -- 39 | Peixes e frutos do mar | Brasil | Tia
('Escondidinho de camarão', 10, 1, 4, 3, 90, 5), -- 40 | Peixes e frutos do mar | Brasil | Tia
('Lombo com abacaxi', 8, 1, 5, 3, 120, 5), -- 41 | Carnes | Brasil | Sogra
('Salada de manga', 6, 1, 5, 1, 20, 4), -- 42 | Saladas | Brasil | Sogra
('Ratatouille', 12, 7, 5, 3, 90, 5), -- 43 | Acompanhamentos | França | Sogra
('Panqueca doce', 4, 1, 6, 2, 30, 5), -- 44 | Doces | Brasil | Namorada
('Brigadeiro', 4, 1, 6, 1, 30, 5); -- 45 | Doces | Brasil | Namorada

-- (prato, ingrediente)
INSERT INTO prato_ingrediente (fkPrato, fkIngrediente) VALUES
-- 1 Brigadeiro gourmet: Leite condensado, Chocolate em pó, Creme de leite, Chocolate meio amargo
(1, 39), (1, 80), (1, 40), (1, 81),
-- 2 Cookie: Manteiga, Farinha de trigo, Fermento químico, Essência de baunilha, Ovo, Açúcar, Gotas de chocolate
(2, 41), (2, 67), (2, 74), (2, 15), (2, 72), (2, 73), (2, 82),
-- 3 Pavê de amendoim: Paçoca, Creme de amendoim, Margarina, Leite condensado, Bolacha maisena, Leite
(3, 85), (3, 86), (3, 20), (3, 39), (3, 87), (3, 38),
-- 4 Pão recheado: Farinha de trigo, Fermento biológico, Açúcar, Sal, Ovo, Leite, Presunto, Mussarela, Tomate, Azeitona
(4, 67), (4, 75), (4, 73), (4, 1), (4, 72), (4, 38), (4, 54), (4, 42), (4, 24), (4, 35),
-- 5 Bolo de chocolate com brigadeiro: Farinha de trigo, Chocolate em pó, Açúcar, Ovo, Leite, Óleo, Fermento químico, Leite condensado, Manteiga
(5, 67), (5, 80), (5, 73), (5, 72), (5, 38), (5, 18), (5, 74), (5, 39), (5, 41),
-- 6 Pudim de leite condensado: Leite condensado, Ovo, Leite, Açúcar
(6, 39), (6, 72), (6, 38), (6, 73),
-- 7 Mousse de maracujá: Maracujá, Leite condensado, Creme de leite
(7, 29), (7, 39), (7, 40),
-- 8 Mousse de limão: Limão, Leite condensado, Creme de leite
(8, 28), (8, 39), (8, 40),
-- 9 Brownie: Chocolate meio amargo, Chocolate em pó, Manteiga, Açúcar, Ovo, Farinha de trigo
(9, 81), (9, 80), (9, 41), (9, 73), (9, 72), (9, 67),
-- 10 Pastel de queijo: Massa de pastel, Mussarela, Óleo
(10, 71), (10, 42), (10, 18),
-- 11 Coxinha de frango: Peito de frango, Farinha de trigo, Manteiga, Cebola, Alho, Ovo, Farinha de rosca, Sal, Óleo
(11, 56), (11, 67), (11, 41), (11, 22), (11, 3), (11, 72), (11, 68), (11, 1), (11, 18),
-- 12 Lasanha de carne: Massa de lasanha, Carne moída, Molho de tomate, Presunto, Mussarela, Cebola, Alho, Sal
(12, 70), (12, 48), (12, 76), (12, 54), (12, 42), (12, 22), (12, 3), (12, 1),
-- 13 Bolinho de chuva: Farinha de trigo, Ovo, Açúcar, Leite, Fermento químico, Canela, Óleo
(13, 67), (13, 72), (13, 73), (13, 38), (13, 74), (13, 10), (13, 18),
-- 14 Batata recheada: Batata, Mussarela, Requeijão cremoso, Presunto, Manteiga, Sal
(14, 25), (14, 42), (14, 43), (14, 54), (14, 41), (14, 1),
-- 15 Chili mexicano com Doritos: Carne moída, Feijão, Molho de tomate, Cebola, Alho, Pimentão, Cominho, Pimenta calabresa, Doritos
(15, 48), (15, 65), (15, 76), (15, 22), (15, 3), (15, 26), (15, 9), (15, 5), (15, 88),
-- 16 Guacamole: Abacate, Tomate, Cebola, Limão, Coentro, Sal
(16, 27), (16, 24), (16, 22), (16, 28), (16, 8), (16, 1),
-- 17 Pizza barquinha: Farinha de trigo, Fermento biológico, Molho de tomate, Mussarela, Orégano
(17, 67), (17, 75), (17, 76), (17, 42), (17, 6),
-- 18 Sushi: Arroz japonês, Salmão, Alga nori, Vinagre de arroz, Açúcar, Sal, Shoyu
(18, 64), (18, 60), (18, 90), (18, 17), (18, 73), (18, 1), (18, 78),
-- 19 Frango à milanesa com arroz e batata frita: Peito de frango, Farinha de trigo, Ovo, Farinha de rosca, Arroz, Batata, Alho, Sal, Óleo
(19, 56), (19, 67), (19, 72), (19, 68), (19, 63), (19, 25), (19, 3), (19, 1), (19, 18),
-- 20 Esfiha de carne: Farinha de trigo, Fermento biológico, Carne moída, Tomate, Cebola, Limão, Sal, Óleo
(20, 67), (20, 75), (20, 48), (20, 24), (20, 22), (20, 28), (20, 1), (20, 18),
-- 21 Esfiha de queijo: Farinha de trigo, Fermento biológico, Mussarela, Leite, Sal, Óleo
(21, 67), (21, 75), (21, 42), (21, 38), (21, 1), (21, 18),
-- 22 Kibe frito: Trigo para quibe, Carne moída, Cebola, Hortelã, Sal, Óleo
(22, 66), (22, 48), (22, 22), (22, 11), (22, 1), (22, 18),
-- 23 Rabanada: Pão francês, Leite, Ovo, Açúcar, Canela, Óleo
(23, 79), (23, 38), (23, 72), (23, 73), (23, 10), (23, 18),
-- 24 Frango a passarinho com batata frita: Frango em pedaços, Batata, Alho, Limão, Salsinha, Sal, Óleo
(24, 57), (24, 25), (24, 3), (24, 28), (24, 7), (24, 1), (24, 18),
-- 25 Picanha: Picanha, Sal grosso
(25, 49), (25, 2),
-- 26 Fraldinha: Fraldinha, Sal grosso
(26, 50), (26, 2),
-- 27 Costela no bafo: Costela, Sal grosso
(27, 51), (27, 2),
-- 28 Linguiça toscana: Linguiça toscana
(28, 52),
-- 29 Coração de frango: Coração de frango, Alho, Sal
(29, 58), (29, 3), (29, 1),
-- 30 Pão de alho: Pão francês, Alho, Manteiga, Maionese, Queijo parmesão
(30, 79), (30, 3), (30, 41), (30, 77), (30, 44),
-- 31 Queijo coalho: Queijo coalho
(31, 45),
-- 32 Farofa: Farinha de mandioca, Manteiga, Bacon, Cebola, Sal
(32, 69), (32, 41), (32, 55), (32, 22), (32, 1),
-- 33 Vinagrete: Tomate, Cebola, Pimentão, Vinagre, Azeite, Salsinha, Sal
(33, 24), (33, 22), (33, 26), (33, 16), (33, 19), (33, 7), (33, 1),
-- 34 Tacos: Tortilha, Carne moída, Alface, Tomate, Cebola, Queijo cheddar, Cominho, Pimenta calabresa
(34, 91), (34, 48), (34, 36), (34, 24), (34, 22), (34, 47), (34, 9), (34, 5),
-- 35 Pizza: Farinha de trigo, Fermento biológico, Molho de tomate, Mussarela, Orégano, Azeite
(35, 67), (35, 75), (35, 76), (35, 42), (35, 6), (35, 19),
-- 36 Carpaccio: Filé mignon, Rúcula, Queijo parmesão, Alcaparra, Limão, Azeite
(36, 59), (36, 37), (36, 44), (36, 14), (36, 28), (36, 19),
-- 37 Ravioli na manteiga e sálvia: Farinha de trigo, Ovo, Ricota, Queijo parmesão, Manteiga, Sálvia, Sal
(37, 67), (37, 72), (37, 46), (37, 44), (37, 41), (37, 13), (37, 1),
-- 38 Salmão grelhado: Salmão, Limão, Azeite, Sal, Pimenta-do-reino
(38, 60), (38, 28), (38, 19), (38, 1), (38, 4),
-- 39 Moqueca de peixe: Filé de peixe, Leite de coco, Azeite de dendê, Tomate, Cebola, Pimentão, Coentro, Limão, Alho, Sal
(39, 61), (39, 89), (39, 21), (39, 24), (39, 22), (39, 26), (39, 8), (39, 28), (39, 3), (39, 1),
-- 40 Escondidinho de camarão: Camarão, Mandioca, Requeijão cremoso, Leite de coco, Tomate, Cebola, Alho, Manteiga, Queijo parmesão, Sal
(40, 62), (40, 34), (40, 43), (40, 89), (40, 24), (40, 22), (40, 3), (40, 41), (40, 44), (40, 1),
-- 41 Lombo com abacaxi: Lombo suíno, Abacaxi, Alho, Cebola, Limão, Sal, Pimenta-do-reino
(41, 53), (41, 30), (41, 3), (41, 22), (41, 28), (41, 1), (41, 4),
-- 42 Salada de manga: Manga, Cebola roxa, Pimentão, Limão, Azeite, Salsinha, Sal
(42, 31), (42, 23), (42, 26), (42, 28), (42, 19), (42, 7), (42, 1),
-- 43 Ratatouille: Berinjela, Abobrinha, Tomate, Pimentão, Cebola, Alho, Azeite, Tomilho, Sal
(43, 32), (43, 33), (43, 24), (43, 26), (43, 22), (43, 3), (43, 19), (43, 12), (43, 1),
-- 44 Panqueca doce: Farinha de trigo, Ovo, Leite, Açúcar, Óleo, Doce de leite
(44, 67), (44, 72), (44, 38), (44, 73), (44, 18), (44, 84),
-- 45 Brigadeiro: Leite condensado, Chocolate em pó, Manteiga, Chocolate granulado
(45, 39), (45, 80), (45, 41), (45, 83);

-- (prato, título, descrição, ANO)
INSERT INTO memoria (fkPrato, titulo, descricao, ano) VALUES
(14, 'A batata que virou paixão',
 'Em vez do lanche de sempre no shopping, minha mãe sugeriu uma batata recheada. Virou paixão: em casa eu pedia a de queijo com catupiry ou a de queijo, requeijão e presunto.',
 2017), -- prato 14: Batata recheada
(15, 'Chili com Doritos',
 'Minha mãe fez um chili mexicano e a combinação com Doritos virou uma das minhas comidas preferidas. Depois aprendi a gostar de guacamole também.',
 2016), -- prato 15: Chili mexicano com Doritos
(35, 'Fim de semana de pizza',
 'Nos fins de semana a gente fazia alguma gostosura em casa ou pedia pizza, outra comida que eu adoro.',
 2014), -- prato 35: Pizza
(17, 'A padaria da família',
 'Tem uma padaria que é especial para a nossa família. Minha mãe me levava lá sempre que dava para comer a pizza barquinha.',
 2013), -- prato 17: Pizza barquinha
(19, 'A volta da escola',
 'Chegar da escola e ter frango à milanesa com arroz e batata frita era o melhor. Do feijão eu preferia o caldinho, e a salada era tomate em rodelas.',
 2012), -- prato 19: Frango à milanesa com arroz e batata frita
(20, 'Noite de esfiharia',
 'A esfiharia é um lugar onde a gente sempre volta. Eu peço esfiha de carne e de queijo, e não dispenso o kibe frito.',
 2012), -- prato 20: Esfiha de carne
(18, 'Aniversários japoneses',
 'Na adolescência descobri a comida japonesa e, por três anos seguidos, comemoramos meu aniversário em restaurantes japoneses.',
 2022), -- prato 18: Sushi
(43, 'O ratatouille do fim de ano',
 'Eu não gostava muito de legumes, mas meu paladar amadureceu: num fim de ano, para espanto da família, eu preparei um ratatouille para as festas.',
 2023), -- prato 43: Ratatouille
(3, 'Doces de fim de ano',
 'Nas festas de fim de ano não podem faltar rabanada, pudim de leite condensado, pavê de amendoim e mousse de maracujá. O pavê da vó é um dos que eu mais gosto.',
 2010), -- prato 3: Pavê de amendoim
(24, 'Fim de ano em Santos',
 'Costumamos passar as festas de fim de ano em Santos. Ir até lá e não comer frango a passarinho com batata frita é como se eu nem tivesse ido.',
 2018), -- prato 24: Frango a passarinho com batata frita
(34, 'Minha primeira comida mexicana',
 'Foi meu pai quem me levou para comer comida mexicana pela primeira vez.',
 2021); -- prato 34: Tacos

-- usuário de teste para login (senha em texto puro só para teste)
INSERT INTO usuario (nome, email, senha, autorizado) VALUES
('Usuário Teste', 'teste@teste.com', 'teste123', true);

-- Conferir
SELECT 'categoria' AS tabela, COUNT(*) AS total FROM categoria
UNION ALL SELECT 'origem', COUNT(*) FROM origem
UNION ALL SELECT 'pessoa', COUNT(*) FROM pessoa
UNION ALL SELECT 'ingrediente', COUNT(*) FROM ingrediente
UNION ALL SELECT 'prato', COUNT(*) FROM prato
UNION ALL SELECT 'prato_ingrediente', COUNT(*) FROM prato_ingrediente
UNION ALL SELECT 'memoria', COUNT(*) FROM memoria
UNION ALL SELECT 'usuario', COUNT(*) FROM usuario;