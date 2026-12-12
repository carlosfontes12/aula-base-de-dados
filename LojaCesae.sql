-- apagar a base de dados antiga (se existir), para a recriar com os nomes novos
USE master;
GO
DROP DATABASE IF EXISTS LojaCESAE;
GO

-- criar a base de dados
CREATE DATABASE LojaCESAE;
GO

--usar a base de dados LojaCESAE
USE LojaCESAE;

-- SELECT DB_NAME(); VER EM QUE BASE DE DADOS ESTA, SE NA MASTER OU LojaCESAE
-- Criação da tabela cliente
CREATE TABLE Client (
  ClientId   INT           IDENTITY NOT NULL PRIMARY KEY,
  Name        VARCHAR (100),
  Email       VARCHAR (100),
  PhoneNumber VARCHAR (15) ,
  Address     VARCHAR (100),
  City        VARCHAR (50) 
);

-- Criação da tabela categoria
CREATE TABLE Category (
  CategoryId INT           IDENTITY NOT NULL PRIMARY KEY,
  Name        VARCHAR (100),
  Description VARCHAR (250)
);

-- Criação da tabela produto
CREATE TABLE Product (
  ProductId  INT             IDENTITY NOT NULL PRIMARY KEY,
  Name        VARCHAR (100)  ,
  Description VARCHAR (250)  ,
  Price       DECIMAL (10, 2),
  CategoryId INT            ,
  FOREIGN KEY (CategoryId) REFERENCES Category (CategoryId)
);

-- Criação da tabela encomenda
CREATE TABLE Order1 (
  OrderId  INT  IDENTITY NOT NULL PRIMARY KEY,
  OrderDate DATE,
  ClientId INT ,
  FOREIGN KEY (ClientId) REFERENCES Client (ClientId)
);

-- Criação da tabela Order Produto
CREATE TABLE OrderProduct (
  OrderProductId INT IDENTITY NOT NULL PRIMARY KEY,
  ProductId       INT,
  OrderId         INT,
  Quantity         INT,
  FOREIGN KEY (OrderId) REFERENCES Order1 (OrderId),
  FOREIGN KEY (ProductId) REFERENCES Product (ProductId)
);

-- Inserção dos dados na Base de dados
INSERT  INTO Client (
  Name,
  Email,
  PhoneNumber,
  Address,
  City
)
VALUES              ('Ana Silva', 'ana@gmail.com', '987654321', 'Rua das Flores 10', 'Lisboa'),
                    ('Bruno Costa', 'bruno@mail.com', '987654321', 'Rua Principal 5', 'Porto'),
                    ('Carlos Sousa', 'carlos@mail.com', '986754321', 'Rua 5 de Outubro 20', 'Coimbra'),
                    ('Diana Martins', 'diana@sapo.pt', '987645321', 'Avenida da Liberdade 2', 'Lisboa');

INSERT  INTO Category (
  Name,
  Description
)
VALUES                ('Technology', 'Tecnologia'),
                      ('Books', 'Livros'),
                      ('Televisions', 'tvs'),
                      ('Radios', 'radio');

INSERT  INTO Product (
  Name,
  Description,
  Price,
  CategoryId
)
VALUES               ('Keyboard', 'Sony Keyboard', 59.99, 1),
                     ('Mouse', 'Wireless Mouse', 19.99, 1),
                     ('SQL', 'SQL Book', 14.50, 2),
                     ('TV', 'LG TV', 250.00, 3);

INSERT  INTO Order1 (
  OrderDate,
  ClientId
)
VALUES              ('2026-01-10', 1),
                    ('2025-05-08', 3),
                    ('2026-10-15', 3);

INSERT  INTO OrderProduct (
  OrderId,
  ProductId,
  Quantity
)
VALUES                    (1, 1, 1),
                          (2, 1, 2),
                          (3, 2, 1),
                          (2, 3, 1);

-- Chamar as tabelas
SELECT *
FROM   Client;

SELECT *
FROM   Category;

SELECT *
FROM   Product;

SELECT *
FROM   Order1;

SELECT *
FROM   OrderProduct;

-- 7.1 Seleciona o nome e a morada de todos os clientes.
SELECT Name,
       Address
FROM   Client;

-- 7.2 Seleciona todos os produtos cujo preço seja superior a 50€.
SELECT *
FROM   Product
WHERE  Price > 50;

-- 7.3 Seleciona todas as categorias cujo nome seja “Technology”.
SELECT *
FROM   Category
WHERE  Name = 'Technology';

-- 7.4 Seleciona todas as encomendas feitas pelo cliente com id_client = 3.
SELECT *
FROM   Order1
WHERE  ClientId = 3;

-- 7.5 Seleciona todos os produtos cuja descrição contenha a palavra “SQL”.
SELECT *
FROM   Product
WHERE  Description LIKE '%SQL%'; -- WHERE ONDE | LIKE COMO E A PALAVRA ENTRE %% PARA VER A PALAVRA QUE PODE ESTAR A MEIO,FIM OU INICIO

-- 7.6 Lista todos os clientes ordenados alfabeticamente pelo nome.
SELECT   *
FROM     Client
ORDER BY Name;

-- 7.7 Lista todos os produtos ordenados por preço do mais caro para o mais barato.
SELECT   *
FROM     Product
ORDER BY Price DESC;

-- 7.8 Lista todas as encomendas ordenadas da mais recente para a mais antiga.
SELECT   *
FROM     Order1
ORDER BY OrderDate DESC; -- ORDER BY (ORDENAR) DESC ORDEM DESCENDESTE ASC ORDEM ASCENDENTE

-- 7.9 Lista todas as moradas distintas onde existem clientes.
SELECT DISTINCT Address -- DISTINCT ANULA AS MORADAS REPETIDAS
FROM   Client;

-- 7.10 Seleciona todos os clientes cujo nome começa por “A”.
SELECT *
FROM   Client
WHERE  Name LIKE 'A%';

-- 7.11 Seleciona todos os clientes cujo nome contenha “ana”, em qualquer local do nome.
SELECT *
FROM   Client
WHERE  Name LIKE '%ana%';

-- 7.12 Seleciona todos os produtos cuja descrição contenha a palavra “Sony”.
SELECT *
FROM   Product
WHERE  Description LIKE '%Sony%';

-- 7.13 Seleciona todos os clientes cujo email termine em “@mail.com”.
SELECT *
FROM   Client
WHERE  Email LIKE '%@mail.com';

-- 7.14 Seleciona todos os produtos pertencentes às categorias com id 1, 2 ou 3.
SELECT *
FROM   Product
WHERE  CategoryId IN (1, 2, 3); -- IN DENTRO DO QUE ESTÁ DENTRO DE ()

-- 7.15 Seleciona todos os produtos com preço entre 10€ e 30€.
SELECT *
FROM   Product
WHERE  Price BETWEEN 10 AND 30; -- BETWEEN AND COMPREENDIDO ENTRE ESSES VALORES

-- 7.16 Seleciona todas as encomendas feitas entre ‘2026-01-01’ e ‘2026-01-31’.
SELECT *
FROM   Order1
WHERE  OrderDate BETWEEN '2026-01-01' AND '2026-01-31';

-- 7.17 Conta quantos clientes existem na tabela Client.
SELECT COUNT(*)
FROM   Client; -- COUNT CONTAR

-- 7.18 Calcula o preço médio de todos os produtos.
SELECT AVG(Price)
FROM   Product; --AVG MEDIA

-- 7.19 Qual é o preço do produto mais barato e qual o preço do mais caro?
SELECT MIN(Price) AS MinPrice,
       MAX(Price) AS MaxPrice
FROM   Product; -- MIN PREÇO MINIMO | MAX PREÇO MAXIMO

-- 7.20 Calcula o total de quantidade vendida, por produto (usando OrderProduct).
SELECT   ProductId,
         SUM(Quantity) AS TotalQuantity
FROM     OrderProduct
GROUP BY ProductId; -- SUM SOMATORIO

-- 7.21 Qual é o número de encomendas que fez cada cliente?
SELECT   ClientId,
         COUNT(*) AS TotalOrders
FROM     Order1
GROUP BY ClientId;

-- 7.22 Lista o total de produtos, por categoria?
SELECT   CategoryId,
         COUNT(*) AS TotalProducts
FROM     Product
GROUP BY CategoryId;

-- 7.23 Qual é a quantidade total vendida, por produto?
SELECT   ProductId,
         SUM(Quantity) AS TotalQuantity
FROM     OrderProduct
GROUP BY ProductId;

-- 7.24 Lista as categorias cujo total de produtos seja superior a 5.
SELECT   CategoryId,
         COUNT(*) AS TotalProducts
FROM     Product
GROUP BY CategoryId
HAVING   COUNT(*) > 5;

-- 7.25 Lista os clientes que fizeram mais de uma encomenda.
SELECT   ClientId,
         COUNT(*) AS TotalOrders
FROM     Order1
GROUP BY ClientId
HAVING   COUNT(*) > 1;

-- 7.26 Lista os produtos cuja quantidade total vendida seja superior a 10.
SELECT   ProductId,
         SUM(Quantity) AS TotalQuantity
FROM     OrderProduct
GROUP BY ProductId
HAVING   SUM(Quantity) > 10;

-- 7.27 Lista todas as encomendas com o nome do cliente associado.
SELECT *
FROM   Order1
       INNER JOIN
       Client
       ON Client.ClientId = Order1.ClientId;

-- 7.28 Lista todos os produtos com o nome da categoria associada.
SELECT Product.ProductId,
       Product.Name,
       Product.Price,
       Category.Name AS CategoryName
FROM   Product
       INNER JOIN
       Category
       ON Product.CategoryId = Category.CategoryId;

-- 7.29 Lista todos os produtos incluídos na encomenda com id_order = 1.
SELECT Product.ProductId,
       Product.Name,
       OrderProduct.Quantity
FROM   OrderProduct
       INNER JOIN
       Product
       ON OrderProduct.ProductId = Product.ProductId
WHERE  OrderProduct.OrderId = 1;

-- 7.30 Lista todas as encomendas com os produtos e respetivas quantidades.
SELECT Order1.OrderId,
       Order1.OrderDate,
       Product.Name AS ProductName,
       OrderProduct.Quantity
FROM   Order1
       INNER JOIN
       OrderProduct
       ON Order1.OrderId = OrderProduct.OrderId
       INNER JOIN
       Product
       ON OrderProduct.ProductId = Product.ProductId;

-- 7.31 Lista o nome do cliente, a data da encomenda e o nome dos produtos comprados.
SELECT Client.Name,
       Order1.OrderDate,
       Product.Name AS ProductName
FROM   Order1
       INNER JOIN
       OrderProduct
       ON Order1.OrderId = OrderProduct.OrderId
       INNER JOIN
       Product
       ON OrderProduct.ProductId = Product.ProductId
       INNER JOIN
       Client
       ON Order1.ClientId = Client.ClientId;

-- 7.32 Conta quantos produtos existem na categoria “Technology”.
SELECT COUNT(*)
FROM   Product
WHERE  CategoryId = (SELECT CategoryId FROM Category WHERE Name = 'Technology');

-- 7.33 Seleciona todos os clientes que têm pelo menos uma encomenda.
SELECT *
FROM Client
WHERE ClientId IN (SELECT ClientId FROM Order1);


-- 7.34 Seleciona todos os produtos que já foram vendidos pelo menos uma vez.
SELECT *
FROM Product
WHERE ProductId IN (SELECT ProductId FROM OrderProduct);

-- 7.35 Seleciona todas as categorias que têm produtos associados.
SELECT *
FROM Category
WHERE CategoryId IN (SELECT CategoryId FROM Product);

-- 7.36 Seleciona os 2 produtos mais caros.
SELECT TOP 2 * --TOP 2 DA OS MAIS CAROS
FROM Product
ORDER BY Price DESC;

-- 7.37 Seleciona os 2 clientes mais recentes (com base no id_client).
SELECT TOP 2 *
FROM Client
ORDER BY ClientId DESC;

-- 7.38 Seleciona as 2 encomendas mais recentes.
SELECT TOP 2 *
FROM Order1
ORDER BY OrderDate DESC;

-- 7.39 Visualizar as datas das encomendas feitas pelo cliente Carlos Sousa.
SELECT OrderDate
FROM Order1 
WHERE ClientId = (SELECT ClientId FROM Client WHERE Name = 'Carlos Sousa');

-- 7.40 Qual é o número total de encomendas?
SELECT COUNT(*) AS TotalOrders
FROM Order1

-- 7.41 Qual é a quantidade de clientes, distintos, que fizeram encomendas?
SELECT COUNT(DISTINCT ClientId) AS TotalDistinctClients
FROM Order1

-- 7.42 Qual a quantidade total vendida, por produto?
SELECT ProductId, SUM(Quantity) AS TotalQuantity
FROM OrderProduct 
GROUP BY ProductId;

-- 7.43 Qual é o total de vendas, por categoria?
SELECT Category.CategoryId, SUM(OrderProduct.Quantity) AS TotalSales
FROM OrderProduct
       INNER JOIN Product ON OrderProduct.ProductId = Product.ProductId
       INNER JOIN Category ON Product.CategoryId = Category.CategoryId
GROUP BY Category.CategoryId;

-- 7.44 Qual é o produto mais vendido?
SELECT TOP 1 ProductId,
       SUM(Quantity) AS TotalQuantity
FROM OrderProduct
GROUP BY ProductId
ORDER BY SUM(Quantity) DESC;

-- 7.45 Identificar encomendas acima dos 50€.
SELECT OrderProduct.OrderId,
       SUM(OrderProduct.Quantity * Product.Price) AS TotalAmount
FROM OrderProduct
       INNER JOIN
       Product
       ON OrderProduct.ProductId = Product.ProductId
GROUP BY OrderProduct.OrderId
HAVING SUM(OrderProduct.Quantity * Product.Price) > 50;

-- 7.46 Qual é a média de produtos, por encomenda?
SELECT AVG(TotalQuantity) AS AverageProductsPerOrder
FROM (SELECT OrderId, COUNT(ProductId) AS TotalQuantity
      FROM OrderProduct
      GROUP BY OrderId) AS OrderCounts;

-- 7.47 Qual é o total faturado, por encomenda?
SELECT OrderId, SUM(Quantity * Product.Price) AS TotalAmount
FROM OrderProduct
       INNER JOIN Product ON OrderProduct.ProductId = Product.ProductId
GROUP BY OrderId;

-- 7.48 Aumentar 1€ aos produtos da categoria “Technology”.
UPDATE Product -- UPDATE ATUALIZA A TABELA
SET Price = Price + 1 -- SET DIZ COMO ALTERAR
WHERE CategoryId = (SELECT CategoryId FROM Category WHERE Name = 'Technology');

-- 7.49 Atualizar o e-mail da cliente Ana Silva.
UPDATE Client
SET Email = 'novoemail@exemplo.com' 
WHERE Name = 'Ana Silva';

-- 7.50 Remover a cliente Diana Martins da tabela Client.
DELETE Client --DELETE APAGAR
WHERE Name = 'Diana Martins';


-- 7.51 Voltar a inserir a cliente Diana Martins na tabela Client.
INSERT INTO Client (Name, Email, PhoneNumber, Address, City)
VALUES ('Diana Martins', 'diana@sapo.pt', '987645321', 'Avenida da Liberdade 2', 'Lisboa');

--SQL AVANÇADO

-- 8.1) Cria uma view denominada vw_OrderDetails que apresente:
/*Order_Id
 Date
 Client Name
 Product Name
 Quantity
 Price
 Total por linha (Price × Quantity)
A view deve juntar as tabelas:
 Order1
 Client
 OrderProduct
 Product*/

USE LojaCESAE;
GO

CREATE VIEW vw_OrderDetails AS
SELECT
  o.OrderId,
  o.OrderDate AS [Date],
  c.Name AS ClientName,
  p.Name AS ProductName,
  op.Quantity,
  p.Price,
  (p.Price * op.Quantity) AS LineTotal
FROM
  Order1 o
  JOIN Client c ON c.ClientId = o.ClientId
  JOIN OrderProduct op ON o.OrderId = op.OrderId
  JOIN Product p ON p.ProductId = op.ProductId;
GO

--8.2) Executa três queries para testar a view.

-- Query 1: Ver todos os detalhes das encomendas
SELECT *
FROM vw_OrderDetails;

-- Query 2: Ver apenas as encomendas de um cliente específico
SELECT *
FROM vw_OrderDetails
WHERE ClientName = 'Carlos Sousa';

-- Query 3: Ver o total gasto (soma de LineTotal) por cliente
SELECT
  ClientName,
  SUM(LineTotal) AS TotalSpent
FROM vw_OrderDetails
GROUP BY ClientName;

-- query 4 apagar a view

DROP VIEW vw_OrderDetails;

--8.3) Cria o índice idx_ProductName na tabela Product, na coluna Name, para acelerar pesquisas pelo nome do produto.
CREATE INDEX idx_ProductName
ON Product (Name);

--8.4) Executa uma pesquisa por nome de produto.
SELECT *
FROM Product
WHERE Name = 'Mouse'; -- com '%ou%' o índice não é usado (Scan em vez de Seek)

--8.5) Ativa o plano de execução e verifica se o índice foi utilizado.

-- clica em query

-- seleciona include actual execution plan

-- executa novamente a query acima

-- apagar o index
DROP INDEX idx_ProductName ON Product;

--8.6) Adicionar o atributo TotalPrice à tabela Order1.
ALTER TABLE Order1
ADD TotalPrice DECIMAL(10, 2) NULL;

SELECT * FROM Order1;
GO

--8.7) Criar o trigger que atualiza o TotalPrice.
CREATE TRIGGER trg_UpdateTotalPrice
ON OrderProduct
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    -- Recalcular o total
    UPDATE o
    SET o.TotalPrice = ISNULL(t.TotalPrice, 0)
    FROM Order1 o
    LEFT JOIN
    (
        SELECT
            op.OrderId,
            SUM(op.Quantity * p.Price) AS TotalPrice
        FROM OrderProduct op
        INNER JOIN Product p
            ON op.ProductId = p.ProductId
        GROUP BY op.OrderId
    ) t
        ON o.OrderId = t.OrderId;
END;
GO

--8.8) Verificar se o trigger funciona, verificando se o TotalPrice atualiza com a introdução de novos dados.
SELECT *
FROM sys.triggers
WHERE name = 'trg_UpdateTotalPrice';

-- inserir novos dados

INSERT INTO Client (Name, Email, Address, City, PhoneNumber)
VALUES ('Manuel Silva', 'manuel@gmail.com', 'Rua dos Cravos 100', 'Porto', '912345778');

INSERT INTO Category (Name, Description)
VALUES ('Storage', 'Armazenamento');

INSERT INTO Product (Name, Price, Description, CategoryId)
VALUES ('Pendrive', 40.00, 'Kodak Pendrive', 5),
       ('External Disk', 100.00, 'Intenso External Disk', 5);

-- confirma os IDs com SELECT antes de inserir: o IDENTITY não reutiliza números apagados
INSERT INTO Order1 (OrderDate, ClientId)
VALUES ('2024-03-20', 6); -- Manuel Silva

INSERT INTO OrderProduct (OrderId, ProductId, Quantity)
VALUES (4, 5, 1),  -- encomenda 4: 1 Pendrive
       (4, 6, 2);  -- encomenda 4: 2 External Disk


--verificar o totalprice (encomenda 4 deve ter 1×40 + 2×100 = 240.00)

SELECT *
FROM Order1;

SELECT *
FROM OrderProduct;

-- apagar trigger

DROP TRIGGER trg_UpdateTotalPrice;
GO


--8.9) Criar uma stored procedure para inserir um novo cliente na tabela Client, executá-la, verificar se o novo cliente foi criado corretamente, apagar a stored procedure e verificar se foi eliminada.

--criar a store procedure

CREATE PROCEDURE sp_InsertClient
    @Name VARCHAR(100),
    @City VARCHAR(50)
AS
BEGIN
    INSERT INTO Client (Name, City)
    VALUES (@Name, @City);
END;
GO

--executar a store procedure

SELECT * FROM Client;

EXEC sp_InsertClient @Name = 'Joao Pereira', @City = 'Porto';

SELECT *
FROM Client;

-- apagar a procedure

DROP PROCEDURE sp_InsertClient;

-- verificar se foi eliminada (não deve devolver nenhuma linha)
SELECT *
FROM sys.procedures
WHERE name = 'sp_InsertClient';
