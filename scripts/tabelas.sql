CREATE TABLE Aluno (
	idAluno INT IDENTITY(1,1) PRIMARY KEY,
	nome NVARCHAR(100) NOT NULL,
	cpf CHAR(11) NOT NULL,
	email VARCHAR(150),
	dataNascimento DATE NOT NULL,
	status TINYINT NOT NULL,
	dataCadastro DATETIME NOT NULL DEFAULT GETDATE(),
)

CREATE TABLE Responsavel (
	idResponsavel INT IDENTITY(1,1) PRIMARY KEY,
	nome NVARCHAR(100), 
	telefone VARCHAR(200),
	email VARCHAR(150),
	idAluno INT NOT NULL,
	CONSTRAINT FK_Responsavel_Aluno
	FOREIGN KEY (idAluno)
	REFERENCES Aluno (idAluno)
)

CREATE TABLE Pagamento (
	idPagamento INT IDENTITY (1,1) PRIMARY KEY,
	valor DECIMAL(10, 2) NOT NULL,
	dataVencimento DATE NOT NULL,
	dataPagamento DATE NULL,
	status TINYINT NOT NULL,
	idAluno INT NOT NULL,
	CONSTRAINT FK_Pagamento_Aluno
	FOREIGN KEY (idAluno)
	REFERENCES Aluno (idAluno)
)

CREATE TABLE Curso (
	idCurso INT IDENTITY (1, 1) PRIMARY KEY,
	nome NVARCHAR(100) NOT NULL,
	cargaHoraria INT NOT NULL,
	valorMensal DECIMAL (10, 2) NOT NULL,
	status TINYINT NOT NULL,
	dataCriacao DATE NOT NULL
)

CREATE TABLE PROFESSOR (
	idProfessor INT IDENTITY (1, 1) PRIMARY KEY,
	NOME NVARCHAR (100) NOT NULL,
	ESPECIALIDADE NVARCHAR(100),
	EMAIL VARCHAR(150),
	STATUS TINYINT NOT NULL,
	dataAdmissao DATE NOT NULL
)

CREATE TABLE MATRICULA (
	idMatricula INT IDENTITY (1, 1) PRIMARY KEY,
	dataMatricula DATE NOT NULL,
	status TINYINT NOT NULL,
	idAluno INT,
	idCurso INT,
	CONSTRAINT FK_Matricula_Aluno
	FOREIGN KEY (idAluno)
	REFERENCES Aluno (idALuno),
	CONSTRAINT FK_Matricula_Curso
	FOREIGN KEY (idCurso)
	REFERENCES Curso (idCurso)
)

CREATE TABLE DISCIPLINA (
	idDisciplina INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	NOME NVARCHAR(100) NOT NULL,
	cargaHoraria INT NOT NULL,
	idCurso INT,
	idProfessor INT,
	CONSTRAINT FK_Disciplina_Curso
	FOREIGN KEY (idCurso)
	REFERENCES Curso (idCurso),
	CONSTRAINT FK_Disciplina_Professor
	FOREIGN KEY (idProfessor)
	REFERENCES Professor (idProfessor)
)

CREATE TABLE NOTA (
	idNota INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	NOTA DECIMAL( 4,2) NOT NULL,
	dataLancamento DATE NOT NULL,
	idMatricula INT NOT NULL,
	idDisciplina INT NOT NULL,
	CONSTRAINT FK_Nota_Matricula
	FOREIGN KEY (idMatricula)
	REFERENCES Matricula (idMatricula),
	CONSTRAINT FK_Nota_Disciplina
	FOREIGN KEY (idDisciplina)
	REFERENCES Disciplina (idDisciplina)
)


