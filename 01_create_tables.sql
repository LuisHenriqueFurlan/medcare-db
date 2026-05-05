create database MedCareDB;
go

use medcareDB;
go

CREATE TABLE Convenio(
	id_convenio INT IDENTITY(1,1) PRIMARY KEY,
	nome VARCHAR(100) NOT NULL,
	percentual_cobertura DECIMAL(5,2),
	validade_contrato DATE,
	ativo BIT
);

CREATE TABLE Especialidade(
	id_especialidade INT IDENTITY(1,1) PRIMARY KEY,
	nome VARCHAR(100) NOT NULL
);

CREATE TABLE Medico(
	id_medico INT IDENTITY(1,1) PRIMARY KEY,
	crm VARCHAR(20) NOT NULL,
	nome_completo VARCHAR(100) NOT NULL,
	telefone VARCHAR(20),
	email VARCHAR(100),
	ativo BIT
);

CREATE TABLE Paciente(
	id_paciente INT IDENTITY(1,1) PRIMARY KEY,
	nome VARCHAR(100) NOT NULL,
	cpf VARCHAR(20) NOT NULL UNIQUE,
	data_nascimento DATE,
	telefone VARCHAR(20),
	email VARCHAR(100),
	endereco VARCHAR(100),
	id_convenio INT NULL,
	FOREIGN KEY (id_convenio) REFERENCES Convenio(id_convenio)
);

CREATE TABLE MedicoEspecialidade(
	id_medico INT NOT NULL,
	id_especialidade INT NOT NULL,
	PRIMARY KEY (id_medico, id_especialidade),
	FOREIGN KEY (id_medico) REFERENCES Medico(id_medico),
	FOREIGN KEY (id_especialidade) REFERENCES Especialidade(id_especialidade)
);

CREATE TABLE Consulta(
	id_consulta INT IDENTITY(1,1) PRIMARY KEY,
	id_paciente INT NOT NULL,
	id_medico INT NOT NULL,
	id_especialidade INT NOT NULL,
	data_hora DATETIME NOT NULL,
	status VARCHAR(20) NOT NULL,
	sala VARCHAR(20),
	valor DECIMAL(10,2) NOT NULL,
	FOREIGN KEY (id_paciente) REFERENCES Paciente(id_paciente),
	FOREIGN KEY (id_medico) REFERENCES Medico(id_medico),
	FOREIGN KEY (id_especialidade) REFERENCES Especialidade(id_especialidade),
	UNIQUE (id_medico, data_hora),
	CHECK (status IN ('AGENDADA', 'REALIZADA', 'CANCELADA'))
);

CREATE TABLE Prontuario(
	id_prontuario INT IDENTITY(1,1) PRIMARY KEY,
	id_consulta INT NOT NULL,
	data_registro DATE NOT NULL,
	queixa VARCHAR(100),
	diagnostico VARCHAR(100),
	prescricao VARCHAR(100),
	observacoes VARCHAR(100),
	FOREIGN KEY (id_consulta) REFERENCES Consulta(id_consulta),
	UNIQUE (id_consulta)
);

CREATE TABLE Exame(
	id_exame INT IDENTITY(1,1) PRIMARY KEY,
	id_consulta INT NOT NULL,
	tipo VARCHAR(50) NOT NULL,
	data_solicitacao DATE NOT NULL,
	data_resultado DATE,
	resultado VARCHAR(255),
	FOREIGN KEY (id_consulta) REFERENCES Consulta(id_consulta)
);

CREATE TABLE Pagamentos(
	id_pagamento INT IDENTITY(1,1) PRIMARY KEY,
	id_consulta INT NOT NULL,
	valor_original DECIMAL(10,2) NOT NULL,
	valor_pago DECIMAL(10,2) NOT NULL,
	status VARCHAR(20) NOT NULL,
	forma_pagamento VARCHAR(50) NOT NULL,
	data_pagamento DATE NOT NULL,
	CHECK (status IN ('PENDENTE', 'PAGO', 'CANCELADO', 'ESTORNADO')),
	CHECK (forma_pagamento IN ('CARTAO_CREDITO', 'CARTAO_DEBITO', 'PIX', 'DINHEIRO', 'CONVENIO')),
	FOREIGN KEY (id_consulta) REFERENCES Consulta(id_consulta)
);

CREATE TABLE Funcionario(
	id_funcionario INT IDENTITY(1,1) PRIMARY KEY,
	nome VARCHAR(100) NOT NULL,
	cpf VARCHAR(20) NOT NULL UNIQUE,
	telefone VARCHAR(20),
	email VARCHAR(100) UNIQUE,
	cargo VARCHAR(30) NOT NULL,
	ativo BIT NOT NULL DEFAULT 1,

	CHECK (cargo IN ('RECEPCIONISTA', 'FINANCEIRO', 'ADMINISTRADOR'))
);

