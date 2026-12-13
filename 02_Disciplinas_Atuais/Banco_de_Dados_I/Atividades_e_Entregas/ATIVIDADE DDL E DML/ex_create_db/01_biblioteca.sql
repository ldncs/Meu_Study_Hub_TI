
-- ============================================================
-- Modelo 1 - Biblioteca
-- Aluno: Lucas Daniel Cunha dos Santos
-- Disciplina: Banco de Dados I (CEUB)
-- ============================================================

-- CREATE DATABASE biblioteca;

-- Tabela pai
CREATE TABLE editoras (
    id_editora SERIAL PRIMARY KEY,
    nome VARCHAR(60) NOT NULL
);

-- Tabela pai
CREATE TABLE autores (
    id_autor SERIAL PRIMARY KEY,
    nome VARCHAR(30) NOT NULL
);

-- Tabela filha
CREATE TABLE livros (
    id_livro SERIAL PRIMARY KEY,
    titulo VARCHAR(80) NOT NULL,
    ano INT,
    id_editora INT NOT NULL REFERENCES editoras (id_editora),
    id_autor INT NOT NULL REFERENCES autores (id_autor)
);
