-- Criando o BD
CREATE DATABASE livraria;
USE livraria;

--  tabela de produtos
CREATE TABLE produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL
);

-- pedidos
CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    data_pedido DATE NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);


INSERT INTO produtos (nome, preco, estoque) VALUES
('Livraria dos achados e perdidos', 49.90, 10),
('Matilda', 39.90, 15),
('Drácula', 89.90, 5);


INSERT INTO pedidos (data_pedido, id_produto, quantidade) VALUES
('2025-09-16', 1, 2),
('2025-09-16', 2, 1),
('2025-09-16', 3, 3);
