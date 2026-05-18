CREATE DATABASE db_cidade_das_carnes;

USE db_cidade_das_carnes;

CREATE TABLE tb_categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(50) NOT NULL,
    refrigerado BOOLEAN NOT NULL
);

CREATE TABLE tb_produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(6,2) NOT NULL,
    validade DATE NOT NULL,
    corte VARCHAR(50) NOT NULL,
    id_categoria INT,
    CONSTRAINT fk_produtos_categorias FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id_categoria)
);

-- inserir itens na tabela categoria e indicar se são refrigerados
INSERT INTO tb_categorias (tipo, refrigerado) VALUES 
('Bovinos', TRUE),
('Aves', TRUE),
('Suínos', TRUE),
('Embutidos', TRUE),
('Temperos', FALSE);

-- Inserir produtos na tabela
INSERT INTO tb_produtos (nome, preco, validade, corte, id_categoria) VALUES 
('Picanha', 99.00, '2026-06-15', 'Peça', 1),
('Fraldinha', 67.00, '2026-06-10', 'Peça', 1),
('Coração de galinha', 25.00, '2026-06-01', 'Fatiado', 2),
('Coxa de Frango', 18.90, '2026-06-01', 'Pedaço', 2),
('Costelinha de Porco', 45.00, '2026-06-12', 'Tira', 3),
('Linguiça Toscana', 28.00, '2026-07-05', 'Gomo', 4),
('Linguiça Apimentada', 26.50, '2026-05-26', 'Gomo', 4),
('Sal Grosso', 5.00, '2028-12-31', 'Pacote', 5),
('Lemon Pepper', 13.90, '2026-11-22', 'Pacote', 5);

-- Alterar nome e valor de um item já inserido
UPDATE tb_produtos 
SET nome = 'Tulipa de Frango', preco = 19.90 
WHERE id_produto = 4;

-- Visualizações 

-- Visualizar produtos acima de 50 reais
SELECT * FROM tb_produtos WHERE preco > 50.00;

-- Visualizar produtos com valor entre 50 e 150 reais
SELECT * FROM tb_produtos WHERE preco BETWEEN 50.00 AND 150.00;

-- Visualizar itens que contenham a letra C
SELECT * FROM tb_produtos WHERE nome LIKE '%C%';

-- Une as tabelas, e tras visualização completa de ambas
SELECT p.id_produto, p.nome, p.preco, p.corte, c.tipo, c.refrigerado
FROM tb_produtos p INNER JOIN tb_categorias c ON p.id_categoria = c.id_categoria;

-- Une as tabelas, mas filtra apenas dados de uma categoria
SELECT p.id_produto, p.nome, p.preco, p.corte, c.tipo
FROM tb_produtos p INNER JOIN tb_categorias c ON p.id_categoria = c.id_categoria
WHERE c.tipo = 'Bovinos';
