CREATE TABLE Livros (
    IdLivro INT PRIMARY KEY,
    Titulo NVARCHAR(100),
    Autor NVARCHAR(100),
    AnoPublicacao INT
);

CREATE TABLE Emprestimos (
    IdEmprestimo INT PRIMARY KEY,
    IdLivro INT,
    DataEmprestimo DATE,
    DataDevolucao DATE,
    FOREIGN KEY (IdLivro) REFERENCES Livros(IdLivro)
);

SELECT * FROM Emprestimos;
SELECT * FROM Livros;

-- Livros disponíveis 
SELECT * FROM Livros
WHERE IdLivro NOT IN (
    SELECT IdLivro FROM Emprestimos WHERE DataDevolucao IS NULL
);

-- Empréstimos que ainda não foram devolvidos
SELECT * FROM Emprestimos
WHERE DataDevolucao IS NULL;

-- Título e autor dos livros emprestados em março de 2024
SELECT L.Titulo, L.Autor
FROM Livros L
JOIN Emprestimos E ON L.IdLivro = E.IdLivro
WHERE E.DataEmprestimo >= '2024-03-01' AND E.DataEmprestimo <= '2024-03-31';

-- Quantas vezes cada livro foi emprestado
SELECT IdLivro, COUNT(*) AS QuantidadeEmprestimos
FROM Emprestimos
GROUP BY IdLivro;


INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (1, 'O Senhor dos Anéis', 'J.R.R. Tolkien', 1954);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (2, '1984', 'George Orwell', 1949);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (3, 'Cem Anos de Solidão', 'Gabriel García Márquez', 1967);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (4, 'Dom Quixote', 'Miguel de Cervantes', 1605);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (5, 'Orgulho e Preconceito', 'Jane Austen', 1813);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (6, 'Harry Potter e a Pedra Filosofal', 'J.K. Rowling', 1997);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (7, 'O Pequeno Príncipe', 'Antoine de Saint-Exupéry', 1943);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (8, 'O Caçador de Pipas', 'Khaled Hosseini', 2003);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (9, 'A Revolução dos Bichos', 'George Orwell', 1945);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (10, 'Ulisses', 'James Joyce', 1922);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (11, 'Crime e Castigo', 'Fiódor Dostoiévski', 1866);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (12, 'O Grande Gatsby', 'F. Scott Fitzgerald', 1925);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (13, 'Anna Karenina', 'Liev Tolstói', 1877);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (14, 'Moby Dick', 'Herman Melville', 1851);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (15, 'As Crônicas de Nárnia: O Leão, a Feiticeira e o Guarda-Roupa', 'C.S. Lewis', 1950);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (16, 'O Código Da Vinci', 'Dan Brown', 2003);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (17, 'O Alquimista', 'Paulo Coelho', 1988);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (18, 'O Diário de Anne Frank', 'Anne Frank', 1947);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (19, 'O Sol é para Todos', 'Harper Lee', 1960);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (20, 'Admirável Mundo Novo', 'Aldous Huxley', 1932);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (21, 'A Divina Comédia', 'Dante Alighieri', 1320);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (22, 'A Arte da Guerra', 'Sun Tzu', -500);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (23, 'Drácula', 'Bram Stoker', 1897);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (24, 'Frankenstein', 'Mary Shelley', 1818);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (25, 'A Metamorfose', 'Franz Kafka', 1915);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (26, 'O Nome da Rosa', 'Umberto Eco', 1980);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (27, 'Dom Casmurro', 'Machado de Assis', 1899);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (28, 'Memórias Póstumas de Brás Cubas', 'Machado de Assis', 1881);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (29, 'A Hora da Estrela', 'Clarice Lispector', 1977);
INSERT INTO Livros (IdLivro, Titulo, Autor, AnoPublicacao) VALUES (30, 'Ensaio Sobre a Cegueira', 'José Saramago', 1995);


INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (1, 2, '2024-03-15', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (2, 5, '2024-02-10', '2024-02-20');
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (3, 7, '2024-03-01', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (4, 1, '2024-01-25', '2024-02-10');
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (5, 3, '2024-03-20', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (6, 10, '2024-04-05', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (7, 12, '2024-03-25', '2024-04-01');
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (8, 1, '2024-04-10', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (9, 6, '2024-04-12', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (10, 8, '2024-04-01', '2024-04-15');
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (11, 15, '2024-04-18', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (12, 11, '2024-05-01', '2024-05-10');
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (13, 20, '2024-05-05', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (14, 4, '2024-05-12', '2024-05-20');
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (15, 18, '2024-05-25', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (16, 22, '2024-06-01', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (17, 9, '2024-06-03', '2024-06-15');
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (18, 25, '2024-06-10', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (19, 13, '2024-06-15', '2024-06-25');
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (20, 29, '2024-06-20', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (21, 17, '2024-07-01', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (22, 21, '2024-07-05', '2024-07-15');
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (23, 28, '2024-07-10', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (24, 14, '2024-07-12', '2024-07-20');
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (25, 19, '2024-07-25', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (26, 2, '2024-08-01', '2024-08-10');
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (27, 5, '2024-08-05', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (28, 7, '2024-08-10', '2024-08-12');
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (29, 3, '2024-08-15', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (30, 10, '2024-08-20', '2024-08-25');
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (31, 12, '2024-08-22', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (32, 1, '2024-08-28', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (33, 6, '2024-09-01', '2024-09-10');
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (34, 8, '2024-09-05', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (35, 15, '2024-09-10', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (36, 11, '2024-09-15', '2024-09-20');
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (37, 20, '2024-09-22', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (38, 4, '2024-09-25', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (39, 18, '2024-10-01', '2024-10-10');
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (40, 22, '2024-10-05', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (41, 9, '2024-10-10', '2024-10-18');
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (42, 25, '2024-10-15', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (43, 13, '2024-10-20', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (44, 29, '2024-10-25', '2024-11-01');
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (45, 17, '2024-11-01', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (46, 21, '2024-11-05', '2024-11-15');
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (47, 28, '2024-11-10', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (48, 14, '2024-11-15', '2024-11-25');
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (49, 19, '2024-11-20', NULL);
INSERT INTO Emprestimos (IdEmprestimo, IdLivro, DataEmprestimo, DataDevolucao) VALUES (50, 2, '2024-11-28', '2024-12-05');
