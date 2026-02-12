# 🎓 Sistema de Gestão Acadêmica – SQL Server

## 📌 Sobre o Projeto

Este projeto consiste na modelagem e implementação de um banco de dados relacional para um sistema de gestão acadêmica.

A proposta é simular um ambiente real de administração de banco de dados, aplicando boas práticas de:

- Modelagem relacional
- Normalização
- Integridade referencial
- Controle de acesso
- Stored Procedures transacionais
- Organização e versionamento de scripts

O foco principal está na estruturação consistente do banco de dados, segurança e operações típicas de um sistema educacional.

---

## 🧠 Objetivo Técnico

Demonstrar conhecimento prático em:

- Criação de tabelas com chaves primárias e estrangeiras
- Definição adequada de tipos de dados
- Implementação de regras de integridade
- Uso de índices
- Criação de Views para consultas de negócio
- Desenvolvimento de Stored Procedures com controle transacional
- Aplicação de Roles e permissões seguindo o princípio do menor privilégio

---

## 🏗️ Modelagem

O banco é composto pelas seguintes entidades principais:

- Aluno
- Responsável
- Curso
- Disciplina
- Professor
- Matrícula
- Nota
- Pagamento

### Regras implementadas:

- Um aluno pode possuir múltiplas matrículas
- Cada matrícula está vinculada a um curso
- Notas são vinculadas à matrícula
- Disciplinas pertencem a um curso
- Disciplinas possuem professor responsável
- Pagamentos estão vinculados ao aluno

---

## 🔐 Segurança

O projeto implementa controle de acesso baseado em roles, separando responsabilidades como:

- Leitura
- Operacional
- Financeiro

O acesso às tabelas é restrito, priorizando utilização de:

- Views para consulta
- Stored Procedures para inserção e atualização

Seguindo o princípio do menor privilégio.

---

## ⚙️ Estrutura de Scripts

/modelagem
/scripts
01_tabelas.sql
02_indices.sql
03_views.sql
04_stored_procedures.sql
05_roles_permissoes.sql
06_carga_dados.sql
README.md

---

## 📊 Exemplos de Funcionalidades

- Cadastro de aluno
- Matrícula de aluno em curso
- Lançamento de notas
- Registro de pagamentos
- Consulta de inadimplência
- Consulta de boletim por matrícula

---

## 🚀 Tecnologias Utilizadas

- Microsoft SQL Server
- T-SQL
- Modelagem relacional

---

## 📈 Evoluções Futuras

Possíveis melhorias e extensões:

- Auditoria de alterações
- Histórico de status
- Implementação de triggers
- Estratégias de backup e restore
- Otimização de índices baseada em análise de execução

---

## 🎯 Considerações Finais

Este projeto foi desenvolvido com foco em organização, clareza estrutural e boas práticas aplicadas ao contexto de administração de banco de dados.

A intenção é demonstrar capacidade de estruturar, proteger e manter um banco de dados relacional de forma consistente e escalável.
