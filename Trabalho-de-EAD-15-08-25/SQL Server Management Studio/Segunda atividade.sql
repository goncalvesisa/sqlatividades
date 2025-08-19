CREATE TABLE Filmes (
    IdFilme INT PRIMARY KEY,
    Titulo NVARCHAR(100),
    Genero NVARCHAR(50),
    Ano INT
);

CREATE TABLE Sessoes (
    IdSessao INT PRIMARY KEY,
    IdFilme INT,
    Data DATE,
    Hora TIME,
    FOREIGN KEY (IdFilme) REFERENCES Filmes(IdFilme)
);


INSERT INTO Filmes VALUES (1, 'Matrix', 'A��o', 1999);
INSERT INTO Filmes VALUES (2, 'Toy Story', 'Anima��o', 1995);
INSERT INTO Filmes VALUES (3, 'Titanic', 'Romance', 1997);
INSERT INTO Filmes VALUES (4, 'Vingadores: Ultimato', 'A��o', 2019);
INSERT INTO Filmes VALUES (5, 'Avatar 2', 'A��o', 2022);


INSERT INTO Sessoes VALUES (1, 1, '2025-08-06', '18:00');
INSERT INTO Sessoes VALUES (2, 1, '2025-04-10', '21:00');
INSERT INTO Sessoes VALUES (3, 2, '2025-05-09', '16:00');
INSERT INTO Sessoes VALUES (4, 3, '2025-01-07', '19:00');
INSERT INTO Sessoes VALUES (5, 4, '2025-03-24', '20:00');
INSERT INTO Sessoes VALUES (6, 5, '2025-07-18', '17:00');


SELECT * FROM Filmes
WHERE Genero = 'A��o';



SELECT Sessoes.IdSessao, Filmes.Titulo, Sessoes.Data, Sessoes.Hora
FROM Sessoes
JOIN Filmes ON Sessoes.IdFilme = Filmes.IdFilme
WHERE Filmes.Ano > 2020;


SELECT Filmes.Titulo, COUNT(Sessoes.IdSessao) AS TotalSessoes
FROM Filmes
LEFT JOIN Sessoes ON Filmes.IdFilme = Sessoes.IdFilme
GROUP BY Filmes.Titulo;


SELECT Filmes.Titulo, Sessoes.Data
FROM Sessoes
JOIN Filmes ON Sessoes.IdFilme = Filmes.IdFilme
ORDER BY Sessoes.Data;
