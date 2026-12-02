-- criar a base de dados
CREATE DATABASE LojaCESAE;

--usar a base de dados LojaCESAE
USE LojaCESAE;

-- SELECT DB_NAME(); VER EM QUE BASE DE DADOS ESTA, SE NA MASTER OU LojaCESAE
-- Criação da tabela cliente
CREATE TABLE Client (
  Client_id   INT           IDENTITY NOT NULL PRIMARY KEY,
  Name        VARCHAR (100),
  Email       VARCHAR (100),
  PhoneNumber VARCHAR (15) ,
  Address     VARCHAR (100),
  City        VARCHAR (50) 
);

-- Criação da tabela categoria
CREATE TABLE Category (
  Id_Category INT           IDENTITY NOT NULL PRIMARY KEY,
  Name        VARCHAR (100),
  Description VARCHAR (250)
);

-- Criação da tabela produto
CREATE TABLE Product (
  Id_Product  INT             IDENTITY NOT NULL PRIMARY KEY,
  Name        VARCHAR (100)  ,
  Description VARCHAR (250)  ,
  Price       DECIMAL (10, 2),
  Id_Category INT            ,
  FOREIGN KEY (Id_Category) REFERENCES Category (Id_Category)
);

-- Criação da tabela encomenda
CREATE TABLE Order1 (
  Id_order  INT  IDENTITY NOT NULL PRIMARY KEY,
  OrderDate DATE,
  Client_id INT ,
  FOREIGN KEY (Client_id) REFERENCES Client (Client_id)
);

-- Criação da tabela Order Produto
CREATE TABLE OrderProduct (
  id_product_order INT IDENTITY NOT NULL PRIMARY KEY,
  id_product       INT,
  id_order         INT,
  quantity         INT,
  FOREIGN KEY (id_order) REFERENCES Order1 (id_order),
  FOREIGN KEY (id_product) REFERENCES Product (id_product)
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
  Id_Category
)
VALUES               ('Keyboard', 'Sony Keyboard', 59.99, 1),
                     ('Mouse', 'Wireless Mouse', 19.99, 1),
                     ('SQL', 'SQL Book', 14.50, 2),
                     ('TV', 'LG TV', 250.00, 3);

INSERT  INTO Order1 (
  OrderDate,
  Client_id
)
VALUES              ('2026-01-10', 1),
                    ('2025-05-08', 3),
                    ('2026-10-15', 3);

INSERT  INTO OrderProduct (
  id_order,
  id_product,
  quantity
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
WHERE  Client_id = 3;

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
FROM     ORDER1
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
WHERE  Id_Category IN (1, 2, 3); -- IN DENTRO DO QUE ESTÁ DENTRO DE ()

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
SELECT   id_product,
         SUM(quantity) AS TotalQuantity
FROM     OrderProduct
GROUP BY id_product; -- SUM SOMATORIO

-- 7.21 Qual é o número de encomendas que fez cada cliente?
SELECT   Client_id,
         COUNT(*) AS TotalOrders
FROM     Order1
GROUP BY Client_id;

-- 7.22 Lista o total de produtos, por categoria?
SELECT   Id_Category,
         COUNT(*) AS TotalProducts
FROM     Product
GROUP BY Id_Category;

-- 7.23 Qual é a quantidade total vendida, por produto?
SELECT   id_product,
         SUM(quantity) AS TotalQuantity
FROM     OrderProduct
GROUP BY id_product;

-- 7.24 Lista as categorias cujo total de produtos seja superior a 5.
SELECT   Id_Category,
         COUNT(*) AS TotalProducts
FROM     Product
GROUP BY Id_Category
HAVING   COUNT(*) > 5;

-- 7.25 Lista os clientes que fizeram mais de uma encomenda.
SELECT   Client_id,
         COUNT(*) AS TotalOrders
FROM     Order1
GROUP BY Client_id
HAVING   COUNT(*) > 1;

-- 7.26 Lista os produtos cuja quantidade total vendida seja superior a 10.
SELECT   id_product,
         SUM(quantity) AS TotalQuantity
FROM     OrderProduct
GROUP BY id_product
HAVING   SUM(quantity) > 10;

-- 7.27 Lista todas as encomendas com o nome do cliente associado.
SELECT *
FROM   Order1
       INNER JOIN
       Client
       ON Client.Client_id = Order1.Client_id;

-- 7.28 Lista todos os produtos com o nome da categoria associada.
SELECT Product.Id_Product,
       Product.Name,
       Product.Price,
       Category.Name AS CategoryName
FROM   Product
       INNER JOIN
       Category
       ON Product.Id_Category = Category.Id_Category;

-- 7.29 Lista todos os produtos incluídos na encomenda com id_order = 1.
SELECT Product.Id_Product,
       Product.Name,
       OrderProduct.quantity
FROM   OrderProduct
       INNER JOIN
       Product
       ON OrderProduct.id_product = Product.Id_Product
WHERE  OrderProduct.id_order = 1;

-- 7.30 Lista todas as encomendas com os produtos e respetivas quantidades.
SELECT Order1.Id_Order,
       Order1.OrderDate,
       Product.Name AS ProductName,
       OrderProduct.quantity
FROM   Order1
       INNER JOIN
       OrderProduct
       ON Order1.Id_Order = OrderProduct.id_order
       INNER JOIN
       Product
       ON OrderProduct.id_product = Product.Id_Product;

-- 7.31 Lista o nome do cliente, a data da encomenda e o nome dos produtos comprados.
SELECT Client.Name,
       Order1.OrderDate,
       Product.Name AS ProductName
FROM   Order1
       INNER JOIN
       OrderProduct
       ON Order1.Id_Order = OrderProduct.id_order
       INNER JOIN
       Product
       ON OrderProduct.id_product = Product.Id_Product
       INNER JOIN
       Client
       ON Order1.Client_id = Client.Client_id;

-- 7.32 Conta quantos produtos existem na categoria “Technology”.
SELECT COUNT(*)
FROM   Product
WHERE  Id_Category = (SELECT Id_Category FROM Category WHERE Name = 'Technology');

-- 7.33 Seleciona todos os clientes que têm pelo menos uma encomenda.
SELECT *
FROM Client
WHERE Client_id IN (SELECT Client_id FROM Order1);


-- 7.34 Seleciona todos os produtos que já foram vendidos pelo menos uma vez.
SELECT *
FROM Product
WHERE Id_Product IN (SELECT id_product FROM OrderProduct);

-- 7.35 Seleciona todas as categorias que têm produtos associados.
SELECT *
FROM Category
WHERE Id_Category IN (SELECT Id_Category FROM Product);

-- 7.36 Seleciona os 2 produtos mais caros.
SELECT TOP 2 * --TOP 2 DA OS MAIS CAROS
FROM Product
ORDER BY Price DESC;

-- 7.37 Seleciona os 2 clientes mais recentes (com base no id_client).
SELECT TOP 2 *
FROM Client
ORDER BY Client_id DESC;

-- 7.38 Seleciona as 2 encomendas mais recentes.
SELECT TOP 2 *
FROM Order1
ORDER BY OrderDate DESC;

-- 7.39 Visualizar as datas das encomendas feitas pelo cliente Carlos Sousa.
SELECT OrderDate
FROM Order1 
WHERE Client_id = (SELECT Client_id FROM Client WHERE Name = 'Carlos Sousa');

-- 7.40 Qual é o número total de encomendas?
SELECT COUNT(*) AS TotalOrders
FROM Order1

-- 7.41 Qual é a quantidade de clientes, distintos, que fizeram encomendas?
SELECT COUNT(DISTINCT Client_id) AS TotalDistinctClients
FROM Order1

-- 7.42 Qual a quantidade total vendida, por produto?
SELECT id_product, SUM(quantity) AS TotalQuantity
FROM OrderProduct 
GROUP BY id_product;

-- 7.43 Qual é o total de vendas, por categoria?
SELECT Category.Id_Category, SUM(OrderProduct.quantity) AS TotalSales
FROM OrderProduct
       INNER JOIN Product ON OrderProduct.id_product = Product.Id_Product
       INNER JOIN Category ON Product.Id_Category = Category.Id_Category
GROUP BY Category.Id_Category;

-- 7.44 Qual é o produto mais vendido?
SELECT TOP 1 id_product,
       SUM(quantity) AS TotalQuantity
FROM OrderProduct
GROUP BY id_product
ORDER BY SUM(quantity) DESC;

-- 7.45 Identificar encomendas acima dos 50€.
SELECT OrderProduct.id_order,
       SUM(OrderProduct.quantity * Product.Price) AS TotalAmount
FROM OrderProduct
       INNER JOIN
       Product
       ON OrderProduct.id_product = Product.Id_Product
GROUP BY OrderProduct.id_order
HAVING SUM(OrderProduct.quantity * Product.Price) > 50;

-- 7.46 Qual é a média de produtos, por encomenda?
SELECT AVG(TotalQuantity) AS AverageProductsPerOrder
FROM (SELECT id_order, COUNT(id_product) AS TotalQuantity
      FROM OrderProduct
      GROUP BY id_order) AS OrderCounts;

-- 7.47 Qual é o total faturado, por encomenda?
SELECT id_order, SUM(quantity * Product.Price) AS TotalAmount
FROM OrderProduct
       INNER JOIN Product ON OrderProduct.id_product = Product.Id_Product
GROUP BY id_order;

-- 7.48 Aumentar 1€ aos produtos da categoria “Technology”.
UPDATE Product -- UPDATE ATUALIZA A TABELA
SET Price = Price + 1 -- SET DIZ COMO ALTERAR
WHERE Id_Category = (SELECT Id_Category FROM Category WHERE Name = 'Technology');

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
