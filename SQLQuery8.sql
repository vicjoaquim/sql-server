---5
CREATE TABLE Motoristas (
    IdMotorista INT PRIMARY KEY,
    Nome NVARCHAR(100) NOT NULL,
    CNH INT
);

CREATE TABLE Viagens (
    IdViagem INT PRIMARY KEY,
    IdMotorista INT,
    Origem NVARCHAR(100),
    DuracaoSegundos INT,
    Data DATE,
    DistanciaKm DECIMAL(10,2),
    FOREIGN KEY (IdMotorista) REFERENCES Motoristas(IdMotorista)
);

SELECT IdViagem, Origem, Data, DistanciaKm, DuracaoSegundos FROM Viagens
WHERE IdMotorista = 1;

SELECT m.Nome AS Motorista, COUNT(v.IdViagem) AS TotalViagens FROM Motoristas m
JOIN Viagens v ON m.IdMotorista = v.IdMotorista GROUP BY m.Nome;

SELECT TOP 1 m.Nome AS Motorista, SUM(v.DistanciaKm) AS DistanciaTotal
FROM Motoristas m
JOIN Viagens v ON m.IdMotorista = v.IdMotorista GROUP BY m.Nome ORDER BY DistanciaTotal DESC;

SELECT IdViagem, IdMotorista, Origem, Data, DistanciaKm, DuracaoSegundos
FROM Viagens WHERE DuracaoSegundos > 18000;

SELECT m.Nome AS Motorista FROM Motoristas m
LEFT JOIN Viagens v ON m.IdMotorista = v.IdMotorista WHERE v.IdViagem IS NULL;

SELECT m.Nome AS Motorista, SUM(v.DistanciaKm) AS DistanciaTotal
FROM Motoristas m JOIN Viagens v ON m.IdMotorista = v.IdMotorista GROUP BY m.Nome;

SELECT IdViagem, IdMotorista, Origem, Data, DistanciaKm, DuracaoSegundos
FROM Viagens WHERE DistanciaKm > 500;

INSERT INTO Motoristas (IdMotorista, Nome, CNH) VALUES (1, 'Carlos Silva', 123456789);
INSERT INTO Motoristas (IdMotorista, Nome, CNH) VALUES (2, 'Fernanda Souza', 987654321);
INSERT INTO Motoristas (IdMotorista, Nome, CNH) VALUES (3, 'João Pereira', 456789123);
INSERT INTO Motoristas (IdMotorista, Nome, CNH) VALUES (4, 'Mariana Costa', 789123456);
INSERT INTO Motoristas (IdMotorista, Nome, CNH) VALUES (5, 'Ricardo Lima', 321654987);

INSERT INTO Viagens (IdViagem, IdMotorista, Origem, DuracaoSegundos, Data, DistanciaKm) VALUES (1, 1, 'São Paulo', 14400, '2025-08-10', 350.5);
INSERT INTO Viagens (IdViagem, IdMotorista, Origem, DuracaoSegundos, Data, DistanciaKm) VALUES (2, 1, 'Rio de Janeiro', 18000, '2025-08-12', 430.0);
INSERT INTO Viagens (IdViagem, IdMotorista, Origem, DuracaoSegundos, Data, DistanciaKm) VALUES (3, 2, 'Belo Horizonte', 21600, '2025-08-11', 500.0);
INSERT INTO Viagens (IdViagem, IdMotorista, Origem, DuracaoSegundos, Data, DistanciaKm) VALUES (4, 3, 'Curitiba', 10800, '2025-08-09', 200.0);
INSERT INTO Viagens (IdViagem, IdMotorista, Origem, DuracaoSegundos, Data, DistanciaKm) VALUES (5, 4, 'Porto Alegre', 25200, '2025-08-13', 600.0);
INSERT INTO Viagens (IdViagem, IdMotorista, Origem, DuracaoSegundos, Data, DistanciaKm) VALUES (6, 5, 'Fortaleza', 9000, '2025-08-12', 150.0);
INSERT INTO Viagens (IdViagem, IdMotorista, Origem, DuracaoSegundos, Data, DistanciaKm) VALUES (7, 2, 'Recife', 14400, '2025-08-10', 350.0);
INSERT INTO Viagens (IdViagem, IdMotorista, Origem, DuracaoSegundos, Data, DistanciaKm) VALUES (8, 3, 'Salvador', 18000, '2025-08-11', 420.0);
INSERT INTO Viagens (IdViagem, IdMotorista, Origem, DuracaoSegundos, Data, DistanciaKm) VALUES (9, 4, 'Brasília', 21600, '2025-08-12', 500.0);
INSERT INTO Viagens (IdViagem, IdMotorista, Origem, DuracaoSegundos, Data, DistanciaKm) VALUES (10, 1, 'Manaus', 14400, '2025-08-13', 400.0);
