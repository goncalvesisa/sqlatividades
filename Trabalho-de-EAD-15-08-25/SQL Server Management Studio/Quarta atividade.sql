 CREATE TABLE Albuns (
    IdAlbum INT PRIMARY KEY,
    Nome NVARCHAR(50),
    Artista NVARCHAR(100),
    Ano INT
);

CREATE TABLE Musicas (
    IdMusica INT PRIMARY KEY,
    IdAlbum INT,
    Titulo NVARCHAR(100),
    DuracaoSegundos INT,
    FOREIGN KEY (IdAlbum) REFERENCES Albuns(IdAlbum)
);

INSERT INTO Albuns (IdAlbum, Nome, Artista, Ano) VALUES
(1, 'Momentos', 'Alex Campos', 2017),
(2, 'Bautizados En Fuego', 'Monte Santo', 2023),
(3, 'Living Room Acustico', 'Oasis Ministry', 2024),
(4, 'United We Stand', 'Hillsong United', 2006);

INSERT INTO Musicas (IdMusica, IdAlbum, Titulo, DuracaoSegundos) VALUES
(1, 1, 'Soy Valiente', 362),
(2, 1, 'Perdoname', 357),
(3, 1, 'El Sonido del Silencio', 258),
(4, 1, 'Tu Fidelidad', 310),
(5, 1, 'Hosanna', 298),
(6, 2, 'Santo es el que Vive', 312),
(7, 2, 'Derramo el Perfume', 314),
(8, 2, 'Abba Padre', 255),
(9, 2, 'Rios de Amor', 360),
(10, 2, 'Gloria Eterna', 345),
(11, 3, 'Llevame al Primer Amor', 413),
(12, 3, 'Reconozco', 382),
(13, 3, 'Si Tu Presencia Conmigo No Va', 462),
(14, 3, 'Alabanza Viva', 399),
(15, 3, 'Manantial de Vida', 430),
(16, 4, 'From the Inside Out', 516),
(17, 4, 'Came to My Rescue', 419),
(18, 4, 'None But Jesus', 389),
(19, 4, 'Hosanna', 475),
(20, 4, 'The Stand', 502);

SELECT * FROM Albuns;
SELECT * FROM Musicas;

SELECT m.IdMusica, m.Titulo, m.DuracaoSegundos
FROM Musicas m
JOIN Albuns a ON m.IdAlbum = a.IdAlbum
WHERE a.Nome = 'Momentos';

SELECT a.Artista, COUNT(m.IdMusica) AS TotalMusicas
FROM Albuns a
JOIN Musicas m ON a.IdAlbum = m.IdAlbum
GROUP BY a.Artista;

SELECT TOP 1 a.Nome, a.Artista, SUM(m.DuracaoSegundos) AS DuracaoTotal
FROM Albuns a
JOIN Musicas m ON a.IdAlbum = m.IdAlbum
GROUP BY a.IdAlbum, a.Nome, a.Artista
ORDER BY DuracaoTotal DESC;

SELECT m.Titulo, m.DuracaoSegundos, a.Nome AS Album, a.Artista
FROM Musicas m
JOIN Albuns a ON m.IdAlbum = a.IdAlbum
WHERE m.DuracaoSegundos > 500;
