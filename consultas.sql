-- 01 Listagem do cardápio ordenada por nome
SELECT codigo, nome, descricao, preco_unitario
FROM cardapio
ORDER BY nome;

-- 02 Listagem com todas as comandas com seus itens detalhados

SELECT 
    c.codigo AS codigo_comanda,
    c.data,
    c.mesa,
    c.nome_cliente,
    ca.nome AS nome_cafe,
    ca.descricao,
    i.quantidade,
    ca.preco_unitario,
    (i.quantidade * ca.preco_unitario) AS preco_total_cafe
FROM comanda c
JOIN item_comanda i ON i.codigo_comanda = c.codigo
JOIN cardapio ca ON ca.codigo = i.codigo_cardapio
ORDER BY c.data, c.codigo, ca.nome;


-- 03 Listagem com todas as comandas com o valor total de cada uma

SELECT 
    c.codigo,
    c.data,
    c.mesa,
    c.nome_cliente,
    SUM(i.quantidade * ca.preco_unitario) AS valor_total_comanda
FROM comanda c
JOIN item_comanda i ON i.codigo_comanda = c.codigo
JOIN cardapio ca ON ca.codigo = i.codigo_cardapio
GROUP BY c.codigo, c.data, c.mesa, c.nome_cliente
ORDER BY c.data;


-- 04 Listagem das comandas com mais de um tipo de café

SELECT 
    c.codigo,
    c.data,
    c.mesa,
    c.nome_cliente,
    SUM(i.quantidade * ca.preco_unitario) AS valor_total_comanda
FROM comanda c
JOIN item_comanda i ON i.codigo_comanda = c.codigo
JOIN cardapio ca ON ca.codigo = i.codigo_cardapio
GROUP BY c.codigo, c.data, c.mesa, c.nome_cliente
HAVING COUNT(DISTINCT i.codigo_cardapio) > 1
ORDER BY c.data;


-- 05 Listagem do total de faturamento por data

SELECT 
    c.data,
    SUM(i.quantidade * ca.preco_unitario) AS faturamento_total
FROM comanda c
JOIN item_comanda i ON i.codigo_comanda = c.codigo
JOIN cardapio ca ON ca.codigo = i.codigo_cardapio
GROUP BY c.data
ORDER BY c.data;
