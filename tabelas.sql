CREATE TABLE cardapio (
    codigo SERIAL PRIMARY KEY,
    nome VARCHAR(100) UNIQUE NOT NULL,
    descricao TEXT,
    preco_unitario NUMERIC(10,2) NOT NULL
);

CREATE TABLE comanda (
    codigo SERIAL PRIMARY KEY,
    data DATE NOT NULL,
    mesa INTEGER NOT NULL,
    nome_cliente VARCHAR(100) NOT NULL
);

CREATE TABLE item_comanda (
    codigo_comanda INTEGER REFERENCES comanda(codigo),
    codigo_cardapio INTEGER REFERENCES cardapio(codigo),
    quantidade INTEGER NOT NULL CHECK (quantidade > 0),
    PRIMARY KEY (codigo_comanda, codigo_cardapio)
);
