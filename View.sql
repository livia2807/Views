CREATE DATABASE BD_VIEW;
USE BD_VIEW;

CREATE TABLE FUNCIONARIO(
COD INT PRIMARY KEY auto_increment,
NOME VARCHAR(255),
ESPECIALIDADE VARCHAR(255)
);

INSERT INTO FUNCIONARIO(NOME, ESPECIALIDADE)
VALUES('ANNA', 'OFTALMA'),
	 ('LUCIA', 'PEDIATRA'),
     ('BRUNO', 'CIRURGIÃO'),
     ('KAIKY', 'DERMATOLOGISTA'),
     ('LETÍCIA', 'GERIATRA');
     
     SELECT * FROM FUNCIONARIO;

CREATE TABLE DEPENDENTES(
COD INT PRIMARY KEY auto_increment,
NOME VARCHAR(255),
COD_FUNC int,
foreign key (COD_FUNC) REFERENCES FUNCIONARIO (COD)
);

INSERT INTO DEPENDENTES(NOME, COD_FUNC)
VALUES('JÚLIA', 1),
	 ('BEATRIZ', 1),
     ('BRYAN', 3),
     ('PIERRE', 4),
     ('LUAN', 5);
     
     SELECT * FROM DEPENDENTES;
#----------------------------------------------------------------------------------------------------------------------------------------
CREATE VIEW VW_LISTA_FUNCIONARIO AS 
SELECT COD, NOME, ESPECIALIDADE
FROM FUNCIONARIO;

#EXECUTANDO VIEW
SELECT * FROM VW_LISTA_FUNCIONARIO;
#----------------------------------------------------------------------------------------------------------------------------------------

CREATE VIEW VW_LISTA_DEPENDENTES AS
SELECT NOME, COD_FUNC
FROM DEPENDENTES;

SELECT * FROM VW_LISTA_DEPENDENTES;
#----------------------------------------------------------------------------------------------------------------------------------------

CREATE VIEW VW_LISTA_FUNC_SEM_ESPECIALIDADE AS
SELECT COD NOME
FROM FUNCIONARIO
WHERE ESPECIALIDADE IS NULL;

SELECT * FROM VW_LISTA_FUNC_SEM_ESPECIALIDADE;
#----------------------------------------------------------------------------------------------------------------------------------------

CREATE VIEW VW_FUNCIONARIO_LETRA_A AS
SELECT COD, NOME
FROM FUNCIONARIO
WHERE NOME LIKE'A%';

SELECT * FROM VW_FUNCIONARIO_LETRA_A;
#----------------------------------------------------------------------------------------------------------------------------------------

CREATE VIEW VW_FUNCIONARIO_COM_DEPENDENTE AS
SELECT F.NOME AS NOME_FUNCIONARIO, D.NOME AS NOME_DEPENDENTES
FROM FUNCIONARIO F
INNER JOIN DEPENDENTES D
ON F.COD = D.COD_FUNC;

SELECT * FROM VW_FUNCIONARIO_COM_DEPENDENTE;
#----------------------------------------------------------------------------------------------------------------------------------------

CREATE VIEW VW_MOSTRAR_NUM_DEPENDENTES_POR_FUNCIONARIO AS
SELECT F.NOME AS NOME_FUNCIONARIO, COUNT(D.COD) AS QTDE_DEPENDENTES
FROM FUNCIONARIO F
INNER JOIN DEPENDENTES D
ON F.COD = D.COD_FUNC
GROUP BY F.NOME;

SELECT * FROM VW_MOSTRAR_NUM_DEPENDENTES_POR_FUNCIONARIO;


