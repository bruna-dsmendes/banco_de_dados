CREATE DATABASE db_ecommerce;
USE db_ecommerce;

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL,
    estoque INT NOT NULL,
    marca VARCHAR(50)
);

INSERT INTO tb_produtos (nome, categoria, preco, estoque, marca) VALUES
('Mini Carro Elétrico Conversível 12V', 'Mini Veículos', 1899.90, 5, 'Bandeirante'),
('Lego Star Wars - Millennium Falcon', 'Blocos de Montar', 1499.00, 8, 'LEGO'),
('Boneca Baby Alive Dia de Sol', 'Bonecas', 249.90, 25, 'Hasbro'),
('Jogo de Tabuleiro Banco Imobiliário', 'Jogos', 119.99, 40, 'Estrela'),
('Playground de Plástico com Escorregador', 'Playground', 2350.00, 3, 'Freso'),
('Pista Hot Wheels Ataque do Tubarão', 'Carrinhos', 299.90, 15, 'Mattel'),
('Cozinha Infantil de Madeira Completa', 'Faz de Conta', 649.00, 7, 'Junges'),
('Urso de Pelúcia Gigante 1 metro', 'Pelúcias', 189.90, 12, 'Cortex');

SELECT * FROM tb_produtos WHERE preco > 500.00;

SELECT * FROM tb_produtos WHERE preco < 500.00;

UPDATE tb_produtos 
SET preco = 269.90, estoque = 20 
WHERE id = 6;

SELECT * FROM tb_produtos WHERE id = 6;