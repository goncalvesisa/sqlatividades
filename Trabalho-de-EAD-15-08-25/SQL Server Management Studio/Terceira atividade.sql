CREATE TABLE Pacientes (
    IdPaciente INT PRIMARY KEY,
    Nome NVARCHAR(100),
    DataNascimento DATE
);

CREATE TABLE Consultas (
    IdConsulta INT PRIMARY KEY,
    IdPaciente INT,
    DataConsulta DATE,
    Medico NVARCHAR(100),
    FOREIGN KEY (IdPaciente) REFERENCES Pacientes(IdPaciente)
);

INSERT INTO Pacientes VALUES (1, 'Ana Silva', '1980-05-12');
INSERT INTO Pacientes VALUES (2, 'Bruno Costa', '1990-08-20');
INSERT INTO Pacientes VALUES (3, 'Carla Souza', '1975-03-30');
INSERT INTO Pacientes VALUES (4, 'Daniel Lima', '2000-11-15');

INSERT INTO Consultas VALUES (1, 1, '2025-08-13', 'Dr. João');
INSERT INTO Consultas VALUES (2, 2, '2025-08-13', 'Dr. João');
INSERT INTO Consultas VALUES (3, 3, '2025-08-14', 'Dra. Maria');
INSERT INTO Consultas VALUES (4, 1, '2025-08-15', 'Dr. Pedro');

SELECT P.Nome, C.Medico, C.DataConsulta
FROM Pacientes P, Consultas C
WHERE P.IdPaciente = C.IdPaciente
AND C.Medico = 'Dr. João';


SELECT DataConsulta, COUNT(*) AS Total
FROM Consultas
GROUP BY DataConsulta
ORDER BY DataConsulta;


SELECT P.Nome
FROM Pacientes P
LEFT JOIN Consultas C ON P.IdPaciente = C.IdPaciente
WHERE C.IdConsulta IS NULL;


SELECT TOP 1 Nome, DataNascimento
FROM Pacientes
ORDER BY DataNascimento;
