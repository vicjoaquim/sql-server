---4

CREATE TABLE Albuns (
    IdAlbum INT PRIMARY KEY,
    Nome NVARCHAR(100) NOT NULL,
    Artista NVARCHAR(100) NOT NULL,
    AnoLancamento DATE
);

CREATE TABLE Musicas (
    IdMusica INT PRIMARY KEY,
    IdAlbum INT,
    Titulo NVARCHAR(100),
    DuracaoSegundos INT, -- duração em segundos
    FOREIGN KEY (IdAlbum) REFERENCES Albuns(IdAlbum)
);

SELECT Titulo, DuracaoSegundos FROM Musicas WHERE IdAlbum = 1;

SELECT a.Artista, COUNT(m.IdMusica) AS TotalMusicas
FROM Albuns a JOIN Musicas m ON a.IdAlbum = m.IdAlbum GROUP BY a.Artista;

SELECT TOP 1 a.Nome, SUM(m.DuracaoSegundos) AS DuracaoTotal FROM Albuns a
JOIN Musicas m ON a.IdAlbum = m.IdAlbum GROUP BY a.Nome ORDER BY DuracaoTotal DESC;

SELECT Titulo, DuracaoSegundos FROM Musicas WHERE DuracaoSegundos > 300;

INSERT INTO Albuns (IdAlbum, Nome, Artista, AnoLancamento) VALUES (1, 'Álbum A', 'Artista 1', '2020-01-01');
INSERT INTO Albuns (IdAlbum, Nome, Artista, AnoLancamento) VALUES (2, 'Álbum B', 'Artista 2', '2021-06-10');

INSERT INTO Musicas (IdMusica, IdAlbum, Titulo, DuracaoSegundos) VALUES (1, 1, 'Música 1', 210);
INSERT INTO Musicas (IdMusica, IdAlbum, Titulo, DuracaoSegundos) VALUES (2, 1, 'Música 2', 320);
INSERT INTO Musicas (IdMusica, IdAlbum, Titulo, DuracaoSegundos) VALUES (3, 2, 'Música 3', 400);
INSERT INTO Musicas (IdMusica, IdAlbum, Titulo, DuracaoSegundos) VALUES (4, 2, 'Música 4', 600);

