CREATE TABLE Clientes (
ClienteID INT PRIMARY KEY,
Nome NVARCHAR(100) NOT NULL
);

CREATE TABLE Pedidos(
PedidosID INT PRIMARY KEY,
ClienteID INT,
FOREIGN KEY (ClienteID) REFERENCES Clientes (ClienteID)
);

CREATE TABLE Enderecos (
Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
IdCliente INT NULL,
Rua varchar (255) NULL,
Bairro varchar (255) NULL,
Cidade varchar (255) NULL,
Estado varchar (255) NULL,

CONSTRAINT FK_Enderecos_Clientes FOREIGN KEY(IdCliente)
REFERENCES Clientes(ClienteID)
);

SELECT *
FROM Clientes
INNER JOIN Enderecos ON  ClienteID = Enderecos.IdCliente
WHERE Clientes.ClienteID = 4

SELECT * FROM Clientes WHERE ClienteID = 4
SELECT * FROM  Enderecos

SELECT * FROM Clientes
SELECT * FROM Pedidos
SELECT * FROM Enderecos


INSERT INTO Clientes (ClienteID, Nome) VALUES (1, 'Maria Oliveira');
INSERT INTO Clientes (ClienteID, Nome) VALUES (2, 'João Santos');
INSERT INTO Clientes (ClienteID, Nome) VALUES (3, 'Ana Costa');
INSERT INTO Clientes (ClienteID, Nome) VALUES (4, 'Carlos Mendes');
INSERT INTO Clientes (ClienteID, Nome) VALUES (5, 'Fernanda Lima');

INSERT INTO Pedidos (PedidosID, ClienteID) VALUES (101, 1);
INSERT INTO Pedidos (PedidosID, ClienteID) VALUES (102, 2);
INSERT INTO Pedidos (PedidosID, ClienteID) VALUES (103, 3);
INSERT INTO Pedidos (PedidosID, ClienteID) VALUES (104, 1);
INSERT INTO Pedidos (PedidosID, ClienteID) VALUES (105, 4);

INSERT INTO Enderecos (IdCliente, Rua, Bairro, Cidade, Estado) VALUES (1, 'Rua das Flores, 123', 'Centro', 'São Paulo', 'SP');
INSERT INTO Enderecos (IdCliente, Rua, Bairro, Cidade, Estado) VALUES (2, 'Avenida Brasil, 456', 'Jardins', 'Rio de Janeiro', 'RJ');
INSERT INTO Enderecos (IdCliente, Rua, Bairro, Cidade, Estado) VALUES (3, 'Rua da Praia, 789', 'Boa Viagem', 'Recife', 'PE');
INSERT INTO Enderecos (IdCliente, Rua, Bairro, Cidade, Estado) VALUES (1, 'Rua Nova, 55', 'Vila Mariana', 'São Paulo', 'SP');
INSERT INTO Enderecos (IdCliente, Rua, Bairro, Cidade, Estado) VALUES (4, 'Rua Central, 890', 'Centro', 'Belo Horizonte', 'MG');