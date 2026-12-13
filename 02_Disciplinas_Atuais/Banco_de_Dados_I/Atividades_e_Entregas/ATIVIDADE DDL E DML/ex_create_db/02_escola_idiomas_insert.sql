-- ============================================================
-- Povoamento (INSERT) - Modelo 2 - Escola de Idiomas
-- Aluno: Lucas Daniel Cunha dos Santos
-- Disciplina: Banco de Dados I (CEUB)
-- ============================================================
-- Dados fictícios gerados com apoio de IA (Claude). A consulta de
-- conferência no final do arquivo mostra as contagens e confirma
-- as cardinalidades mínimas do modelo conceitual.
--
-- 02_escola_idiomas.sql.

-- Assim o script pode ser executado mais de uma vez sem quebrar as FKs.
TRUNCATE TABLE alunos, turmas, professores, disciplinas RESTART IDENTITY CASCADE;

-- Tabelas pai primeiro: disciplinas e professores
INSERT INTO disciplinas (nome) VALUES
    ('Inglês'),
    ('Espanhol'),
    ('Francês'),
    ('Alemão'),
    ('Italiano'),
    ('Japonês');

INSERT INTO professores (cpf, nome) VALUES
    ('61411195655', 'Diego Moreira Ferreira'),
    ('31097074544', 'Juliana Teixeira Dias'),
    ('72547876701', 'Vinícius Lima Barbosa'),
    ('46327948642', 'Nicolas Barbosa Santos'),
    ('19911528251', 'Yasmin Dias Ferreira'),
    ('61102463523', 'Heitor Rocha Martins'),
    ('72841286150', 'Igor Araújo Soares'),
    ('58384227349', 'Diego Fernandes Monteiro'),
    ('65927709613', 'Letícia Soares Lima'),
    ('26807464657', 'Carla Araújo Silva'),
    ('75851389389', 'Diego Almeida Monteiro'),
    ('66057872185', 'Amanda Monteiro Martins'),
    ('06399631610', 'Rodrigo Ferreira Fernandes'),
    ('83499379201', 'Bruno Ferreira Costa'),
    ('09674892702', 'Lucas Rodrigues Soares');

-- turmas: cada uma tem 1 professor (CPF existente) e 1 disciplina
INSERT INTO turmas (sala, cpf_prof, id_disciplina) VALUES
    ('Sala 101', '61411195655', 1),
    ('Sala 102', '61411195655', 1),
    ('Sala 103', '31097074544', 2),
    ('Sala 104', '31097074544', 2),
    ('Sala 105', '72547876701', 3),
    ('Sala 106', '72547876701', 3),
    ('Sala 107', '46327948642', 4),
    ('Sala 108', '46327948642', 4),
    ('Sala 109', '19911528251', 5),
    ('Sala 110', '19911528251', 5),
    ('Sala 201', '61102463523', 6),
    ('Sala 202', '61102463523', 6),
    ('Sala 203', '72841286150', 1),
    ('Sala 204', '72841286150', 1),
    ('Sala 205', '58384227349', 2),
    ('Sala 206', '58384227349', 2),
    ('Sala 207', '65927709613', 3),
    ('Sala 208', '65927709613', 3),
    ('Sala 209', '26807464657', 4),
    ('Sala 210', '26807464657', 4),
    ('Sala 301', '75851389389', 5),
    ('Sala 302', '75851389389', 5),
    ('Sala 303', '66057872185', 6),
    ('Sala 304', '66057872185', 6),
    ('Sala 305', '06399631610', 1),
    ('Sala 306', '06399631610', 1),
    ('Sala 307', '83499379201', 2),
    ('Sala 308', '83499379201', 2),
    ('Sala 309', '09674892702', 3),
    ('Sala 310', '09674892702', 3);

-- alunos: cada um pertence a 1 turma; toda turma tem pelo menos 1 aluno
INSERT INTO alunos (nome, id_turma) VALUES
    ('Patrícia Ribeiro Soares', 1),
    ('Fabiana Fernandes Ferreira', 2),
    ('Letícia Teixeira Carvalho', 3),
    ('Juliana Soares Monteiro', 4),
    ('Leonardo Ribeiro Teixeira', 5),
    ('Letícia Ferreira Cardoso', 6),
    ('Fernando Nunes Mendes', 7),
    ('Matheus Rocha Soares', 8),
    ('Pedro Lopes Lima', 9),
    ('Camila Dias Cavalcanti', 10),
    ('Matheus Ribeiro Vieira', 11),
    ('Igor Monteiro Fernandes', 12),
    ('Igor Almeida Lopes', 13),
    ('Eduardo Pereira Costa', 14),
    ('Guilherme Moreira Ferreira', 15),
    ('Beatriz Lima Cardoso', 16),
    ('Helena Moreira Soares', 17),
    ('Débora Barbosa Vieira', 18),
    ('Giovana Gomes Mendes', 19),
    ('Nicolas Lopes Soares', 20),
    ('Diego Monteiro Dias', 21),
    ('Beatriz Cavalcanti Oliveira', 22),
    ('Bernardo Mendes Silva', 23),
    ('Mariana Mendes Souza', 24),
    ('Daniel Vieira Rocha', 25),
    ('Daniel Lima Vieira', 26),
    ('Olívia Dias Cavalcanti', 27),
    ('Gabriela Cardoso Soares', 28),
    ('Isabela Araújo Lima', 29),
    ('Pedro Moreira Alves', 30),
    ('Daniel Carvalho Cavalcanti', 23),
    ('Helena Cardoso Santos', 7),
    ('Lucas Pereira Dias', 25),
    ('Bruno Oliveira Souza', 3),
    ('Eduarda Silva Santos', 12),
    ('Igor Monteiro Silva', 1),
    ('Diego Lima Rodrigues', 29),
    ('Karen Mendes Ferreira', 16),
    ('Rodrigo Nunes Silva', 18),
    ('Elisa Vieira Santos', 27),
    ('Pedro Rodrigues Santos', 22),
    ('Ana Ribeiro Barbosa', 22),
    ('Henrique Gomes Costa', 3),
    ('Otávio Silva Gomes', 25),
    ('Letícia Fernandes Cardoso', 19),
    ('Gustavo Mendes Santos', 16),
    ('Rafaela Cardoso Martins', 30),
    ('Beatriz Nunes Rodrigues', 22),
    ('Natália Pereira Oliveira', 30),
    ('Eduardo Dias Costa', 11),
    ('Gabriela Silva Almeida', 15),
    ('Isabela Soares Vieira', 9),
    ('Marcela Martins Lopes', 29),
    ('Patrícia Costa Rodrigues', 17),
    ('Gustavo Carvalho Rocha', 15),
    ('Bruno Nunes Fernandes', 1),
    ('Isabela Dias Santos', 3),
    ('Rafaela Santos Rodrigues', 20),
    ('Karen Ferreira Souza', 25),
    ('Matheus Rocha Pereira', 12),
    ('Patrícia Monteiro Nunes', 6),
    ('Helena Almeida Oliveira', 25),
    ('Rafaela Oliveira Vieira', 25),
    ('Olívia Barbosa Teixeira', 26),
    ('Beatriz Nunes Ribeiro', 13),
    ('Rafaela Dias Carvalho', 9),
    ('Samuel Soares Cardoso', 22),
    ('Ana Rodrigues Santos', 21),
    ('Elisa Carvalho Ferreira', 26),
    ('Henrique Soares Mendes', 27),
    ('Felipe Pereira Souza', 28),
    ('Gabriela Silva Ferreira', 24),
    ('Leonardo Pereira Souza', 5),
    ('Nicolas Silva Soares', 2),
    ('Vinícius Fernandes Rocha', 6),
    ('Elisa Alves Dias', 16),
    ('Leonardo Alves Mendes', 13),
    ('Heitor Carvalho Soares', 15),
    ('Daniel Cavalcanti Carvalho', 22),
    ('Rodrigo Vieira Ferreira', 10),
    ('Gabriela Dias Teixeira', 5),
    ('Natália Ribeiro Silva', 1),
    ('Rodrigo Monteiro Souza', 10),
    ('Beatriz Ribeiro Gomes', 18),
    ('Guilherme Monteiro Ribeiro', 15),
    ('Vinícius Silva Araújo', 1),
    ('Fabiana Carvalho Souza', 12),
    ('Gabriela Gomes Alves', 2),
    ('Marcela Dias Moreira', 18),
    ('Bruno Teixeira Almeida', 28),
    ('Daniel Carvalho Rocha', 13),
    ('Otávio Almeida Alves', 19),
    ('Yasmin Barbosa Oliveira', 15),
    ('Ana Gomes Silva', 7),
    ('Diego Gomes Monteiro', 28),
    ('Igor Oliveira Pereira', 22),
    ('Leonardo Lopes Alves', 10),
    ('Henrique Vieira Ribeiro', 16),
    ('Fernando Nunes Almeida', 21),
    ('Isabela Cardoso Ribeiro', 5);

-- Conferência: contagens e cardinalidades (as "violações" devem ser 0)
SELECT 'disciplinas' AS tabela, COUNT(*) AS total FROM disciplinas
UNION ALL SELECT 'professores', COUNT(*) FROM professores
UNION ALL SELECT 'turmas', COUNT(*) FROM turmas
UNION ALL SELECT 'alunos', COUNT(*) FROM alunos
UNION ALL SELECT 'violação: professor sem turma', COUNT(*) FROM professores p
          WHERE NOT EXISTS (SELECT 1 FROM turmas t WHERE t.cpf_prof = p.cpf)
UNION ALL SELECT 'violação: disciplina sem turma', COUNT(*) FROM disciplinas d
          WHERE NOT EXISTS (SELECT 1 FROM turmas t WHERE t.id_disciplina = d.id_disciplina)
UNION ALL SELECT 'violação: turma sem aluno', COUNT(*) FROM turmas t
          WHERE NOT EXISTS (SELECT 1 FROM alunos a WHERE a.id_turma = t.id_turma);
