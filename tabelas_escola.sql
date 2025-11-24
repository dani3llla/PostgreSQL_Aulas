create table professores (
	id serial,
	nome varchar(100) not null,
	especialidade varchar(100),
	datanascimento date,
	dataadmissao timestamp,
	inativo boolean,
	resumo text,
	salario numeric(10,2)
)

select * from professores

INSERT INTO professores (nome, especialidade, datanascimento, dataadmissao, inativo, resumo, salario)
VALUES('Daniela', 'Back-End','2007-05-03', '2025-03-03 09:00:00', FALSE, 'Professora Back-End', 3000.00),
('Julia', 'Matemática','2008-02-03', '2023-01-03 10:00:00', FALSE, 'Professora', 5000.00),
('Mariana', 'Médica','2002-10-13', '2020-02-02 11:00:00', FALSE, 'Pediatra', 10000.00),
('Rebecca', 'Designer','2000-10-22', '2023-12-01 08:00:00', FALSE, 'Designer Junior', 3000.00),
('Juliano', 'Programador ADVPL','2001-01-01', '2022-08-03 12:00:00', FALSE, 'Especialista em TOTVS Protheus e ADVPL', 9000.00),
('Mauricio', 'Química','2001-02-10', '2025-03-03 09:00:00', FALSE, 'Professor Eng-Química na USP', 3000.00),
('Carla', 'Programadora Swift','2006-05-03', '2022-10-10 10:00:00', FALSE, 'Especialista na Linguagem de programação Swift', 12000.00),
('Luana', 'Fotógrafa','2005-05-05', '2021-02-01 18:00:00', FALSE, 'Formada em Fotografia.', 3000.00),
('Sandro', 'Recursos Humanos','2007-05-03', '2001-01-10 16:00:00', FALSE, 'Especialista em Recursos Humanos, Formado em Psicologia', 7000.00),
('Maria Joaquina', 'Estudante - Jovem Aprendiz','2003-10-03', '2025-03-03 09:00:00', FALSE, 'Embarque Nesse Carrosel', 3000.00)

UPDATE professores
SET salario = 5000.00
WHERE id = 1

UPDATE professores
SET resumo = 'Testando comando update'
WHERE id = 5

UPDATE professores
SET nome = 'Carlos Andrade', especialidade = 'História'
WHERE id = 3

UPDATE professores
SET salario = salario * 1.10;

ALTER TABLE professores
ADD COLUMN email VARCHAR(150)

UPDATE professores
SET email = 'mauricioprofessor@gmail.com'
WHERE id  = 6

ALTER TABLE professores
RENAME COLUMN resumo to biografia

ALTER TABLE professores
DROP COLUMN inativo

delete from professores
where especialidade = 'Programador'

delete from professores
where salario < 5000

select nome, especialidade from professores

select * from professores