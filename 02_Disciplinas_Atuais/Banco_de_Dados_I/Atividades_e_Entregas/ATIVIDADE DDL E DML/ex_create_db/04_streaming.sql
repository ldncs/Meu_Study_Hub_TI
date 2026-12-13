
-- ============================================================
-- Modelo 4 - Streaming
-- Aluno: Lucas Daniel Cunha dos Santos
-- Disciplina: Banco de Dados I (CEUB)
-- ============================================================

-- CREATE DATABASE streaming;

CREATE TABLE planos (
    id_plano SERIAL PRIMARY KEY,
    preco DECIMAL(8,2) NOT NULL
);

CREATE TABLE generos (
    id_genero SERIAL PRIMARY KEY,
    nome VARCHAR(40) NOT NULL
);

CREATE TABLE diretores (
    id_diretor SERIAL PRIMARY KEY,
    nome VARCHAR(80) NOT NULL
);

CREATE TABLE usuarios (
    id_usuario SERIAL PRIMARY KEY,
    email VARCHAR(120) NOT NULL,
    id_plano INT NOT NULL REFERENCES planos (id_plano)
);

CREATE TABLE filmes (
    id_filme SERIAL PRIMARY KEY,
    titulo VARCHAR(80) NOT NULL,
    ano INT,
    id_genero INT NOT NULL REFERENCES generos (id_genero),
    id_diretor INT NOT NULL REFERENCES diretores (id_diretor)
);

CREATE TABLE assistidos (
    id_usuario INT NOT NULL REFERENCES usuarios (id_usuario),
    id_filme INT NOT NULL REFERENCES filmes (id_filme),
    PRIMARY KEY (id_usuario, id_filme)
);
