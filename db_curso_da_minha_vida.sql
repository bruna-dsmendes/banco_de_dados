CREATE DATABASE db_curso_da_minha_vida;

USE db_curso_da_minha_vida;

CREATE TABLE tb_categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    modalidade VARCHAR(30) NOT NULL
);

CREATE TABLE tb_cursos (
    id_curso INT AUTO_INCREMENT PRIMARY KEY,
    curso VARCHAR(100) NOT NULL,
    preco DECIMAL(7,2) NOT NULL,
    qtd_horas INT NOT NULL,
    instrutor VARCHAR(50) NOT NULL,
    id_categoria INT,
    CONSTRAINT fk_cursos_categorias FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id_categoria)
);

INSERT INTO tb_categorias (nome, modalidade) VALUES 
('Java', 'EAD'),
('JavaScript', 'EAD'),
('Desenvolvimento Web', 'Presencial'),
('Data Science', 'Presencial'),
('Gestão e Negócios', 'EAD'),
('Design UX/UI', 'Presencial');

INSERT INTO tb_cursos (curso, preco, qtd_horas, instrutor, id_categoria) VALUES 
('Java Full Stack', 950.00, 120, 'Yuri da Silva', 1),
('Spring Boot', 450.00, 60, 'Indio Medeiros', 1),
('React.js Completo', 450.00, 40, 'Daniel Morales', 2),
('JavaScript Moderno ES6', 299.90, 30, 'Bruno Souza', 2),
('C# Start', 1390.00, 120, 'André Campos', 3),
('Python para Análise de Dados', 750.00, 80, 'Felipe Matos', 4),
('Product Management na Prática', 850.00, 45, 'Diogo Becker', 5),
('UI Design do Zero ao Avançado', 490.00, 100, 'Alvaro Souza', 6);

SELECT * FROM tb_categorias;

SELECT * FROM tb_cursos;

SELECT * FROM tb_cursos WHERE preco > 500.00;

SELECT * FROM tb_cursos WHERE preco BETWEEN 600.00 AND 1000.00;

SELECT * FROM tb_cursos WHERE curso LIKE '%J%';

SELECT c.id_curso, c.curso, c.preco, c.qtd_horas, cat.nome, cat.modalidade
FROM tb_cursos c INNER JOIN tb_categorias cat ON c.id_categoria = cat.id_categoria;

SELECT c.id_curso, c.curso, c.preco, cat.nome FROM tb_cursos c
INNER JOIN tb_categorias cat ON c.id_categoria = cat.id_categoria
WHERE cat.nome = 'Java';
