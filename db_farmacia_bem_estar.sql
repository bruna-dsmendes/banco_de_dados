CREATE DATABASE db_farmacia_bem_estar;

USE db_farmacia_bem_estar;

CREATE TABLE tb_categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    tipo_categoria VARCHAR(50) NOT NULL,
    precisa_receita BOOLEAN NOT NULL
);

CREATE TABLE tb_produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(6,2) NOT NULL,
    fabricante VARCHAR(50) NOT NULL,
    validade DATE NOT NULL,
    id_categoria INT,
    CONSTRAINT fk_produtos_categorias FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id_categoria)
);

INSERT INTO tb_categorias (tipo_categoria, precisa_receita) VALUES 
('Infantil', FALSE),
('Medicamentos Controlados', TRUE), 
('Primeiros Socorros', FALSE), 
('Cosméticos', FALSE), 
('Higiene Pessoal', FALSE), 
('Geriatria', FALSE);

INSERT INTO tb_produtos (nome, preco, fabricante, validade, id_categoria) VALUES 
('Shampoo Glicerina 200ml', 17.90, 'Granado', '2028-07-31', 1),
('Fralda Pampers G', 55.80, 'Pampers', '2026-11-05', 1),
('Amoxicilina 500mg', 45.90, 'EMS', '2026-11-15', 2),
('Sertralina 50mg', 12.50, 'Medley', '2026-09-09', 2),
('Dipirona 500mg', 7.50, 'Medley', '2027-12-31', 3),
('Solução Antisséptica 30ml', 29.99, 'Merthiolate', '2027-02-25', 3),
('Protetor Solar FPS 60', 79.90, 'La Roche-Posay', '2028-05-20', 4),
('Creme Hidratante Corporal', 55.00, 'Cerave', '2028-02-10', 4),
('Enxaguante Bocal', 12.50, 'Colgate', '2027-01-01', 5),
('Sabonete intimo', 27.49, 'Needs', '2027-10-26', 5),
('Suplemento de Ômega 3', 85.00, 'Capsugel', '2027-10-15', 6);

SELECT * FROM tb_produtos;

SELECT * FROM tb_categorias;

SELECT * FROM tb_produtos WHERE preco > 50.00;

SELECT * FROM tb_produtos WHERE preco BETWEEN 5.00 AND 60.00;

SELECT * FROM tb_produtos WHERE nome LIKE '%C%';

SELECT p.id_produto, p.nome, p.preco, p.fabricante, c.tipo_categoria, c.precisa_receita
FROM tb_produtos p INNER JOIN tb_categorias c ON p.id_categoria = c.id_categoria;

SELECT p.id_produto, p.nome, p.preco, c.tipo_categoria
FROM tb_produtos p INNER JOIN tb_categorias c ON p.id_categoria = c.id_categoria
WHERE c.tipo_categoria = 'Cosméticos';
