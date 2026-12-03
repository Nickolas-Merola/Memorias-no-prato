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
    relacao VARCHAR(50),
    foto VARCHAR(50)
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
('Grécia'), -- 15
('Suíça'); -- 16

-- só apelidos, sem dados pessoais
INSERT INTO pessoa (Apelido, relacao, foto) VALUES
('Vó', 'Avó', 'vo.jpeg'), -- 1
('Mãe', 'Mãe', 'mae.jpeg'), -- 2
('Pai', 'Pai', 'pai.jpeg'), -- 3
('Tia', 'Tia', 'tia.jpeg'), -- 4
('Sogra', 'Sogra', NULL), -- 5
('Namorada', 'Namorada', 'namorada.jpeg'); -- 6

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
('Tortilha', 'Mercearia'), -- 91
('Macarrão para yakisoba', 'Massa'), -- 92
('Repolho', 'Hortifruti'), -- 93
('Cenoura', 'Hortifruti'), -- 94
('Brócolis', 'Hortifruti'), -- 95
('Pepino', 'Hortifruti'), -- 96
('Cebolinha', 'Tempero'), -- 97
('Gergelim', 'Tempero'), -- 98
('Macarrão', 'Massa'), -- 99
('Noz-moscada', 'Tempero'), -- 100
('Milho de pipoca', 'Grão'), -- 101
('Corante alimentício', 'Mercearia'), -- 102
('Morango', 'Hortifruti'), -- 103
('Banana', 'Hortifruti'), -- 104
('Cream cheese', 'Laticínio'), -- 105
('Pão de hambúrguer', 'Padaria'), -- 106
('Bacalhau', 'Peixe e fruto do mar'), -- 107
('Arroz arbóreo', 'Grão'), -- 108
('Vinho branco', 'Mercearia'), -- 109
('Caldo de legumes', 'Mercearia'); -- 110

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
('Fraldinha', 1, 1, 3, 2, 60, 5), -- 26 | Churrasco | Brasil | Pai
('Linguiça toscana', 1, 1, 3, 1, 30, 5), -- 27 | Churrasco | Brasil | Pai
('Coração de frango', 1, 1, 3, 1, 30, 4), -- 28 | Churrasco | Brasil | Pai
('Pão de alho', 1, 1, 3, 1, 20, 4), -- 29 | Churrasco | Brasil | Pai
('Queijo coalho', 1, 1, 3, 1, 15, 4), -- 30 | Churrasco | Brasil | Pai
('Farofa', 12, 1, 3, 1, 20, 4), -- 31 | Acompanhamentos | Brasil | Pai
('Vinagrete', 12, 1, 3, 1, 15, 4), -- 32 | Acompanhamentos | Brasil | Pai
('Tacos', 5, 10, 3, 2, 40, 5), -- 33 | Lanches | México | Pai
('Pizza', 5, 4, 3, 3, 120, 4), -- 34 | Lanches | Itália | Pai
('Ravioli na manteiga e sálvia', 3, 4, 3, 4, 90, 3), -- 35 | Massas | Itália | Pai
('Salmão grelhado', 10, 1, 4, 2, 30, 5), -- 36 | Peixes e frutos do mar | Brasil | Tia
('Moqueca de peixe', 10, 1, 4, 3, 60, 5), -- 37 | Peixes e frutos do mar | Brasil | Tia
('Escondidinho de camarão', 10, 1, 4, 3, 90, 5), -- 38 | Peixes e frutos do mar | Brasil | Tia
('Lombo com abacaxi', 8, 1, 5, 3, 120, 5), -- 39 | Carnes | Brasil | Sogra
('Salada de manga', 6, 1, 5, 1, 20, 4), -- 40 | Saladas | Brasil | Sogra
('Ratatouille', 12, 7, 5, 3, 90, 5), -- 41 | Acompanhamentos | França | Sogra
('Panqueca doce', 4, 1, 6, 2, 30, 5), -- 42 | Doces | Brasil | Namorada
('Brigadeiro', 4, 1, 6, 1, 30, 5), -- 43 | Doces | Brasil | Namorada
('Yakisoba', 3, 12, 6, 3, 40, 4), -- 44 | Massas | Japão | Namorada
('Poke', 10, 9, 6, 2, 30, 4), -- 45 | Peixes e frutos do mar | Estados Unidos | Namorada
('Macarrão ao molho branco', 3, 4, 6, 2, 30, 3), -- 46 | Massas | Itália | Namorada
('Pipoca doce', 4, 1, 6, 1, 15, 3), -- 47 | Doces | Brasil | Namorada
('Fondue de chocolate', 4, 16, 6, 1, 20, 3), -- 48 | Doces | Suíça | Namorada
('Hot roll', 10, 12, 6, 3, 60, 4), -- 49 | Peixes e frutos do mar | Japão | Namorada
('Hambúrguer', 5, 9, 6, 2, 30, 5), -- 50 | Lanches | Estados Unidos | Namorada
('Risoto de parmesão', 2, 4, NULL, 4, 40, 5), -- 51 | Prato do dia | Itália | sem pessoa (Pobre Juan)
('Bacalhoada', 10, 5, 4, 3, 90, 5); -- 52 | Peixes e frutos do mar | Portugal | Tia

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
-- 27 Linguiça toscana: Linguiça toscana
(27, 52),
-- 28 Coração de frango: Coração de frango, Alho, Sal
(28, 58), (28, 3), (28, 1),
-- 29 Pão de alho: Pão francês, Alho, Manteiga, Maionese, Queijo parmesão
(29, 79), (29, 3), (29, 41), (29, 77), (29, 44),
-- 30 Queijo coalho: Queijo coalho
(30, 45),
-- 31 Farofa: Farinha de mandioca, Manteiga, Bacon, Cebola, Sal
(31, 69), (31, 41), (31, 55), (31, 22), (31, 1),
-- 32 Vinagrete: Tomate, Cebola, Pimentão, Vinagre, Azeite, Salsinha, Sal
(32, 24), (32, 22), (32, 26), (32, 16), (32, 19), (32, 7), (32, 1),
-- 33 Tacos: Tortilha, Carne moída, Alface, Tomate, Cebola, Queijo cheddar, Cominho, Pimenta calabresa
(33, 91), (33, 48), (33, 36), (33, 24), (33, 22), (33, 47), (33, 9), (33, 5),
-- 34 Pizza: Farinha de trigo, Fermento biológico, Molho de tomate, Mussarela, Orégano, Azeite
(34, 67), (34, 75), (34, 76), (34, 42), (34, 6), (34, 19),
-- 35 Ravioli na manteiga e sálvia: Farinha de trigo, Ovo, Ricota, Queijo parmesão, Manteiga, Sálvia, Sal
(35, 67), (35, 72), (35, 46), (35, 44), (35, 41), (35, 13), (35, 1),
-- 36 Salmão grelhado: Salmão, Limão, Azeite, Sal, Pimenta-do-reino
(36, 60), (36, 28), (36, 19), (36, 1), (36, 4),
-- 37 Moqueca de peixe: Filé de peixe, Leite de coco, Azeite de dendê, Tomate, Cebola, Pimentão, Coentro, Limão, Alho, Sal
(37, 61), (37, 89), (37, 21), (37, 24), (37, 22), (37, 26), (37, 8), (37, 28), (37, 3), (37, 1),
-- 38 Escondidinho de camarão: Camarão, Mandioca, Requeijão cremoso, Leite de coco, Tomate, Cebola, Alho, Manteiga, Queijo parmesão, Sal
(38, 62), (38, 34), (38, 43), (38, 89), (38, 24), (38, 22), (38, 3), (38, 41), (38, 44), (38, 1),
-- 39 Lombo com abacaxi: Lombo suíno, Abacaxi, Alho, Cebola, Limão, Sal, Pimenta-do-reino
(39, 53), (39, 30), (39, 3), (39, 22), (39, 28), (39, 1), (39, 4),
-- 40 Salada de manga: Manga, Cebola roxa, Pimentão, Limão, Azeite, Salsinha, Sal
(40, 31), (40, 23), (40, 26), (40, 28), (40, 19), (40, 7), (40, 1),
-- 41 Ratatouille: Berinjela, Abobrinha, Tomate, Pimentão, Cebola, Alho, Azeite, Tomilho, Sal
(41, 32), (41, 33), (41, 24), (41, 26), (41, 22), (41, 3), (41, 19), (41, 12), (41, 1),
-- 42 Panqueca doce: Farinha de trigo, Ovo, Leite, Açúcar, Óleo, Doce de leite
(42, 67), (42, 72), (42, 38), (42, 73), (42, 18), (42, 84),
-- 43 Brigadeiro: Leite condensado, Chocolate em pó, Manteiga, Chocolate granulado
(43, 39), (43, 80), (43, 41), (43, 83),
-- 44 Yakisoba: Macarrão para yakisoba, Peito de frango, Repolho, Cenoura, Brócolis, Cebola, Shoyu, Óleo
(44, 92), (44, 56), (44, 93), (44, 94), (44, 95), (44, 22), (44, 78), (44, 18),
-- 45 Poke: Arroz japonês, Salmão, Abacate, Pepino, Cebolinha, Gergelim, Shoyu
(45, 64), (45, 60), (45, 27), (45, 96), (45, 97), (45, 98), (45, 78),
-- 46 Macarrão ao molho branco: Macarrão, Leite, Manteiga, Farinha de trigo, Queijo parmesão, Noz-moscada, Sal
(46, 99), (46, 38), (46, 41), (46, 67), (46, 44), (46, 100), (46, 1),
-- 47 Pipoca doce: Milho de pipoca, Açúcar, Óleo, Corante alimentício
(47, 101), (47, 73), (47, 18), (47, 102),
-- 48 Fondue de chocolate: Chocolate meio amargo, Creme de leite, Morango, Banana
(48, 81), (48, 40), (48, 103), (48, 104),
-- 49 Hot roll: Arroz japonês, Salmão, Alga nori, Cream cheese, Farinha de rosca, Vinagre de arroz, Shoyu, Óleo
(49, 64), (49, 60), (49, 90), (49, 105), (49, 68), (49, 17), (49, 78), (49, 18),
-- 50 Hambúrguer: Pão de hambúrguer, Carne moída, Queijo cheddar, Bacon, Alface, Tomate, Cebola, Maionese, Sal
(50, 106), (50, 48), (50, 47), (50, 55), (50, 36), (50, 24), (50, 22), (50, 77), (50, 1),
-- 51 Risoto de parmesão: Arroz arbóreo, Vinho branco, Caldo de legumes, Cebola, Manteiga, Queijo parmesão, Azeite, Sal
(51, 108), (51, 109), (51, 110), (51, 22), (51, 41), (51, 44), (51, 19), (51, 1),
-- 52 Bacalhoada: Bacalhau, Batata, Cebola, Alho, Azeite, Azeitona, Ovo, Salsinha
(52, 107), (52, 25), (52, 22), (52, 3), (52, 19), (52, 35), (52, 72), (52, 7);

-- (prato, título, descrição, ANO)
INSERT INTO memoria (fkPrato, titulo, descricao, ano) VALUES
(14, 'A batata que virou paixão',
 'Em vez do lanche de sempre no shopping, minha mãe sugeriu uma batata recheada. Virou paixão: em casa eu pedia a de queijo com catupiry ou a de queijo, requeijão e presunto.',
 2017), -- prato 14: Batata recheada
(15, 'Chili com Doritos',
 'Minha mãe fez um chili mexicano e a combinação com Doritos virou uma das minhas comidas preferidas. Depois aprendi a gostar de guacamole também.',
 2016), -- prato 15: Chili mexicano com Doritos
(34, 'Fim de semana de pizza',
 'Nos fins de semana a gente fazia alguma gostosura em casa ou pedia pizza, outra comida que eu adoro.',
 2014), -- prato 34: Pizza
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
(41, 'O ratatouille do fim de ano',
 'Eu não gostava muito de legumes, mas meu paladar amadureceu: num fim de ano, para espanto da família, eu preparei um ratatouille para as festas.',
 2023), -- prato 41: Ratatouille
(3, 'Doces de fim de ano',
 'Nas festas de fim de ano não podem faltar rabanada, pudim de leite condensado, pavê de amendoim e mousse de maracujá. O pavê da vó é um dos que eu mais gosto.',
 2010), -- prato 3: Pavê de amendoim
(24, 'Fim de ano em Santos',
 'Costumamos passar as festas de fim de ano em Santos. Ir até lá e não comer frango a passarinho com batata frita é como se eu nem tivesse ido.',
 2018), -- prato 24: Frango a passarinho com batata frita
(33, 'Minha primeira comida mexicana',
 'Foi meu pai quem me levou para comer comida mexicana pela primeira vez.',
 2021), -- prato 33: Tacos
(5, 'Na cozinha da vó',
 'Com uns 5 anos, eu ficava do lado da minha vó, só observando ela cozinhar. Aos poucos ela foi me ensinando, e o primeiro jeito de ajudar foi no bolo do café da tarde.',
 2012), -- prato 5: Bolo de chocolate com brigadeiro
(25, 'O churrasco com o meu pai',
 'Foi o meu pai quem me apresentou o churrasco, a minha comida favorita desde que eu me entendo por gente.',
 2013), -- prato 25: Picanha
(52, 'Páscoa com bacalhau',
 'Na Páscoa sempre teve bacalhau, preparado pela minha tia, com a família inteira em volta da mesa.',
 2015), -- prato 52: Bacalhoada
(36, 'Meu primeiro salmão',
 'Com uns 10 anos, eu fiz salmão pela primeira vez, junto com a minha tia.',
 2017), -- prato 36: Salmão grelhado
(23, 'Rabanada de Natal com a vó',
 'Com uns 12 anos, eu fazia as rabanadas de Natal junto com a minha vó.',
 2019), -- prato 23: Rabanada
(44, 'Cozinhando com a minha namorada',
 'Desde 2023, eu e a minha namorada cozinhamos juntos e testamos pratos diferentes.',
 2023), -- prato 44: Yakisoba
(51, 'Pobre Juan',
 'Trabalhei na cozinha do Pobre Juan, um restaurante de parrilla, fazendo de tudo: fogão, parrilla, entradas e mise en place. Lá aprendi risotos, técnicas de preparo e cortes de carne.',
 2026), -- prato 51: Risoto de parmesão
(49, 'Um aniversário especial',
 'No meu aniversário deste ano, não consegui jantar com ninguém da minha família. Saí para comer comida japonesa com a minha namorada, e isso me marcou muito.',
 2026); -- prato 49: Hot roll

-- Fotos dos pratos (arquivos em public/assets/imgs/imgsPratos/)
-- Prato sem foto baixada: apague a linha dele, senão aparece imagem quebrada
UPDATE prato SET foto = 'brigadeiro-gourmet.jpg' WHERE idPrato = 1;
UPDATE prato SET foto = 'cookie.jpg' WHERE idPrato = 2;
UPDATE prato SET foto = 'pave-de-amendoin.jpg' WHERE idPrato = 3;
UPDATE prato SET foto = 'pao-recheado.jpg' WHERE idPrato = 4;
UPDATE prato SET foto = 'bolo-de-chocolate-com-brigadeiro.jpg' WHERE idPrato = 5;
UPDATE prato SET foto = 'pudim-de-leite-condensado.jpg' WHERE idPrato = 6;
UPDATE prato SET foto = 'mousse-de-maracuja.jpg' WHERE idPrato = 7;
UPDATE prato SET foto = 'mousse-de-limao.jpg' WHERE idPrato = 8;
UPDATE prato SET foto = 'brownie.jpg' WHERE idPrato = 9;
UPDATE prato SET foto = 'pastel-de-queijo.jpg' WHERE idPrato = 10;
UPDATE prato SET foto = 'coxinha-de-frango.jpg' WHERE idPrato = 11;
UPDATE prato SET foto = 'lasanha-de-carne.jpg' WHERE idPrato = 12;
UPDATE prato SET foto = 'bolinho-de-chuva.jpg' WHERE idPrato = 13;
UPDATE prato SET foto = 'batata-recheada.jpg' WHERE idPrato = 14;
UPDATE prato SET foto = 'chili-mexicano-com-doritos.jpg' WHERE idPrato = 15;
UPDATE prato SET foto = 'guacamole.jpg' WHERE idPrato = 16;
UPDATE prato SET foto = 'pizza-barquinha.jpg' WHERE idPrato = 17;
UPDATE prato SET foto = 'sushi.jpg' WHERE idPrato = 18;
UPDATE prato SET foto = 'frango-a-milanesa-com-arroz-e-batata-frita.jpg' WHERE idPrato = 19;
UPDATE prato SET foto = 'esfiha-de-carne.jpg' WHERE idPrato = 20;
UPDATE prato SET foto = 'esfiha-de-queijo.jpg' WHERE idPrato = 21;
UPDATE prato SET foto = 'kibe-frito.jpg' WHERE idPrato = 22;
UPDATE prato SET foto = 'rabanada.jpg' WHERE idPrato = 23;
UPDATE prato SET foto = 'frango-a-passarinho-com-batata-frita.jpg' WHERE idPrato = 24;
UPDATE prato SET foto = 'picanha.jpg' WHERE idPrato = 25;
UPDATE prato SET foto = 'fraldinha.jpg' WHERE idPrato = 26;
UPDATE prato SET foto = 'linguica-toscana.jpg' WHERE idPrato = 27;
UPDATE prato SET foto = 'coracao-de-frango.jpg' WHERE idPrato = 28;
UPDATE prato SET foto = 'pao-de-alho.jpg' WHERE idPrato = 29;
UPDATE prato SET foto = 'queijo-coalho.jpg' WHERE idPrato = 30;
UPDATE prato SET foto = 'farofa.jpg' WHERE idPrato = 31;
UPDATE prato SET foto = 'vinagrete.jpg' WHERE idPrato = 32;
UPDATE prato SET foto = 'tacos.jpg' WHERE idPrato = 33;
UPDATE prato SET foto = 'pizza.jpg' WHERE idPrato = 34;
UPDATE prato SET foto = 'ravioli-na-manteiga-e-salvia.jpg' WHERE idPrato = 35;
UPDATE prato SET foto = 'salmao-grelhado.jpg' WHERE idPrato = 36;
UPDATE prato SET foto = 'moqueca-de-peixe.jpg' WHERE idPrato = 37;
UPDATE prato SET foto = 'escondidinho-de-camarao.jpg' WHERE idPrato = 38;
UPDATE prato SET foto = 'lombo-com-abacaxi.jpg' WHERE idPrato = 39;
UPDATE prato SET foto = 'salada-de-manga.jpg' WHERE idPrato = 40;
UPDATE prato SET foto = 'ratatouille.jpg' WHERE idPrato = 41;
UPDATE prato SET foto = 'panqueca-doce.jpg' WHERE idPrato = 42;
UPDATE prato SET foto = 'brigadeiro.jpg' WHERE idPrato = 43;
UPDATE prato SET foto = 'yakisoba.jpg' WHERE idPrato = 44;
UPDATE prato SET foto = 'poke.jpg' WHERE idPrato = 45;
UPDATE prato SET foto = 'macarrao-ao-molho-branco.jpg' WHERE idPrato = 46;
UPDATE prato SET foto = 'pipoca-doce.jpg' WHERE idPrato = 47;
UPDATE prato SET foto = 'fondue-de-chocolate.jpg' WHERE idPrato = 48;
UPDATE prato SET foto = 'hot-roll.jpg' WHERE idPrato = 49;
UPDATE prato SET foto = 'hamburguer.jpg' WHERE idPrato = 50;
UPDATE prato SET foto = 'risoto.jpeg' WHERE idPrato = 51;
UPDATE prato SET foto = 'bacalhau.jpeg' WHERE idPrato = 52;

-- usuário de teste para login (senha em texto puro só para teste)
INSERT INTO usuario (nome, email, senha, autorizado) VALUES
('Usuário Teste', 'teste@teste.com', 'teste123', true),
('Nickolas', 'nickolas@gmail.com', 'Nickolas@2026', true),
('João', 'joao@gmail.com', 'Joao@2026', false);

-- Conferir
SELECT 'categoria' AS tabela, COUNT(*) AS total FROM categoria
UNION ALL SELECT 'origem', COUNT(*) FROM origem
UNION ALL SELECT 'pessoa', COUNT(*) FROM pessoa
UNION ALL SELECT 'ingrediente', COUNT(*) FROM ingrediente
UNION ALL SELECT 'prato', COUNT(*) FROM prato
UNION ALL SELECT 'prato_ingrediente', COUNT(*) FROM prato_ingrediente
UNION ALL SELECT 'memoria', COUNT(*) FROM memoria
UNION ALL SELECT 'usuario', COUNT(*) FROM usuario;