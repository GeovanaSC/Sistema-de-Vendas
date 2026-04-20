-- CRIAÇÃO DO BD
USE SistemaVendas;
GO

-- CRIAÇÃO DAS TABELAS
CREATE TABLE Cliente (
    IdCliente INT PRIMARY KEY IDENTITY(1,1),
    Nome VARCHAR(50) NOT NULL,
    Email VARCHAR(50) UNIQUE,
    Cidade VARCHAR(50)
);

CREATE TABLE Produto (
    IdProduto INT PRIMARY KEY IDENTITY(1,1),
    NomeProduto VARCHAR(20) NOT NULL,
    Preco DECIMAL(10,2) NOT NULL,
    Estoque INT DEFAULT 0
);

CREATE TABLE Pedido (
    IdPedido INT PRIMARY KEY IDENTITY(1,1),
    IdCliente INT NOT NULL,
    DataPedido DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_Pedido_Cliente FOREIGN KEY (IdCliente) REFERENCES Cliente(IdCliente)
);

CREATE TABLE ItemPedido (
    IdItem INT PRIMARY KEY IDENTITY(1,1),
    IdPedido INT NOT NULL,
    IdProduto INT NOT NULL,
    Quantidade INT NOT NULL,
    ValorUnitario DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_Item_Pedido FOREIGN KEY (IdPedido) REFERENCES Pedido(IdPedido),
    CONSTRAINT FK_Item_Produto FOREIGN KEY (IdProduto) REFERENCES Produto(IdProduto)
);

-- IMPLEMENTO CLIENTES (NOME, EMAIL, CIDADE)
INSERT INTO Cliente (Nome, Email, Cidade) VALUES 
('Ana', 'ana@email.com', 'São Paulo'),
('João', 'joao@email.com', 'Rio de Janeiro'),
('Carla', 'carla@email.com', 'Curitiba'),
('Marcos', 'marcos@email.com', 'Belo Horizonte'),
('Julia', 'julia@email.com', 'São Paulo'),
('Ricardo', 'ricardo@email.com', 'Porto Alegre'),
('Fernanda', 'fer@email.com', 'Salvador'),
('Beto', 'beto@email.com', 'Fortaleza'),
('Lucas', 'lucas@email.com', 'Recife'),
('Sofia', 'sofia@email.com', 'Brasília');

-- IMPLEMENTO PRODUTOS (NOME PRODUTO, PREÇO, ESTOQUE)
INSERT INTO Produto (NomeProduto, Preco, Estoque) VALUES 
('Mouse', 50.00, 100),
('Teclado', 150.00, 50),
('Monitor', 900.00, 20),
('Notebook', 3500.00, 10),
('Impressora', 600.00, 15),
('Fone', 80.00, 200),
('Webcam', 250.00, 30),
('SSD 1TB', 450.00, 40),
('RAM 16GB', 300.00, 60),
('Gabinete', 400.00, 25);

INSERT INTO Pedido (IdCliente, DataPedido) VALUES (1, '2025-01-10'), (2, '2025-01-11'), (3, '2025-01-12');
INSERT INTO ItemPedido (IdPedido, IdProduto, Quantidade, ValorUnitario) VALUES 
(1, 4, 1, 3500.00), (1, 1, 1, 50.00), (2, 3, 1, 900.00), (3, 2, 2, 150.00);

-- LISTA OS CLIENTES
SELECT * FROM Cliente;

-- PRODUTOS > 100
SELECT * FROM Produto WHERE Preco > 100;

-- PEDIDOS
SELECT p.IdPedido, c.Nome FROM Pedido p JOIN Cliente c ON p.IdCliente = c.IdCliente;

-- CTE DO TOTAL DE CADA PEDIDO
WITH TotalPedido AS (
    SELECT IdPedido, SUM(Quantidade * ValorUnitario) AS Total
    FROM ItemPedido GROUP BY IdPedido
)
SELECT * FROM TotalPedido;

-- CTE CLASSIFICAÇÃO
WITH GastoCliente AS (
    SELECT c.Nome, SUM(i.Quantidade * i.ValorUnitario) as TotalGasto
    FROM Cliente c
    JOIN Pedido p ON c.IdCliente = p.IdCliente
    JOIN ItemPedido i ON p.IdPedido = i.IdPedido
    GROUP BY c.Nome
)
SELECT Nome, TotalGasto,
    CASE 
        WHEN TotalGasto > 3000 THEN 'ALTO'
        WHEN TotalGasto BETWEEN 1000 AND 3000 THEN 'MEDIO'
        ELSE 'BAIXO'
    END AS Classificacao
FROM GastoCliente;