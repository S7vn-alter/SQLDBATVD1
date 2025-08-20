-- ============================================
-- PARTE 1: TABELAS DE ALUNOS E NOTAS
-- ============================================

CREATE TABLE Alunos (
    IdAluno INT IDENTITY(1,1) PRIMARY KEY,
    Nome VARCHAR(255) NOT NULL,
    DataNascimento DATE NOT NULL
);

CREATE TABLE Notas (
    IdNota INT IDENTITY(1,1) PRIMARY KEY,
    IdAluno INT NOT NULL,
    Disciplina VARCHAR(255) NOT NULL,
    Nota DECIMAL(5,2) NOT NULL,
    FOREIGN KEY (IdAluno) REFERENCES Alunos(IdAluno)
);

INSERT INTO Alunos (Nome, DataNascimento) VALUES
('Ana Silva', '2005-03-15'),
('Bruno Costa', '2004-07-20'),
('Carla Mendes', '2006-01-10'),
('Diego Oliveira', '2005-11-25'),
('Fernanda Souza', '2004-09-30'),
('Gabriel Santos', '2006-02-18'),  
('Helena Lima', '2005-12-05');  

INSERT INTO Notas (IdAluno, Disciplina, Nota) VALUES
(1, 'Matemática', 8.5),
(1, 'Português', 7.8),
(2, 'História', 9.0),
(2, 'Matemática', 6.7),
(3, 'Geografia', 8.9),
(4, 'Ciências', 5.5),
(4, 'Matemática', 6.0),
(5, 'História', 9.5),
(5, 'Português', 8.2);


--Mostrar todos os alunos e suas notas.
SELECT *
FROM Alunos
JOIN Notas ON Alunos.IdAluno = Notas.IdAluno;

--Mostrar a média das notas por disciplina.
SELECT Disciplina, AVG(Nota) AS Media
FROM Notas 
GROUP BY Disciplina;

--Mostrar apenas os alunos com média acima de 7.
SELECT *
FROM Alunos
JOIN Notas ON Alunos.IdAluno = Notas.IdAluno
WHERE Nota > 7;


--Listar os alunos sem nenhuma nota cadastrada.
SELECT *
FROM Alunos
LEFT JOIN Notas ON Alunos.IdAluno = Notas.IdAluno
WHERE Notas.IdNota IS NULL;

-- ============================================
-- PARTE 2: TABELAS DE FILMES E SESSÕES
-- ============================================

CREATE TABLE Filmes (
    IdFilme INT IDENTITY(1,1) PRIMARY KEY,
    Titulo VARCHAR(255) NOT NULL,
    Genero VARCHAR(100) NOT NULL,
    Ano INT
);

CREATE TABLE Sessoes (
    IdSessao INT IDENTITY(1,1) PRIMARY KEY,
    IdFilme INT NOT NULL,
    DataSessao DATE NOT NULL,
    HoraSessao TIME NOT NULL,
    FOREIGN KEY (IdFilme) REFERENCES Filmes(IdFilme)
);

INSERT INTO Filmes (Titulo, Genero, Ano) VALUES
('Matrix', 'Ficção Científica', 1999),
('Titanic', 'Romance', 1997),
('Vingadores: Ultimato', 'Ação', 2019),
('O Rei Leão', 'Animação', 2019),
('Coringa', 'Drama', 2019),
('Barbie', 'Comédia', 2023),
('Oppenheimer', 'Drama', 2023),
('Guardiões da Galáxia Vol. 3', 'Ação', 2023),
('Homem-Aranha: Através do Aranhaverso', 'Animação', 2023),
('Missão Impossível: Acerto Final', 'Ação', 2024);

INSERT INTO Sessoes (IdFilme, DataSessao, HoraSessao) VALUES
(1, '2025-08-20', '14:00'),
(1, '2025-08-20', '18:00');

INSERT INTO Sessoes (IdFilme, DataSessao, HoraSessao) VALUES
(2, '2025-08-21', '16:00'),
(2, '2025-08-21', '20:00');

INSERT INTO Sessoes (IdFilme, DataSessao, HoraSessao) VALUES
(3, '2025-08-22', '15:00'),
(3, '2025-08-22', '19:00');

INSERT INTO Sessoes (IdFilme, DataSessao, HoraSessao) VALUES
(4, '2025-08-23', '13:00'),
(4, '2025-08-23', '17:00');

INSERT INTO Sessoes (IdFilme, DataSessao, HoraSessao) VALUES
(5, '2025-08-24', '18:00'),
(5, '2025-08-24', '21:00');

INSERT INTO Sessoes (IdFilme, DataSessao, HoraSessao) VALUES
(6, '2025-08-25', '14:30'),
(6, '2025-08-25', '19:00');

INSERT INTO Sessoes (IdFilme, DataSessao, HoraSessao) VALUES
(7, '2025-08-26', '15:00'),
(7, '2025-08-26', '20:00');

INSERT INTO Sessoes (IdFilme, DataSessao, HoraSessao) VALUES
(8, '2025-08-27', '16:00'),
(8, '2025-08-27', '21:00');

INSERT INTO Sessoes (IdFilme, DataSessao, HoraSessao) VALUES
(9, '2025-08-28', '13:00'),
(9, '2025-08-28', '18:00');

INSERT INTO Sessoes (IdFilme, DataSessao, HoraSessao) VALUES
(10, '2025-08-29', '17:00'),
(10, '2025-08-29', '20:30');


--Mostrar todos os filmes do gênero "Ação".
SELECT *
FROM Filmes
WHERE Genero = 'Ação';


--Mostrar todas as sessões de filmes que estrearam após 2020.
SELECT *
FROM Filmes
JOIN Sessoes ON Filmes.IdFilme = Sessoes.IdFilme
WHERE Filmes.Ano > 2020;


--Contar quantas sessões existem para cada filme.
SELECT Filmes.Titulo, COUNT(Sessoes.IdSessao) AS TotalSessoes
FROM Filmes
JOIN Sessoes ON Filmes.IdFilme = Sessoes.IdFilme
GROUP BY Filmes.Titulo;


--Listar o título e a data de todas as sessões programadas.

SELECT Filmes.Titulo, Sessoes.DataSessao, Sessoes.HoraSessao
FROM Filmes
JOIN Sessoes ON Filmes.IdFilme = Sessoes.IdFilme;


--Pacientes (IdPaciente, Nome, DataNascimento)
--Consultas (IdConsulta, IdPaciente, DataConsulta, Medico)

-- ============================================
-- PARTE 3: TABELAS DE PACIENTES E CONSULTAS
-- ============================================


DROP TABLE Pacientes

DROP TABLE Consultas



CREATE TABLE Pacientes (
    IdPaciente INT PRIMARY KEY NOT NULL,
    Nome VARCHAR(255) NOT NULL,
    DataNascimento DATE NOT NULL,
    JaConsultado BIT NOT NULL DEFAULT 0  -- 0 = Não, 1 = Sim
);


CREATE TABLE Consultas (
    IdConsulta INT PRIMARY KEY NOT NULL,
    IdPaciente INT NOT NULL,
    DataConsulta DATE NOT NULL,
    Medico VARCHAR(255),
    FOREIGN KEY (IdPaciente) REFERENCES Pacientes(IdPaciente)
);



INSERT INTO Consultas (IdPaciente, DataConsulta, Medico)
VALUES (1, '2025-01-10', 'Dr. Ricardo Gomes');


INSERT INTO Pacientes (IdPaciente, Nome, DataNascimento, JaConsultado) VALUES
(1, 'João Silva', '1985-03-15', 1),
(2, 'Maria Oliveira', '1990-07-22', 0),
(3, 'Carlos Pereira', '1978-11-05', 1),
(4, 'Ana Souza', '2000-01-30', 0),
(5, 'Fernanda Lima', '1995-09-12', 1),
(6, 'Ricardo Gomes', '1982-06-10', 0),
(7, 'Beatriz Costa', '1998-09-18', 1),
(8, 'Lucas Almeida', '1992-12-05', 0),
(9, 'Paula Fernandes', '1989-04-25', 1),
(10, 'Thiago Rodrigues', '1994-08-14', 0);


INSERT INTO Consultas (IdConsulta, IdPaciente, DataConsulta, Medico) VALUES
(1, 1, '2025-01-10', 'Dr. Ricardo Gomes'),
(2, 3, '2025-02-01', 'Dra. Juliana Castro'),
(3, 5, '2025-03-02', 'Dr. Felipe Azevedo'),
(4, 7, '2025-04-12', 'Dra. Camila Mendes'),
(5, 9, '2025-05-20', 'Dr. Gabriel Martins');


--Mostrar todos os pacientes atendidos por um médico específico.
SELECT *
FROM Pacientes
INNER JOIN Consultas ON Pacientes.IdPaciente = Consultas.IdPaciente
WHERE Consultas.Medico = 'Dra. Juliana Castro';


--Mostrar o número de consultas realizadas em cada dia.
SELECT DataConsulta, COUNT(*) AS NumeroConsultas
FROM Consultas
GROUP BY DataConsulta;


--Listar pacientes que nunca fizeram consulta.
SELECT * 
FROM Pacientes
LEFT JOIN Consultas ON Pacientes.IdPaciente = Consultas.IdPaciente
WHERE Consultas.IdConsulta IS NULL;


--Mostrar o paciente mais velho.
SELECT TOP 1 *
FROM Pacientes
ORDER BY DataNascimento ASC;


-- ============================================
-- PARTE 4: TABELAS DE ALBUNS E MUSICAS
-- ============================================

CREATE TABLE Albuns (
IdAlbum INT PRIMARY KEY NOT NULL,
Nome  VARCHAR(255) NOT NULL,
Artista VARCHAR(255) NOT NULL,
AnoLancamento DATE NOT NULL
);


CREATE TABLE Musicas (
IdMusica INT PRIMARY KEY NOT NULL,
IdAlbum INT NOT NULL,
Titulo VARCHAR(255),
DuracaoSegundos TIME,
FOREIGN KEY (IdAlbum) REFERENCES Albuns (IdAlbum)
);

INSERT INTO Albuns (IdAlbum, Nome, Artista, AnoLancamento) VALUES
(1, 'Máquina do Tempo', 'Matuê', '2020-09-10'),
(2, 'Previas.zip', 'Teto', '2021-05-15'),
(3, 'Manual de Como Amar Errado', 'WIU', '2022-06-20'),
(4, 'Set do Brando', 'Jovem Brando', '2023-03-12');

INSERT INTO Musicas (IdMusica, IdAlbum, Titulo, DuracaoSegundos) VALUES
(13, 1, '777-666', '00:03:12'),
(14, 1, 'É Sal', '00:03:29'),
(15, 1, 'Anos Luz', '00:03:45'),
(16, 1, 'A Morte do Autotune', '00:02:59'),
(17, 1, 'Vampiro (feat. Teto & WIU)', '00:03:55');

INSERT INTO Musicas (IdMusica, IdAlbum, Titulo, DuracaoSegundos) VALUES
(18, 2, 'Mustang Preto', '00:03:20'),
(19, 2, 'Groupies', '00:03:05'),
(20, 2, 'Messi', '00:02:48'),
(21, 2, 'Dia Azul', '00:03:15'),
(22, 2, 'Manha', '00:03:30');

INSERT INTO Musicas (IdMusica, IdAlbum, Titulo, DuracaoSegundos) VALUES
(23, 3, 'Eu Não Perco Nada', '00:02:55'),
(24, 3, 'Chora Pro Céu', '00:03:18'),
(25, 3, 'Coração Apertado', '00:03:10'),
(26, 3, 'Muleke de SP', '00:02:59'),
(27, 3, 'Vivências (feat. Matuê)', '00:03:36');

INSERT INTO Musicas (IdMusica, IdAlbum, Titulo, DuracaoSegundos) VALUES
(28, 4, 'Set do Brando 4', '00:04:00'),
(29, 4, 'Set do Brando 5', '00:04:11'),
(30, 4, 'Set do Brando 6', '00:03:59'),
(31, 4, 'Set do Brando 7', '00:04:22'),
(32, 4, 'Feitos de Ouro (feat. Teto)', '00:03:40');


--Mostrar todas as músicas de um álbum específico.
SELECT Musicas.Titulo, Musicas.DuracaoSegundos
FROM Musicas
INNER JOIN Albuns ON Musicas.IdAlbum = Albuns.IdAlbum
WHERE Albuns.Nome = 'Máquina do Tempo';


--Mostrar o total de músicas por artista.

SELECT Albuns.Artista, COUNT(Musicas.IdMusica) AS TotalMusicas
FROM Albuns
INNER JOIN Musicas ON Albuns.IdAlbum = Musicas.IdAlbum
GROUP BY Albuns.Artista;


--Mostrar o álbum com maior duração total de músicas.
SELECT TOP 1 
       Albuns.Nome, 
       Albuns.Artista,
       DATEADD(SECOND, SUM(DATEDIFF(SECOND, 0, Musicas.DuracaoSegundos)), 0) AS DuracaoTotal
FROM Albuns
INNER JOIN Musicas ON Albuns.IdAlbum = Musicas.IdAlbum
GROUP BY Albuns.IdAlbum, Albuns.Nome, Albuns.Artista
ORDER BY SUM(DATEDIFF(SECOND, 0, Musicas.DuracaoSegundos)) DESC;


--Mostrar músicas com mais de 5 minutos de duração.
SELECT Musicas.Titulo, Musicas.DuracaoSegundos
FROM Musicas
WHERE DATEDIFF(SECOND, 0, Musicas.DuracaoSegundos) > 300;



--Motoristas (IdMotorista, Nome, CNH)
--viagens (IdViagem, IdMotorista, Origem, Destino, Data, DistanciaKm)

CREATE TABLE Motoristas (
IdMotorista INT PRIMARY KEY NOT NULL,
Nome VARCHAR(255) NOT NULL,
CNH INT
);


CREATE TABLE Viagens (
IdViagem INT PRIMARY KEY NOT NULL,
IdMotorista INT NOT NULL,
Origem VARCHAR(255) NOT NULL,
Destino VARCHAR(255) NOT NULL,
Datta DATE NOT NULL,
DistanciaKm DECIMAL(10,2) NOT NULL
FOREIGN KEY (IdMotorista) REFERENCES Motoristas (IdMotorista)
);

INSERT INTO Motoristas (IdMotorista, Nome, CNH) VALUES
(1, 'João Silva', 123456789),
(2, 'Maria Oliveira', 987654321),
(3, 'Carlos Pereira', 456789123),
(4, 'Ana Souza', 321654987);


INSERT INTO Viagens (IdViagem, IdMotorista, Origem, Destino, Datta, DistanciaKm) VALUES
(1, 1, 'São Paulo', 'Rio de Janeiro', '2025-08-01', 430.50),
(2, 2, 'Belo Horizonte', 'Vitória', '2025-08-03', 520.75),
(3, 1, 'Curitiba', 'Florianópolis', '2025-08-05', 300.00),
(4, 3, 'Fortaleza', 'Natal', '2025-08-06', 500.20),
(5, 4, 'Porto Alegre', 'São Paulo', '2025-08-07', 1130.40);


--Mostrar todas as viagens feitas por um motorista específico.
SELECT *
FROM Viagens
WHERE IdMotorista = 1;  

--Mostrar a distância total percorrida por cada motorista.
SELECT v.*
FROM Viagens v
JOIN Motoristas m ON v.IdMotorista = m.IdMotorista
WHERE m.Nome = 'João Silva';

--Mostrar as viagens mais longas que 500 km.
SELECT *
FROM Viagens
WHERE DistanciaKm > 500;

--Listar motoristas que não fizeram nenhuma viagem.
SELECT m.Nome
FROM Motoristas m
LEFT JOIN Viagens v ON m.IdMotorista = v.IdMotorista
WHERE v.IdViagem IS NULL;