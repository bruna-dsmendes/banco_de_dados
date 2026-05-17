USE db_rh

CREATE TABLE tb_colaboradores (
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(255) NOT NULL,
	cargo VARCHAR(255),
    data_admissao DATE,
    salario DECIMAL(10,2)
    );
    
	INSERT INTO tb_colaboradores (nome, cargo, data_admissao, salario)
    VALUES ("Ana Silva", "Desenvolvedora", "2023-01-15", 3500.00);
    INSERT INTO tb_colaboradores (nome, cargo, data_admissao, salario)
    VALUES ("Joao Souza", "Estagiário", "2023-05-10", 1500.00);
    INSERT INTO tb_colaboradores (nome, cargo, data_admissao, salario)
    VALUES ("Maria Oliveira", "Analista", "2022-11-20", 4200.00);
    INSERT INTO tb_colaboradores (nome, cargo, data_admissao, salario)
    VALUES ("Pedro Santos", "Assistente", "2023-03-12", 1800.00);
    INSERT INTO tb_colaboradores (nome, cargo, data_admissao, salario)
    VALUES ("Carla Dias", "Gerente", "2021-08-05", 7500.00);
    
    SELECT * FROM tb_colaboradores WHERE salario > 2000;
    
    SELECT * FROM tb_colaboradores WHERE salario < 2000;
    
    UPDATE tb_colaboradores SET salario = 2000.00 WHERE id = 4;