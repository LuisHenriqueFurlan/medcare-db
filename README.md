# MedCare Database

Projeto acadêmico de banco de dados desenvolvido para a Clínica MedCare, uma clínica médica de médio porte que precisava centralizar informações, reduzir erros em controles manuais e automatizar processos essenciais.

O projeto foi desenvolvido em SQL Server, utilizando conceitos de modelagem relacional, DDL, DML, constraints, chaves primárias, chaves estrangeiras, views, procedures e regras de negócio.

---

## Tecnologias utilizadas

- SQL Server
- SQL Server Management Studio (SSMS)
- T-SQL
- Git
- GitHub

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

Além das entidades principais, foram criadas tabelas auxiliares para representar corretamente os relacionamentos e regras de negócio.

### MedicoEspecialidade

Tabela criada para resolver o relacionamento muitos-para-muitos entre médicos e especialidades.

Um médico pode atuar em mais de uma especialidade, e uma especialidade pode possuir vários médicos.

Exemplo:

- Um médico pode atender Cardiologia e Clínica Geral
- Uma especialidade pode ser atendida por diversos médicos

---

### Pagamentos

Tabela criada para controlar o faturamento das consultas.

Foi modelada separadamente porque uma consulta pode possuir múltiplos pagamentos.

Exemplo:

- Parte paga no cartão
- Parte paga via PIX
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

- Médico não pode ter duas consultas no mesmo horário
- Status controlado com CHECK
- Valores monetários armazenados com DECIMAL
- Relacionamento com paciente, médico e especialidade

Status permitidos:

- AGENDADA
- REALIZADA
- CANCELADA

### Prontuário

- Cada consulta pode possuir apenas um prontuário

### Exames

- Um exame sempre pertence a uma consulta
- Uma consulta pode possuir vários exames

### Pagamentos

Status permitidos:

- PENDENTE
- PAGO
- CANCELADO
- ESTORNADO

Formas de pagamento permitidas:

- CARTAO_CREDITO
- CARTAO_DEBITO
- PIX
- DINHEIRO
- CONVENIO

---

## Views criadas

O projeto possui views para facilitar consultas e relatórios.

### vw_ConsultasDetalhadas

Retorna consultas realizadas contendo:

- paciente
- médico
- especialidade
- data
- sala
- valor

### vw_TotalConsultasMedicos

Quantidade total de consultas por médico.

### vw_FaturamentoMedicos

Faturamento total por médico.

### vw_FaturamentoEspecialidades

Faturamento total por especialidade.

### vw_ConsultasPorStatus

Quantidade de consultas agrupadas por status.

---

## Procedure criada

### sp_AgendarConsulta

Procedure responsável pelo agendamento de consultas.

Funcionalidades implementadas:

- Inserção automatizada da consulta
- Status inicial automático como AGENDADA
- Validação de conflito de horário do médico
- Mensagens de retorno para sucesso ou erro

---

## Estrutura dos scripts

```text
00_create_database.sql
01_create_tables.sql
03_queries_views.sql
04_insert_data.sql
05_procedures.sql

## Dump do banco de dados

O projeto possui um dump completo para recriar o banco em outro ambiente SQL Server.

Arquivo:

[medcare_dump1.sql](./medcare_dump1.sql)

Esse dump contém:

- Estrutura das tabelas
- Constraints
- Chaves primárias e estrangeiras
- Dados de teste
- Views
- Procedures

---

## Trigger implementada

### tr_FaturarConsulta

Trigger responsável por automatizar o faturamento após a realização de consultas.

Funcionamento:

1. Detecta alteração de status:

```text
AGENDADA → REALIZADA
```

2. Obtém o convênio do paciente

3. Obtém o percentual de cobertura

4. Calcula automaticamente o valor final:

```text
valor_final = valor_original - desconto
```

5. Gera automaticamente um registro na tabela Pagamentos

Campos gerados automaticamente:

- id_consulta
- valor_original
- valor_pago
- status
- forma_pagamento
- data_pagamento

Exemplo:

Consulta:

```text
Valor: R$150
Cobertura: 70%
```

Resultado:

```text
Convênio cobre: R$105
Paciente paga: R$45
```

---

## Dump do banco de dados

O projeto possui um backup completo:

[medcare_dump_final.sql](./medcare_dump_final.sql)

Contém:

- Tabelas
- Dados
- Constraints
- Views
- Procedures
- Trigger