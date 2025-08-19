CREATE TABLE Motoristas (
    IdMotorista INT PRIMARY KEY,
    Nome NVARCHAR(100),
    CNH NVARCHAR(20)
);

CREATE TABLE Viagens (
    IdViagem INT PRIMARY KEY,
    IdMotorista INT,
    Origem NVARCHAR(100),
    Destino NVARCHAR(100),
    Data DATE,
    DistanciaKm DECIMAL(10,2),
    FOREIGN KEY (IdMotorista) REFERENCES Motoristas(IdMotorista)
);


INSERT INTO Motoristas VALUES
(1, 'Angelina', 'ABC1234'),
(2, 'Carlos', 'XYZ5678'),
(3, 'Mariana', 'DEF4321');

INSERT INTO Viagens VALUES
(1, 1, 'São Paulo', 'Rio de Janeiro', '2025-08-01', 430.5),
(2, 1, 'Rio de Janeiro', 'Belo Horizonte', '2025-08-05', 580.0),
(3, 2, 'Curitiba', 'Porto Alegre', '2025-08-03', 700.0);


SELECT *
FROM Viagens
WHERE IdMotorista = 1;


SELECT 
    m.IdMotorista,
    m.Nome,
    m.CNH,
    ISNULL(SUM(v.DistanciaKm), 0) AS DistanciaTotal
FROM Motoristas m
LEFT JOIN Viagens v
    ON m.IdMotorista = v.IdMotorista
GROUP BY 
    m.IdMotorista,
    m.Nome,
    m.CNH;


SELECT *
FROM Viagens
WHERE DistanciaKm > 500;


SELECT m.IdMotorista, m.Nome, m.CNH
FROM Motoristas m
LEFT JOIN Viagens v
    ON m.IdMotorista = v.IdMotorista
WHERE v.IdMotorista IS NULL;

