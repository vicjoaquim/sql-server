---3
CREATE TABLE Pacientes (
    IdPaciente INT PRIMARY KEY,
    Nome NVARCHAR(100) NOT NULL,
    DataNascimento DATE
);

CREATE TABLE Consultas (
    IdConsulta INT PRIMARY KEY,
    IdPaciente INT,
    DataConsulta DATE,
    Medico NVARCHAR(100),
    FOREIGN KEY (IdPaciente) REFERENCES Pacientes(IdPaciente)
);

SELECT DISTINCT p.Nome FROM Pacientes p
JOIN Consultas c ON p.IdPaciente = c.IdPaciente WHERE c.Medico = 'Dr. Almeida';

SELECT DataConsulta, COUNT(*) AS NumeroConsultas FROM Consultas
GROUP BY DataConsulta ORDER BY DataConsulta;

SELECT p.Nome FROM Pacientes p
LEFT JOIN Consultas c ON p.IdPaciente = c.IdPaciente WHERE c.IdConsulta IS NULL;

SELECT TOP 1 Nome, DataNascimento
FROM Pacientes
ORDER BY DataNascimento ASC;

INSERT INTO Pacientes (IdPaciente, Nome, DataNascimento) VALUES (1, 'João Silva', '1980-05-10');
INSERT INTO Pacientes (IdPaciente, Nome, DataNascimento) VALUES (2, 'Maria Souza', '1990-07-22');
INSERT INTO Pacientes (IdPaciente, Nome, DataNascimento) VALUES (3, 'Carlos Pereira', '1975-03-15');
INSERT INTO Pacientes (IdPaciente, Nome, DataNascimento) VALUES (4, 'Ana Oliveira', '2000-12-05');
INSERT INTO Pacientes (IdPaciente, Nome, DataNascimento) VALUES (5, 'Paula Santos', '1985-09-30');

INSERT INTO Consultas (IdConsulta, IdPaciente, DataConsulta, Medico) VALUES (1, 1, '2025-08-14', 'Dr. Almeida');
INSERT INTO Consultas (IdConsulta, IdPaciente, DataConsulta, Medico) VALUES (2, 2, '2025-08-14', 'Dr. Almeida');
INSERT INTO Consultas (IdConsulta, IdPaciente, DataConsulta, Medico) VALUES (3, 3, '2025-08-15', 'Dra. Beatriz');
INSERT INTO Consultas (IdConsulta, IdPaciente, DataConsulta, Medico) VALUES (4, 1, '2025-08-16', 'Dr. Almeida');
