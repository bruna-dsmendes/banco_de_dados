CREATE DATABASE db_registro_escola;
USE db_registro_escola;

CREATE TABLE tb_estudantes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    data_nascimento DATE NOT NULL,
    turma VARCHAR(10) NOT NULL,
    nota_final DECIMAL(3, 1) NOT NULL,
    matricula_ativa BOOLEAN DEFAULT TRUE
);

INSERT INTO tb_estudantes (nome, data_nascimento, turma, nota_final, matricula_ativa) VALUES
('Bruna Mendes', '2018-02-01', '2º Ano B', 8.5, TRUE),
('Melissa Queiroz', '2018-04-20', '2º Ano B', 6.2, TRUE),
('Patric Pereira', '2018-05-14', '2º Ano B', 9.0, TRUE),
('Thomas Queiroz', '2018-07-31', '2º Ano B', 5.5, TRUE),
('Beatriz Carvalho', '2018-06-29', '2º Ano B', 7.8, TRUE),
('Luana Nascimento', '2018-03-09', '2º Ano B', 4.8, TRUE),
('Gabriel Queiroz', '2018-05-11', '2º Ano B', 9.5, TRUE),
('Maju Nascimento', '2018-06-20', '2º Ano B', 6.8, TRUE);

SELECT * FROM tb_estudantes WHERE nota_final > 7.0;

SELECT * FROM tb_estudantes WHERE nota_final < 7.0;

UPDATE tb_estudantes 
SET nota_final = 7.5 
WHERE id = 2;

SELECT * FROM tb_estudantes WHERE id = 2;