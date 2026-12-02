-- criar a base de dados
CREATE DATABASE LojaCESAE;

--usar a base de dados LojaCESAE
USE LojaCESAE;

-- Criação da tabela cliente
CREATE TABLE Client (
  Client_id INT IDENTITY NOT NULL PRIMARY KEY,
  Name VARCHAR(100),
  Email VARCHAR(100),
  PhoneNumber INT(9),
  Adress VARCHAR(100),
  City VARCHAR(50)
);

-- Criação da tabela categoria
CREATE TABLE Category (
  Id_Category INT IDENTITY NOT NULL PRIMARY KEY,
  Name VARCHAR(100),
  Description VARCHAR(250)
);

-- Criação da tabela produto
CREATE TABLE Product (
  Id_Product INT IDENTITY NOT NULL PRIMARY KEY,
  Name VARCHAR(100),
  Description VARCHAR(250),
  Price DECIMAL(10, 2),
  Id_Category INT,
  FOREIGN KEY (Id_Category) REFERENCES Category (Id_Category)
);

-- Criação da tabela Ordem
CREATE TABLE Order1 (
  Id_order INT IDENTITY NOT NULL PRIMARY KEY,
  DATE DATE,
  Client_id INT,
  FOREIGN KEY (Client_id) REFERENCES Client (Client_id)
);

-- Criação da tabela Order Produto
CREATE TABLE OrderProduct (
  id_product_order INT IDENTITY NOT NULL PRIMARY KEY,
  id_product INT,
  id_order INT,
  quantitity INT,
  FOREIGN KEY (id_Order) REFERENCES Order1 (id_order),
  FOREIGN KEY (id_product) REFERENCES Product (id_product)
);

-- Inserção dos dados na Base de dados
INSERT INTO
  Client (Name, Email, PhoneNumber, Adress, City)
VALUES
  (
    'Ana Silva',
    'ana@gmail.com',
    987654321,
    'Rua das Flores 10',
    'Lisboa'
  ),
  (
    'Bruno Costa',
    'bruno@mail.com',
    9897654321,
    'Rua Principal 5',
    'Porto'
  ),
  (
    'Carlos Sousa',
    'carlos@mail.com',
    986754321,
    'Rua 5 de Outubro 20',
    'Coimbra'
  ),
  (
    'Diana Martins',
    'diana@sapo.pt',
    987645321,
    'Avenida da Liberdade 2',
    'Lisboa'
  );

INSERT INTO
  Category (Name, Description)
VALUES
  ('Technology', 'Tecnologia'),
  ('Books', 'Livros'),
  ('Televisions', 'tvs'),
  ('Radios', 'radio');

INSERT INTO
  Product (Name, Description, Price, Id_Category)
VALUES
  ('Keyboard', 'Sony Keyboard', 59.99, 1),
  ('Mouse', 'Wireless Mouse', 19.99, 1),
  ('SQL', 'SQL Book', 14.50, 2),
  ('TV', 'LG TV', 250.00, 3);

INSERT INTO
  Order1 (date, Client_id)
VALUES
  ('2026-01-10', 1),
  ('2025-05-08', 3),
  ('2026-10-15', 3);

INSERT INTO
  OrderProduct (id_order, id_product, quantitity)
VALUES
  (1, 1, 1),
  (2, 1, 2),
  (3, 2, 1),
  (2, 3, 1);

SELECT
  *
FROM
  Client;

SELECT
  *
FROM
  Category;
  
  SELECT * Product;
  
  SELECT * Order1;

  SELECT * OrderProduct;