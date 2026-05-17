# MedCare Database

Projeto acadêmico de banco de dados desenvolvido para a Clínica MedCare, uma clínica médica de médio porte que precisava centralizar informações, reduzir erros em controles manuais e automatizar processos essenciais. :contentReference[oaicite:0]{index=0}

O projeto foi desenvolvido em SQL Server utilizando conceitos de:

- Modelagem relacional
- DDL
- DML
- Constraints
- Chaves primárias
- Chaves estrangeiras
- Views
- Procedures
- Triggers
- Regras de negócio

---

## Tecnologias utilizadas

- SQL Server
- SQL Server Management Studio (SSMS)
- T-SQL
- Git
- GitHub
- DBeaver

---

## Modelo Entidade-Relacionamento

Abaixo está o MER do projeto gerado no SQL Server Management Studio.

![MER MedCare](./mer-medcare.png)

---

## Objetivo do projeto

A clínica MedCare utilizava planilhas e controles manuais para armazenar informações de pacientes, médicos, consultas e faturamento.

O objetivo do projeto foi desenvolver um banco de dados relacional capaz de:

- Centralizar informações
- Evitar redundância de dados
- Automatizar processos
- Garantir integridade relacional
- Facilitar consultas e relatórios gerenciais

---

## Entidades principais

As principais entidades modeladas foram:

- Paciente
- Médico
- Especialidade
- Consulta
- Prontuário
- Exame
- Convênio
- Funcionário
- Pagamentos

---

## Tabelas auxiliares criadas

Além das entidades principais, foram criadas tabelas auxiliares para representar corretamente relacionamentos e regras de negócio.

### MedicoEspecialidade

Tabela criada para resolver o relacionamento muitos-para-muitos entre médicos e especialidades.

Exemplo:

- Um médico pode atender Cardiologia e Clínica Geral
- Uma especialidade pode possuir vários médicos

---

### Pagamentos

Tabela criada para controlar o faturamento das consultas.

Foi modelada separadamente porque uma consulta pode possuir múltiplos pagamentos.

Exemplo:

- Parte paga via PIX
- Parte paga via cartão
- Parte coberta por convênio

---

## Regras de negócio implementadas

### Pacientes

- CPF único
- Convênio opcional
- Apenas um convênio por paciente

### Médicos

- CRM único
- Um médico pode possuir múltiplas especialidades

### Consultas

- Médico não pode possuir duas consultas no mesmo horário
- Status controlado por CHECK
- Valores monetários armazenados usando DECIMAL
- Relacionamento com paciente, médico e especialidade

Status permitidos:

```text
AGENDADA
REALIZADA
CANCELADA