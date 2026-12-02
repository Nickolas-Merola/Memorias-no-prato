-- 1) No INSERT de origem: troque o ';' do fim de ('Grécia') por ',' e acrescente:
('Suíça'); -- 16

-- 2) No INSERT de ingrediente: troque o ';' do fim de ('Tortilha', ...) por ',' e acrescente:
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
('Pão de hambúrguer', 'Padaria'); -- 106

-- 3) No INSERT de prato: troque o ';' do fim de ('Brigadeiro', ...) por ',' e acrescente
--    (troque cada NULL pela sua nota de 1 a 5):
('Yakisoba', 3, 12, 6, 3, 40, NULL), -- 46 | Massas | Japão | Namorada
('Poke', 10, 9, 6, 2, 30, NULL), -- 47 | Peixes e frutos do mar | Estados Unidos | Namorada
('Macarrão ao molho branco', 3, 4, 6, 2, 30, NULL), -- 48 | Massas | Itália | Namorada
('Pipoca doce', 4, 1, 6, 1, 15, NULL), -- 49 | Doces | Brasil | Namorada
('Fondue de chocolate', 4, 16, 6, 1, 20, NULL), -- 50 | Doces | Suíça | Namorada
('Hot roll', 10, 12, 6, 3, 60, NULL), -- 51 | Peixes e frutos do mar | Japão | Namorada
('Algodão doce', 4, 9, 6, 2, 10, NULL), -- 52 | Doces | Estados Unidos | Namorada
('Hambúrguer', 5, 9, 6, 2, 30, NULL); -- 53 | Lanches | Estados Unidos | Namorada

-- 4) No INSERT de prato_ingrediente: troque o ';' do fim de (45, 83) por ',' e acrescente:
-- 46 Yakisoba: Macarrão para yakisoba, Peito de frango, Repolho, Cenoura, Brócolis, Cebola, Shoyu, Óleo
(46, 92), (46, 56), (46, 93), (46, 94), (46, 95), (46, 22), (46, 78), (46, 18),
-- 47 Poke: Arroz japonês, Salmão, Abacate, Pepino, Cebolinha, Gergelim, Shoyu
(47, 64), (47, 60), (47, 27), (47, 96), (47, 97), (47, 98), (47, 78),
-- 48 Macarrão ao molho branco: Macarrão, Leite, Manteiga, Farinha de trigo, Queijo parmesão, Noz-moscada, Sal
(48, 99), (48, 38), (48, 41), (48, 67), (48, 44), (48, 100), (48, 1),
-- 49 Pipoca doce: Milho de pipoca, Açúcar, Óleo, Corante alimentício
(49, 101), (49, 73), (49, 18), (49, 102),
-- 50 Fondue de chocolate: Chocolate meio amargo, Creme de leite, Morango, Banana
(50, 81), (50, 40), (50, 103), (50, 104),
-- 51 Hot roll: Arroz japonês, Salmão, Alga nori, Cream cheese, Farinha de rosca, Vinagre de arroz, Shoyu, Óleo
(51, 64), (51, 60), (51, 90), (51, 105), (51, 68), (51, 17), (51, 78), (51, 18),
-- 52 Algodão doce: Açúcar, Corante alimentício
(52, 73), (52, 102),
-- 53 Hambúrguer: Pão de hambúrguer, Carne moída, Queijo cheddar, Bacon, Alface, Tomate, Cebola, Maionese, Sal
(53, 106), (53, 48), (53, 47), (53, 55), (53, 36), (53, 24), (53, 22), (53, 77), (53, 1);