# MedCare Database

Projeto acadêmico de banco de dados desenvolvido para a Clínica MedCare, uma clínica médica de médio porte que precisava centralizar informações, reduzir erros em controles manuais e automatizar processos essenciais.

O projeto foi desenvolvido em SQL Server, utilizando conceitos de modelagem relacional, DDL, DML, constraints, chaves primárias, chaves estrangeiras e regras de negócio.

## Tecnologias utilizadas

- SQL Server
- SQL Server Management Studio
- T-SQL
- Git e GitHub

## Modelo Entidade-Relacionamento

Abaixo está o MER do projeto gerado no SQL Server Management Studio:

![MER MedCare](./mer-medcare.png)

## Entidades principais

As entidades identificadas inicialmente foram:

- Paciente
- Médico
- Especialidade
- Consulta
- Prontuário
- Exame
- Convênio
- Funcionário

## Tabelas extras criadas

Além das entidades principais, foram criadas tabelas auxiliares para representar corretamente os relacionamentos e regras do sistema.

### MedicoEspecialidade

Criada para resolver o relacionamento muitos-para-muitos entre médicos e especialidades.

Um médico pode atuar em mais de uma especialidade, e uma especialidade pode ter vários médicos.

Exemplo:

- Um médico pode atender Cardiologia e Clínica Geral
- A especialidade Clínica Geral pode ser atendida por vários médicos

Por isso, foi criada a tabela intermediária `MedicoEspecialidade`.

### Pagamentos

Criada para controlar o faturamento das consultas.

Apesar do requisito falar em faturamento, foi necessário separar os pagamentos em uma tabela própria, pois uma consulta pode ter mais de uma forma de pagamento.

Exemplo:

- Parte no cartão de crédito
- Parte no PIX
- Parte pelo convênio

Dessa forma, a relação entre Consulta e Pagamentos ficou como um para muitos.

## Regras de negócio implementadas até o momento

### CPF único para pacientes

A tabela `Paciente` utiliza `UNIQUE` no campo CPF para impedir o cadastro duplicado de pacientes.

### CRM único para médicos

A tabela `Medico` utiliza `UNIQUE` no campo CRM para impedir que dois médicos sejam cadastrados com o mesmo registro profissional.

### Nome único para especialidades

A tabela `Especialidade` utiliza `UNIQUE` no nome da especialidade para evitar duplicidade.

### Médico não pode ter duas consultas no mesmo horário

Na tabela `Consulta`, foi criada uma restrição `UNIQUE` composta entre `id_medico` e `data_hora`.

Isso impede que o mesmo médico seja agendado para duas consultas no mesmo horário.

### Status controlado para consultas

A tabela `Consulta` utiliza `CHECK` para permitir apenas os seguintes status:

- AGENDADA
- REALIZADA
- CANCELADA

### Uma consulta só pode ter um prontuário

A tabela `Prontuario` possui uma restrição `UNIQUE` no campo `id_consulta`.

Isso garante que uma consulta tenha no máximo um prontuário vinculado.

### Exames vinculados a consultas

A tabela `Exame` possui chave estrangeira para `Consulta`.

Uma consulta pode ter vários exames, por isso o campo `id_consulta` não é único na tabela de exames.

### Status controlado para pagamentos

A tabela `Pagamentos` utiliza `CHECK` para permitir apenas os seguintes status:

- PENDENTE
- PAGO
- CANCELADO
- ESTORNADO

### Forma de pagamento controlada

A tabela `Pagamentos` também utiliza `CHECK` para permitir apenas formas de pagamento válidas:

- CARTAO_CREDITO
- CARTAO_DEBITO
- PIX
- DINHEIRO
- CONVENIO

## Estrutura dos scripts

```text
01_create_tables.sql
04_insert_data.sql