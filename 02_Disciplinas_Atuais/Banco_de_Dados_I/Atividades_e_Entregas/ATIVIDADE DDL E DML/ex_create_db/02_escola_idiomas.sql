
-- ============================================================
-- Modelo 2 - Escola de Idiomas
-- Aluno: Lucas Daniel Cunha dos Santos
-- Disciplina: Banco de Dados I (CEUB)
-- ============================================================

-- CREATE DATABASE escola_idiomas;

CREATE TABLE professores (
    cpf  CHAR(11) PRIMARY KEY,
    nome VARCHAR(80) NOT NULL
);

CREATE TABLE disciplinas (
    id_disciplina SERIAL PRIMARY KEY,
    nome          VARCHAR(50) NOT NULL
);

-- turmas recebe duas FKs: professor e disciplina
CREATE TABLE turmas (
    id_turma      SERIAL PRIMARY KEY,
    sala          VARCHAR(20) NOT NULL,
    cpf_prof      CHAR(11) NOT NULL REFERENCES professores (cpf),
    id_disciplina INT NOT NULL REFERENCES disciplinas (id_disciplina)
);

CREATE TABLE alunos (
    matricula SERIAL PRIMARY KEY,
    nome      VARCHAR(80) NOT NULL,
    id_turma  INT NOT NULL REFERENCES turmas (id_turma)
);
