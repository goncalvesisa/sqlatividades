CREATE TABLE Aluno (
    Id INT PRIMARY KEY,
    Nome NVARCHAR(50),
    Nascimento DATE
);

CREATE TABLE Nota (
    Id INT PRIMARY KEY,
    IdAluno INT,
    Disciplina NVARCHAR(30),
    Valor DECIMAL(4,2),
    FOREIGN KEY (IdAluno) REFERENCES Aluno(Id)
);


INSERT INTO Aluno VALUES(1,'Angelita','2009-06-24');
INSERT INTO Aluno VALUES(2,'Bruno','2008-11-15');
INSERT INTO Aluno VALUES(3,'Carla','2010-03-05');
INSERT INTO Aluno VALUES(4,'Daniel','2011-02-10');

INSERT INTO Nota VALUES(1, 1, 'Matemática', 10);
INSERT INTO Nota VALUES(2, 2, 'Literatura', 8.5);
INSERT INTO Nota VALUES(3, 3, 'Portugues', 9.0);

SELECT * FROM Aluno;
SELECT * FROM Nota;



SELECT Aluno.Nome, Nota.Disciplina, Nota.Valor
FROM Aluno
LEFT JOIN Nota ON Aluno.Id = Nota.IdAluno;

SELECT Disciplina, AVG(Valor) AS Media
FROM Nota
GROUP BY Disciplina;


SELECT Aluno.Nome, AVG(Nota.Valor) AS Media
FROM Aluno
JOIN Nota ON Aluno.Id = Nota.IdAluno
GROUP BY Aluno.Nome
HAVING AVG(Nota.Valor) > 7;


SELECT Aluno.Nome
FROM Aluno
LEFT JOIN Nota ON Aluno.Id = Nota.IdAluno
WHERE Nota.Id IS NULL;
