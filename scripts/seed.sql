INSERT INTO Curso (idCurso, nome, cargaHoraria, valorMensal, status, dataCriacao)
VALUES
('Banco de Dados', 360, 850.00, 1, '2024-01-10'),
('Desenvolvimento Web', 400, 920.00, 1, '2024-02-15'),
('Redes de Computadores', 300, 780.00, 1, '2024-03-20');

INSERT INTO Professor (nome, especialidade, email, status, dataAdmissao)
VALUES
('Carlos Silva', 'Oracle Database', 'carlos@escola.com', 1, '2023-05-10'),
('Fernanda Souza', 'SQL Server', 'fernanda@escola.com', 1, '2022-08-20'),
('Ricardo Lima', 'Redes', 'ricardo@escola.com', 1, '2021-02-01');

INSERT INTO Aluno (nome, cpf, email, dataNascimento, status, dataCadastro)
VALUES
('Pedro Santos', '12345678901', 'pedro@email.com', '2000-05-10', 1, GETDATE()),
('Ana Oliveira', '98765432100', 'ana@email.com', '1999-11-21', 1, GETDATE()),
('Lucas Pereira', '45678912300', 'lucas@email.com', '2001-02-15', 1, GETDATE()),
('Juliana Martins', '32165498700', 'juliana@email.com', '2002-03-18', 1, GETDATE()),
('Marcos Almeida', '15975348600', 'marcos@email.com', '1998-07-09', 1, GETDATE()),
('Camila Rocha', '85274196300', 'camila@email.com', '2003-12-01', 1, GETDATE()),
('Bruno Costa', '74125896300', 'bruno@email.com', '1997-06-22', 1, GETDATE()),
('Larissa Gomes', '96385274100', 'larissa@email.com', '2001-04-11', 1, GETDATE()),
('Thiago Mendes', '14725836900', 'thiago@email.com', '1999-09-30', 1, GETDATE()),
('Patricia Lima', '25836914700', 'patricia@email.com', '2002-01-05', 1, GETDATE()),
('Gabriel Souza', '36914725800', 'gabriel@email.com', '1998-12-19', 1, GETDATE()),
('Renata Carvalho', '74196385200', 'renata@email.com', '2000-08-14', 1, GETDATE()),
('Felipe Andrade', '85296374100', 'felipe@email.com', '1997-03-02', 1, GETDATE()),
('Isabela Moraes', '15935748600', 'isabela@email.com', '2003-06-21', 1, GETDATE()),
('Rodrigo Nunes', '95175385200', 'rodrigo@email.com', '1999-10-10', 1, GETDATE());

INSERT INTO Responsavel (nome, telefone, email, idAluno)
VALUES
('Maria Santos', '13999999999', 'maria@email.com', 1),
('João Oliveira', '13988888888', 'joao@email.com', 2),
('Paula Martins', '13977777777', 'paula@email.com', 4),
('Roberto Almeida', '13966666666', 'roberto@email.com', 5),
('Sandra Rocha', '13955555555', 'sandra@email.com', 6),
('Claudia Gomes', '13944444444', 'claudia@email.com', 8),
('Marcos Mendes', '13933333333', 'marcosm@email.com', 9),
('Luciana Lima', '13922222222', 'luciana@email.com', 10),
('Paulo Souza', '13911111111', 'paulo@email.com', 11),
('Andrea Carvalho', '13900000000', 'andrea@email.com', 12),
('Robson Andrade', '13888888888', 'robson@email.com', 13),
('Vanessa Moraes', '13877777777', 'vanessa@email.com', 14);

INSERT INTO Matricula (dataMatricula, status, idAluno, idCurso)
VALUES
(GETDATE(), 1, 1, 1),
(GETDATE(), 1, 2, 2),
(GETDATE(), 1, 3, 1),
(GETDATE(), 1, 4, 1),
(GETDATE(), 1, 5, 2),
(GETDATE(), 1, 6, 3),
(GETDATE(), 1, 7, 1),
(GETDATE(), 1, 8, 1),
(GETDATE(), 1, 9, 2),
(GETDATE(), 1, 10, 1),
(GETDATE(), 1, 11, 3),
(GETDATE(), 1, 12, 2),
(GETDATE(), 1, 13, 1),
(GETDATE(), 1, 14, 3),
(GETDATE(), 1, 15, 2);

INSERT INTO Disciplina (nome, cargaHoraria, idCurso, idProfessor)
VALUES
('Modelagem de Dados', 60, 1, 1),
('T-SQL Avançado', 80, 1, 2),
('Infraestrutura de Redes', 70, 3, 3),
('Backup e Recovery', 60, 1, 1),
('PL/SQL', 80, 1, 1),
('JavaScript Avançado', 90, 2, 2),
('Segurança de Redes', 70, 3, 3);

INSERT INTO Pagamento (valor, dataVencimento, dataPagamento, status, idAluno)
VALUES
(850.00, '2025-02-10', '2025-02-08', 1, 1),
(920.00, '2025-02-10', NULL, 0, 2),
(850.00, '2025-03-10', '2025-03-09', 1, 4),
(920.00, '2025-03-10', NULL, 0, 5),
(780.00, '2025-03-10', '2025-03-10', 1, 6),
(850.00, '2025-03-10', NULL, 0, 7),
(850.00, '2025-04-10', '2025-04-09', 1, 8),
(920.00, '2025-04-10', NULL, 0, 9),
(850.00, '2025-04-10', '2025-04-10', 1, 10),
(920.00, '2025-04-10', NULL, 0, 11),
(780.00, '2025-04-10', '2025-04-08', 1, 12),
(850.00, '2025-04-10', NULL, 0, 13),
(920.00, '2025-05-10', NULL, 0, 2),
(850.00, '2025-05-10', '2025-05-09', 1, 4),
(780.00, '2025-05-10', NULL, 0, 6),
(850.00, '2025-05-10', '2025-05-10', 1, 7),
(920.00, '2025-05-10', NULL, 0, 5),
(850.00, '2025-05-10', '2025-05-08', 1, 1);

INSERT INTO Nota (nota, dataLancamento, idMatricula, idDisciplina)
VALUES
(8.5, GETDATE(), 1, 1),
(7.0, GETDATE(), 1, 2),
(9.2, GETDATE(), 2, 2),
(8.0, GETDATE(), 4, 1),
(9.5, GETDATE(), 4, 4),
(6.5, GETDATE(), 5, 6),
(7.8, GETDATE(), 6, 7),
(8.9, GETDATE(), 7, 5),
(7.5, GETDATE(), 1, 4),
(8.2, GETDATE(), 2, 2),
(6.8, GETDATE(), 3, 1),
(9.0, GETDATE(), 4, 5),
(5.9, GETDATE(), 5, 6),
(8.7, GETDATE(), 6, 7),
(7.3, GETDATE(), 7, 4),
(9.8, GETDATE(), 1, 5),
(6.2, GETDATE(), 2, 1),
(8.4, GETDATE(), 3, 2),
(7.7, GETDATE(), 4, 1),
(9.1, GETDATE(), 5, 6);
