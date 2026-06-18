--1. Criar banco de dados--
CREATE DATABASE EscolaDB;

--2. selecionar o banco--
USE EscolaDB;

--3. Criar a tabela de turmas--
CREATE TABLE turmas(
id INT PRIMARY KEY IDENTITY (1,1), --auto incremento--
nome VARCHAR (80) NOT NULL,  
turno VARCHAR (10)
);

--4. Criar tabela de alunos 
CREATE TABLE alunos(
id INT PRIMARY KEY IDENTITY (1,1), 
nome VARCHAR (80) NOT NULL,  
email VARCHAR (100) UNIQUE,
turma_id INT

FOREIGN KEY (TURMA_ID) REFERENCES TURMAS (ID));

--5.ADICIONAR ITENS NAS TABELAS (DDL)--
INSERT INTO turmas (nome, turno) VALUES ('Programador Full Stack'.'Manha');
INSERT INTO turmas (nome, turno) VALUES ('Programador Full Stack'.'tarde');

INSERT INTO Alunos (nome, email, turma_id) VALUES ('Dyel'.'helandyel.duarte@aluno.senai.br' 1)
INSERT INTO Alunos (nome, email, turma_id) VALUES ('Dyel2'.'helandyel.@aluno' 2)
INSERT INTO Alunos (nome, email, turma_id) VALUES ('Dyel3'.'duarte@aluno.br' 3)

;

--6.  Mostrar as duas tabelas (juntas)--
SELECT alunos.nome AS 'nome aluno,'
       alunos.email AS 'EMAIL',

*from alunos;

SELECT 
       turmas.nome AS 'nome da turma',
	   turmas.turno AS 'turno'

*from turmas;
       