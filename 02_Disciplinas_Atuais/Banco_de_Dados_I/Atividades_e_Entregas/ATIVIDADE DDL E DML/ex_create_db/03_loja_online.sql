-- ============================================================
-- Modelo 3 - Loja Online
-- Aluno: Lucas Daniel Cunha dos Santos
-- Disciplina: Banco de Dados I (CEUB)
-- ============================================================

-- CREATE DATABASE loja_online;

-- Tabela pai: não depende de ninguém
CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nome       VARCHAR(80) NOT NULL
);

-- Tabela pai: não depende de ninguém
CREATE TABLE categorias (
    id_categoria SERIAL PRIMARY KEY,
    nome         VARCHAR(40) NOT NULL
);

-- Todo produto pertence a exatamente uma categoria (1,1): FK NOT NULL
CREATE TABLE produtos (
    id_produto   SERIAL PRIMARY KEY,
    nome         VARCHAR(80) NOT NULL,
    -- Regra CHECK: preço não pode ser negativo
    preco        DECIMAL(8,2) NOT NULL CHECK (preco >= 0),
    id_categoria INT NOT NULL REFERENCES categorias (id_categoria)
);

-- Todo pedido é feito por exatamente um cliente (1,1): FK NOT NULL
CREATE TABLE pedidos (
    id_pedido  SERIAL PRIMARY KEY,
    data       DATE NOT NULL,
    id_cliente INT NOT NULL REFERENCES clientes (id_cliente)
);

-- Tabela associativa (N:N entre pedidos e produtos)
CREATE TABLE item_pedido (
    id_pedido  INT NOT NULL REFERENCES pedidos (id_pedido),
    id_produto INT NOT NULL REFERENCES produtos (id_produto),
    -- Regra CHECK: não existe item com quantidade zero ou negativa
    quantidade INT NOT NULL CHECK (quantidade > 0),
    PRIMARY KEY (id_pedido, id_produto)  -- PK composta: as duas FKs juntas
);