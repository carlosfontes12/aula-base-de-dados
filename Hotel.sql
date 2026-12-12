-- Criar base de dados
CREATE DATABASE Hotel;

USE Hotel;

-- Tabela cliente
CREATE TABLE Client (
	Id_Client INT NOT NULL IDENTITY PRIMARY KEY,
	Name VARCHAR(100),
	Email VARCHAR(100),
	PhoneNumber VARCHAR(9),
	Address VARCHAR(150)
);

-- Tabela Tipo de quarto
CREATE TABLE RoomType (
	Id_RoomType INT NOT NULL IDENTITY PRIMARY KEY,
	Name VARCHAR(50),
	Description VARCHAR(200),
	Capacity INT
);

-- Tabela quarto
CREATE TABLE Room (
	Id_Room INT NOT NULL IDENTITY PRIMARY KEY,
	Number INT,
	Floor INT,
	Price DECIMAL(10,2),
	Id_RoomType INT,
	FOREIGN KEY (Id_RoomType) REFERENCES RoomType (Id_RoomType)
);

-- Tabela Reservas
CREATE TABLE Reservation (
	Id_Reservation INT NOT NULL IDENTITY PRIMARY KEY,
	CheckInDate DATE,
	CheckOutDate DATE,
	Id_Client INT,
	Id_Room INT,
	FOREIGN KEY (Id_Client) REFERENCES Client (Id_Client),
	FOREIGN KEY (Id_Room) REFERENCES Room (Id_Room)
);
-- inserir dados nas tabelas
INSERT INTO RoomType (Name, Description, Capacity) VALUES
('Single', 'Quarto individual com cama de solteiro', 1),
('Double', 'Quarto duplo com cama de casal', 2),
('Suite', 'Suite com sala de estar e vista', 4);

INSERT INTO Client (Name, Email, PhoneNumber, Address) VALUES
('Ana Silva', 'ana.silva@gmail.com', '912345678', 'Rua das Flores, 12, Porto'),
('António Costa', 'antonio.costa@gmail.com', '913456789', 'Avenida da Liberdade, 45, Lisboa'),
('Beatriz Santos', 'beatriz.santos@hotmail.com', '914567890', 'Rua de Santa Catarina, 210, Porto'),
('Carlos Pereira', 'carlos.pereira@gmail.com', '915678901', 'Rua do Sol, 8, Maia'),
('Diana Rocha', 'diana.rocha@outlook.pt', '916789012', 'Praça da República, 3, Braga'),
('Eduardo Martins', 'eduardo.martins@gmail.com', '917890123', 'Rua Direita, 77, Viseu'),
('Filipa Sousa', 'filipa.sousa@sapo.pt', '918901234', 'Avenida Central, 150, Aveiro'),
('Gonçalo Ferreira', 'goncalo.ferreira@gmail.com', '919012345', 'Rua do Mar, 21, Matosinhos'),
('Helena Lopes', 'helena.lopes@hotmail.com', '921234567', 'Largo do Castelo, 5, Guimarães'),
('Inês Almeida', 'ines.almeida@gmail.com', '922345678', 'Rua Nova, 33, Coimbra');

INSERT INTO Room (Number, Floor, Price, Id_RoomType) VALUES
(101, 1, 60.00, 1),
(102, 1, 90.00, 2),
(103, 1, 180.00, 3),
(201, 2, 65.00, 1),
(202, 2, 95.00, 2),
(203, 2, 200.00, 3),
(301, 3, 70.00, 1),
(302, 3, 110.00, 2),
(303, 3, 250.00, 3);

INSERT INTO Reservation (CheckInDate, CheckOutDate, Id_Client, Id_Room) VALUES
('2026-12-01', '2026-12-03', 1, 1),
('2026-12-10', '2026-12-12', 1, 5),
('2027-01-05', '2027-01-08', 1, 9),
('2026-12-05', '2026-12-07', 2, 2),
('2027-02-14', '2027-02-16', 2, 3),
('2026-12-20', '2026-12-23', 3, 4),
('2026-12-24', '2026-12-27', 4, 6),
('2027-01-10', '2027-01-12', 4, 2),
('2027-03-01', '2027-03-05', 4, 8),
('2026-12-15', '2026-12-16', 5, 7),
('2026-12-31', '2027-01-02', 6, 3),
('2027-01-20', '2027-01-22', 7, 5),
('2027-02-01', '2027-02-04', 8, 1),
('2026-12-08', '2026-12-11', 9, 9);


-- chamar as tabelas
SELECT * FROM RoomType;
SELECT * FROM Client;
SELECT * FROM Room;
SELECT * FROM Reservation;

--7. Cria queries em SQL para resolver os pedidos seguintes: 
--7.1 Mostra uma lista de todos os clientes, por ordem alfabética;
SELECT * FROM Client ORDER BY Name ASC;

--7.2 Mostra uma lista de todos os quartos com preço acima de 100€;
SELECT * FROM Room WHERE Price > 100;

--7.3 Mostra uma lista de quartos, do mais caro para o mais barato;
SELECT * FROM Room ORDER BY Price DESC;

--7.4 Mostra uma lista dos distintos pisos;
SELECT DISTINCT Floor FROM Room;

--7.5 Mostra uma lista de clientes cujo nome começa por “A”;
SELECT * FROM CLIENT WHERE Name LIKE 'A%'

--7.6 Mostra os quartos que ficam nos pisos 1 e 2;
SELECT * FROM Room WHERE Floor IN (1, 2);


--7.7 Mostra uma lista dos quartos com preço entre 50€ e 150€;
SELECT * FROM Room WHERE Price BETWEEN 50 AND 150;

--7.8 Qual é o número total de clientes?
SELECT COUNT(*) FROM Client;

--7.9 Qual é o preço médio dos quartos?
SELECT AVG(Price) FROM Room;

--7.10 Qual é o número de quartos, por tipo?
SELECT RoomType.Name AS TipoQuarto, COUNT(*) AS NumeroQuartos
FROM Room
JOIN RoomType ON Room.Id_RoomType = RoomType.Id_RoomType
GROUP BY RoomType.Name;

--7.11 Qual é o número de reservas, por cliente?
SELECT Client.Id_Client, Client.Name, COUNT(*) AS TotalReservas
FROM Reservation
JOIN Client ON Reservation.Id_Client = Client.Id_Client
GROUP BY Client.Id_Client, Client.Name;

--7.12 Quais são os clientes com mais de 2 reservas?
SELECT Client.Id_Client, Client.Name, COUNT(*) AS TotalReservas
FROM Reservation
JOIN Client ON Reservation.Id_Client = Client.Id_Client
GROUP BY Client.Id_Client, Client.Name
HAVING COUNT(*) > 2;

--7.13 Mostra uma lista de reservas com o nome do cliente
SELECT Reservation.Id_Reservation, Client.Name AS ClienteNome,
       Reservation.CheckInDate, Reservation.CheckOutDate
FROM Reservation
JOIN Client ON Reservation.Id_Client = Client.Id_Client;


--7.14 Mostra uma lista de quartos com o nome do tipo de quarto
SELECT Room.Number, Room.Floor, Room.Price, RoomType.Name AS TipoQuarto
FROM Room
JOIN RoomType ON Room.Id_RoomType = RoomType.Id_RoomType;

--7.15 Mostra uma lista de reservas com o nome do cliente e o número do quarto
SELECT Reservation.Id_Reservation, Client.Name AS ClienteNome,
       Reservation.CheckInDate, Reservation.CheckOutDate, Room.Number AS NumeroQuarto
FROM Reservation
JOIN Client ON Reservation.Id_Client = Client.Id_Client
JOIN Room ON Reservation.Id_Room = Room.Id_Room;

--7.16 Mostra uma lista de cliente com reservas
SELECT DISTINCT Client.Id_Client, Client.Name
FROM Client
JOIN Reservation ON Client.Id_Client = Reservation.Id_Client;

--7.17 Mostra os quartos mais caros que o preço médio.
SELECT * FROM Room WHERE Price > (SELECT AVG(Price) FROM Room);

--7.18 Atualiza o preço de todos os quartos do piso 1 para mais 10€
UPDATE Room SET Price = Price + 10 WHERE Floor = 1;
SELECT * FROM Room WHERE Floor = 1;

--7.19 Apaga as reservas do cliente com o id = 4
DELETE FROM Reservation WHERE Id_Client = 4;

/*8. Cria uma View denominada vw_ReservationDetails que apresente:
• id_reservation 
• Nome do Cliente 
• Número do Quarto 
• Tipo de Quarto 
• Data de Check-In 
• Data de Check-Out 
• Preço por Noite */

CREATE VIEW vw_ReservationDetails AS
SELECT Reservation.Id_Reservation,
       Client.Name AS ClientName,
       Room.Number AS RoomNumber,
       RoomType.Name AS RoomType,
       Reservation.CheckInDate,
       Reservation.CheckOutDate,
       Room.Price AS PricePerNight
FROM Reservation
JOIN Client ON Reservation.Id_Client = Client.Id_Client
JOIN Room ON Reservation.Id_Room = Room.Id_Room
JOIN RoomType ON Room.Id_RoomType = RoomType.Id_RoomType;

--8.1. Executa três queries para testar a view:

--a) Ver todos os dados da View.
SELECT * FROM vw_ReservationDetails;

--b) Ver apenas as reservas de um cliente específico.
SELECT * FROM vw_ReservationDetails WHERE ClientName = 'Ana Silva';

--c) Ver apenas as reservas de quartos do tipo Suite.
SELECT * FROM vw_ReservationDetails WHERE RoomType = 'Suite';

--9. Cria uma Stored Procedure denominada InserirRoomType que permita adicionar um novo tipo de quarto.
GO
CREATE PROCEDURE InserirRoomType
    @Name VARCHAR(50),
    @Description VARCHAR(200),
    @Capacity INT
AS
BEGIN
    INSERT INTO RoomType (Name, Description, Capacity)
    VALUES (@Name, @Description, @Capacity);
END;
GO

EXEC InserirRoomType
    @Name = 'Family',
    @Description = 'Quarto familiar com cama de casal e duas camas de solteiro',
    @Capacity = 4;

SELECT * FROM RoomType;
--9.1. Executa a Stored Procedure para inserir um novo tipo de quarto.
-- 9.1. Executar a Stored Procedure
EXEC InserirRoomType
    @Name = 'Family',
    @Description = 'Quarto familiar com cama de casal e duas camas de solteiro',
    @Capacity = 4;

   --9.2. Verifica se o novo tipo de quarto foi criado corretamente
 SELECT * FROM RoomType;

