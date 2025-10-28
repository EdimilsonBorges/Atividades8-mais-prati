-- Cardápio
INSERT INTO cardapio (nome, descricao, preco_unitario) VALUES
('Café Expresso', 'Café puro e intenso', 5.00),
('Cappuccino', 'Café com leite vaporizado e espuma', 7.50),
('Café Latte', 'Café com leite cremoso', 6.50),
('Mocha', 'Café com chocolate e chantilly', 8.00),
('Café Gelado', 'Café frio com gelo e leite', 6.00);

-- Comandas
INSERT INTO comanda (data, mesa, nome_cliente) VALUES
('2025-10-10', 1, 'Ana Paula'),
('2025-10-10', 2, 'Carlos Silva'),
('2025-10-11', 3, 'Bruno Mendes'),
('2025-10-12', 4, 'Fernanda Lima');

-- Itens de comanda
INSERT INTO item_comanda (codigo_comanda, codigo_cardapio, quantidade) VALUES
(1, 1, 2),   -- Ana Paula: 2 Expresso
(1, 2, 1),   -- Ana Paula: 1 Cappuccino
(2, 3, 1),   -- Carlos: 1 Latte
(3, 4, 2),   -- Bruno: 2 Mocha
(3, 5, 1),   -- Bruno: 1 Café Gelado
(4, 1, 1);   -- Fernanda: 1 Expresso
