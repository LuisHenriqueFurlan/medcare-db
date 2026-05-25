# MedCareDB - Sistema Hospitalar Integrado com Controle de Estoque

## Sobre o projeto

O MedCareDB é um sistema de gerenciamento hospitalar desenvolvido como projeto acadêmico de Banco de Dados. O objetivo do projeto foi simular processos reais de um ambiente hospitalar, utilizando conceitos de modelagem relacional, consultas SQL, procedures, views, triggers e integração entre sistemas.

Durante o desenvolvimento, foram implementadas funcionalidades para:

- cadastro de pacientes
- cadastro de médicos
- cadastro de especialidades
- gerenciamento de consultas
- gerenciamento de exames
- gerenciamento de prontuários
- controle de convênios
- faturamento automático
- geração de pagamentos
- integração com sistema externo de estoque hospitalar

---

# Tecnologias utilizadas

### Banco de Dados

- SQL Server (desenvolvimento inicial)
- MariaDB (conversão e integração)

### Ferramentas

- SQL Server Management Studio (SSMS)
- DBeaver

---

# Objetivo do sistema

O sistema foi desenvolvido para representar o fluxo de um hospital:

```text
Paciente
     ↓
Agendamento de consulta
     ↓
Consulta realizada
     ↓
Prontuário atualizado
     ↓
Pagamento gerado
     ↓
Materiais utilizados identificados
     ↓
Baixa automática no estoque
```

---

# Estrutura do projeto

```text
medcare-db/
│
├── dumps/
│   ├── medcare_dump_integrado.sql
│   └── db_estoque08_dump.sql
│
├── testes/
│   └── testes_integracao.sql
│
├── sql/
│   ├── 01_create_tables.sql
│   ├── 03_queries_views.sql
│   ├── 04_insert_data.sql
│   ├── 05_procedures.sql
│   └── 06_triggers.sql
│
├── imagens/
│   └── mer-medcare.png
│
└── README.md
```

---

# Modelo Entidade Relacionamento

O sistema foi modelado utilizando entidades hospitalares principais:

### Entidades principais

- Paciente
- Médico
- Especialidade
- Consulta
- Convênio
- Exame
- Prontuário
- Pagamentos
- Funcionário

### Entidades auxiliares

- MedicoEspecialidade
- ConsultaProduto

---

# Principais tabelas

## Paciente

Tabela responsável pelo armazenamento dos dados dos pacientes.

Campos:

- id_paciente
- nome
- CPF
- telefone
- email
- endereço
- id_convenio

Exemplo:

```sql
SELECT *
FROM Paciente;
```

---

## Médico

Tabela responsável pelos médicos cadastrados.

Campos:

- CRM
- nome
- telefone
- email
- ativo

---

## Consulta

Tabela responsável pelo gerenciamento das consultas.

Campos:

- paciente
- médico
- especialidade
- data/hora
- sala
- valor
- status

Status possíveis:

```text
AGENDADA
REALIZADA
CANCELADA
```

---

## Pagamentos

Tabela responsável pelo faturamento hospitalar.

Campos:

- valor_original
- valor_pago
- forma_pagamento
- status
- data_pagamento

---

# Regras de negócio implementadas

Foram implementadas regras para garantir integridade e funcionamento do sistema.

## Chaves primárias

Exemplo:

```sql
id_paciente INT PRIMARY KEY AUTO_INCREMENT
```

---

## Chaves estrangeiras

Exemplo:

```sql
FOREIGN KEY(id_paciente)
REFERENCES Paciente(id_paciente)
```

---

## Validação de consultas realizadas

Exemplo:

```sql
IF OLD.status <> 'REALIZADA'
AND NEW.status='REALIZADA'
```

Objetivo:

Evitar geração de pagamentos duplicados.

---

# Procedures implementadas

## sp_AgendarConsulta

Responsável por:

- inserir consultas
- validar informações
- definir status inicial

Exemplo:

```sql
CALL sp_AgendarConsulta(
1,
2,
1,
'2026-06-01 14:00',
'Sala 03',
150
);
```

---

# Views implementadas

## vw_ConsultasPorStatus

Mostra quantidade de consultas por status.

Exemplo:

```sql
SELECT *
FROM vw_ConsultasPorStatus;
```

---

## vw_FaturamentoEspecialidades

Calcula faturamento por especialidade.

Exemplo:

```sql
SELECT *
FROM vw_FaturamentoEspecialidades;
```

---

## vw_TotalConsultasMedicos

Mostra quantidade total de consultas por médico.

Exemplo:

```sql
SELECT *
FROM vw_TotalConsultasMedicos;
```

---

# Utilização de GROUP BY e HAVING

Exemplo:

```sql
SELECT
m.nome_completo,
COUNT(*) total_consultas

FROM Consulta c

JOIN Medico m
ON c.id_medico=m.id_medico

GROUP BY m.nome_completo

HAVING COUNT(*)>2;
```

Objetivo:

- agrupar registros
- realizar filtros sobre grupos

---

# Trigger de faturamento

Foi implementada uma trigger para geração automática de pagamentos.

Exemplo:

```sql
CREATE TRIGGER tr_FaturarConsulta
AFTER UPDATE ON Consulta
```

Funcionamento:

```text
Consulta muda para REALIZADA
↓
Pagamento criado automaticamente
```

---

# Integração entre sistemas

Foi realizada integração com o banco externo desenvolvido por outro grupo:

Banco integrado:

```text
db_estoque08
```

Objetivo:

Atualizar automaticamente o estoque após realização de consultas.

---

## Tabela intermediária criada

```sql
CREATE TABLE ConsultaProduto(

id_consulta INT,
id_produto INT,
quantidade INT,

PRIMARY KEY(id_consulta,id_produto)

);
```

Exemplo:

```sql
INSERT INTO ConsultaProduto
VALUES
(20,7,2),
(20,12,1),
(20,15,3);
```

---

# Fluxo completo da integração

```text
Consulta realizada
        ↓
Trigger tr_FaturarConsulta
        ↓
Pagamento gerado
        ↓
ConsultaProduto identifica materiais utilizados
        ↓
Registro enviado para saída de estoque
        ↓
Trigger do estoque dispara
        ↓
Estoque atualizado automaticamente
```

---

# Testes realizados

Arquivo:

```text
testes/testes_integracao.sql
```

Testes executados:

- criação automática de pagamentos
- geração automática de saída do estoque
- atualização de estoque
- integração entre sistemas
- validação das regras de negócio

---

# Como executar o projeto

## 1 Importar banco de estoque

Executar:

```text
db_estoque08_dump.sql
```

---

## 2 Importar banco principal

Executar:

```text
medcare_dump_integrado.sql
```

---

## 3 Executar testes

Executar:

```text
testes_integracao.sql
```

---

# Resultados alcançados

✔ Sistema hospitalar funcional

✔ Modelagem relacional

✔ Procedures

✔ Views

✔ Triggers

✔ Regras de negócio

✔ Faturamento automático

✔ Integração entre sistemas

✔ Controle automático de estoque

✔ Atualização automática de dados

---

