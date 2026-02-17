/* STORED PROCEDURE PARA CADASTRAR ALUNO */

CREATE PROCEDURE SP_CADASTRAR_ALUNO
@NOME NVARCHAR(100),
@CPF CHAR(11),
@DATANASCIMENTO DATE,
@STATUS TINYINT,
@EMAIL VARCHAR(150)
AS 
BEGIN
	IF EXISTS (SELECT 1 FROM ALUNO WHERE EMAIL = @EMAIL)
	BEGIN
		PRINT 'E-mail já cadastrado.';
		RETURN;
	END

	INSERT INTO ALUNO (NOME, CPF, DATANASCIMENTO, [STATUS], EMAIL)
	VALUES (@NOME, @CPF, @DATANASCIMENTO, @STATUS, @EMAIL)

	PRINT 'Aluno cadastrado com sucesso.';
END;

/* TESTANDO IF DA SP COM EMAIL JÁ EXISTENTE NA TABELA */

EXEC SP_CADASTRAR_ALUNO
	@NOME = 'Joao Santana',
	@CPF = '12345678958',
	@DATANASCIMENTO = '1997-05-02',
	@STATUS = 1,
	@EMAIL = 'PEDRO@EMAIL.COM';

/* CADASTRANDO ALUNO ATRAVÉS DA SP*/

EXEC SP_CADASTRAR_ALUNO
	@NOME = 'Joao Santana',
	@CPF = '12345678958',
	@DATANASCIMENTO = '1997-05-02',
	@STATUS = 1,
	@EMAIL = 'JOAOSTN@EMAIL.COM';

/* CONSULTANDO A INSERÇÃO */

SELECT * FROM ALUNO
WHERE EMAIL = 'JOAOSTN@EMAIL.COM'

/* LANÇANDO NOTA ATRAVÉS DE SP */

CREATE PROCEDURE sp_lancar_nota
    @IdMatricula INT,
    @IdDisciplina INT,
    @Nota DECIMAL(4,2)
AS
BEGIN

    -- valida faixa da nota
    IF @Nota < 0 OR @Nota > 10
    BEGIN
        RAISERROR('A nota deve estar entre 0 e 10.',16,1);
        RETURN;
    END

    -- verifica se matrícula existe
    IF NOT EXISTS (
        SELECT 1
        FROM MATRICULA
        WHERE IdMatricula = @IdMatricula
    )
    BEGIN
        RAISERROR('Matrícula não encontrada.',16,1);
        RETURN;
    END

    -- evita lançar duas notas para mesma disciplina
    IF EXISTS (
        SELECT 1
        FROM NOTA
        WHERE IdMatricula = @IdMatricula
          AND IdDisciplina = @IdDisciplina
    )
    BEGIN
        RAISERROR('Nota já cadastrada para essa disciplina.',16,1);
        RETURN;
    END

    INSERT INTO NOTA (nota, idMatricula, idDisciplina)
    VALUES (@Nota, @IdMatricula, @IdDisciplina);

    PRINT 'Nota cadastrada com sucesso.';
END;

/* LANÇANDO UM PAGATMENTO */

CREATE PROCEDURE sp_lancar_pagamento
	@VALOR DECIMAL(10, 2),
	@DATAVENCIMENTO DATE,
	@DATAPAGAMENTO DATE,
	@STATUS TINYINT,
	@IDALUNO INT
AS
BEGIN
	
	--VALIDANDO SE ALUNO EXISTE
	IF NOT EXISTS (
	SELECT 1 
	FROM Aluno
	WHERE IDALUNO = @IDALUNO
	)
	BEGIN
		RAISERROR ('Aluno não encontrado', 16, 1);
	RETURN;
	END;

	-- VALIDANDO VALOR DE PAGAMENTO
	IF @VALOR < 0
	BEGIN
		RAISERROR ('Pagamento deve ser maior que zero.', 16, 2);
	RETURN;
	END

	-- VALIDANDO TINYINT DO STATUS
	IF @STATUS NOT IN (1, 2)
	BEGIN
		RAISERROR ('Status inválido', 16, 3);
	RETURN;
	END

	INSERT INTO PAGAMENTO (VALOR, DATAVENCIMENTO, DATAPAGAMENTO, [STATUS], IDALUNO)
	VALUES (@VALOR, @DATAVENCIMENTO, @DATAPAGAMENTO, @STATUS, @IDALUNO);

	PRINT 'Pagamento registrado com sucesso.';
END;