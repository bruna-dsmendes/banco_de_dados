CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;

CREATE TABLE tb_categorias (
id_categoria INT auto_increment PRIMARY KEY,
tipo VARCHAR(50) NOT NULL,
tamanho VARCHAR(30) NOT NULL
);

CREATE TABLE tb_pizzas (
    id_pizza INT AUTO_INCREMENT PRIMARY KEY,
    sabor VARCHAR(100) NOT NULL,
    preco DECIMAL(5,2) NOT NULL,
    ingredientes VARCHAR(255) NOT NULL,
    borda_recheada BOOLEAN NOT NULL,
    id_categoria INT,
    CONSTRAINT fk_pizzas_categorias FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id_categoria)
);

SELECT * FROM tb_categorias;

SELECT * FROM tb_pizzas;

INSERT INTO tb_categorias (tipo, tamanho) VALUES 
('Tradicional Salgada', 'Grande'),
('Especial Salgada', 'Broto'),
('Doce', 'Broto'),
('Doce', 'Grande'),
('Vegana', 'Grande');

INSERT INTO tb_pizzas (sabor, preco, ingredientes, borda_recheada, id_categoria) VALUES 
('Mussarela', 57.00, 'Molho de tomate, mussarela, rodelas de tomate e orégano', FALSE, 1),
('Calabresa', 50.00, 'Molho de tomate, calabresa fatiada, cebola e orégano', FALSE, 1),
('Franbacon', 42.00, 'Molho de tomate, frango desfiado, bacon e mussarela', TRUE, 2),
('Frango com Catupiry', 59.00, 'Molho de tomate, frango desfiado e catupiry legítimo', TRUE, 2),
('Quatro Queijos', 58.00, 'Mussarela, catupiry, provolone e gorgonzola', TRUE, 1),
('Chocolate com Morango', 39.00, 'Chocolate ao leite e morangos frescos', FALSE, 3),
('Romeu e Julieta', 52.00, 'Mussarela e goiabada cascão', FALSE, 4),
('Parma Especial', 85.00, 'Molho de tomate, mussarela, presunto de parma e rúcula', TRUE, 4);

UPDATE tb_pizzas 
SET sabor = 'Brocolis Especial', preco = 76.00 
WHERE id_pizza = 8;

UPDATE tb_pizzas 
SET id_categoria = 3
WHERE id_pizza = 7;

SELECT * FROM tb_pizzas WHERE preco > 45.00;

SELECT * FROM tb_pizzas WHERE preco BETWEEN 50.00 AND 100.00;

SELECT * FROM tb_pizzas WHERE sabor LIKE '%M%';

SELECT p.id_pizza, p.sabor, p.preco, p.ingredientes, c.tipo, c.tamanho
FROM tb_pizzas p INNER JOIN tb_categorias c ON p.id_categoria = c.id_categoria;

SELECT p.id_pizza, p.sabor, p.preco, c.tipo
FROM tb_pizzas p INNER JOIN tb_categorias c ON p.id_categoria = c.id_categoria
WHERE c.tipo = 'Doce';