USE [master]
GO
/****** Objeto:  Database [MedCareDB]    Data do Script: 17/05/2026 15:11:49 ******/
CREATE DATABASE [MedCareDB]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'MedCareDB', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\MedCareDB.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'MedCareDB_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\MedCareDB_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [MedCareDB] SET COMPATIBILITY_LEVEL = 170
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [MedCareDB].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [MedCareDB] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [MedCareDB] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [MedCareDB] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [MedCareDB] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [MedCareDB] SET ARITHABORT OFF 
GO
ALTER DATABASE [MedCareDB] SET AUTO_CLOSE ON 
GO
ALTER DATABASE [MedCareDB] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [MedCareDB] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [MedCareDB] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [MedCareDB] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [MedCareDB] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [MedCareDB] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [MedCareDB] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [MedCareDB] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [MedCareDB] SET  ENABLE_BROKER 
GO
ALTER DATABASE [MedCareDB] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [MedCareDB] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [MedCareDB] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [MedCareDB] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [MedCareDB] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [MedCareDB] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [MedCareDB] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [MedCareDB] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [MedCareDB] SET  MULTI_USER 
GO
ALTER DATABASE [MedCareDB] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [MedCareDB] SET DB_CHAINING OFF 
GO
ALTER DATABASE [MedCareDB] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [MedCareDB] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [MedCareDB] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [MedCareDB] SET OPTIMIZED_LOCKING = OFF 
GO
ALTER DATABASE [MedCareDB] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [MedCareDB] SET QUERY_STORE = ON
GO
ALTER DATABASE [MedCareDB] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [MedCareDB]
GO
/****** Objeto:  Table [dbo].[Especialidade]    Data do Script: 17/05/2026 15:11:51 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Especialidade](
	[id_especialidade] [int] IDENTITY(1,1) NOT NULL,
	[nome] [varchar](100) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_especialidade] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[Medico]    Data do Script: 17/05/2026 15:11:51 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Medico](
	[id_medico] [int] IDENTITY(1,1) NOT NULL,
	[crm] [varchar](20) NOT NULL,
	[nome_completo] [varchar](100) NOT NULL,
	[telefone] [varchar](20) NULL,
	[email] [varchar](100) NULL,
	[ativo] [bit] NULL,
PRIMARY KEY CLUSTERED 
(
	[id_medico] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[Paciente]    Data do Script: 17/05/2026 15:11:51 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Paciente](
	[id_paciente] [int] IDENTITY(1,1) NOT NULL,
	[nome] [varchar](100) NOT NULL,
	[cpf] [varchar](20) NOT NULL,
	[data_nascimento] [date] NULL,
	[telefone] [varchar](20) NULL,
	[email] [varchar](100) NULL,
	[endereco] [varchar](100) NULL,
	[id_convenio] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[id_paciente] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[Consulta]    Data do Script: 17/05/2026 15:11:51 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Consulta](
	[id_consulta] [int] IDENTITY(1,1) NOT NULL,
	[id_paciente] [int] NOT NULL,
	[id_medico] [int] NOT NULL,
	[id_especialidade] [int] NOT NULL,
	[data_hora] [datetime] NOT NULL,
	[status] [varchar](20) NOT NULL,
	[sala] [varchar](20) NULL,
	[valor] [decimal](10, 2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_consulta] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  View [dbo].[vw_ConsultasDetalhadas]    Data do Script: 17/05/2026 15:11:51 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[vw_ConsultasDetalhadas] AS
SELECT 
	c.id_consulta,
	p.nome AS paciente,
	m.nome_completo AS medico,
	e.nome AS escepialidade,
	c.data_hora,
	c.status,
	c.sala,
	c.valor
FROM Consulta c
JOIN Paciente p
	ON c.id_paciente = p.id_paciente
JOIN Medico m
	ON c.id_medico = m.id_medico
JOIN Especialidade e
	ON c.id_especialidade = e.id_especialidade
WHERE c.status = 'REALIZADA'
GO
/****** Objeto:  View [dbo].[vw_TotalConsultasMedicos]    Data do Script: 17/05/2026 15:11:51 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[vw_TotalConsultasMedicos] AS
SELECT
	m.nome_completo AS medico,
	COUNT(*) AS total_consultas
FROM Consulta c
JOIN Medico m
	ON c.id_medico = m.id_medico
GROUP BY m.nome_completo
GO
/****** Objeto:  View [dbo].[vw_FaturamentoMedicos]    Data do Script: 17/05/2026 15:11:51 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[vw_FaturamentoMedicos] AS
SELECT
	m.nome_completo AS medico,
	SUM(c.valor) AS faturamento_total
FROM Consulta c
JOIN Medico m
	ON c.id_medico = m.id_medico
WHERE c.status = 'REALIZADA'
GROUP BY m.nome_completo
HAVING SUM(c.valor) > 300
GO
/****** Objeto:  View [dbo].[vw_FaturamentoEspecialidades]    Data do Script: 17/05/2026 15:11:51 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[vw_FaturamentoEspecialidades] AS
SELECT
	e.nome AS especialidade,
	SUM(c.valor) AS faturamento_total
FROM Consulta c
JOIN Especialidade e
	ON c.id_especialidade = e.id_especialidade
WHERE c.status = 'REALIZADA'
GROUP BY e.nome
GO
/****** Objeto:  View [dbo].[vw_ConsultasPorStatus]    Data do Script: 17/05/2026 15:11:51 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[vw_ConsultasPorStatus] AS
SELECT
	c.status,
	COUNT(*) AS total_consultas
FROM Consulta c
GROUP BY c.status
GO
/****** Objeto:  Table [dbo].[Convenio]    Data do Script: 17/05/2026 15:11:51 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Convenio](
	[id_convenio] [int] IDENTITY(1,1) NOT NULL,
	[nome] [varchar](100) NOT NULL,
	[percentual_cobertura] [decimal](5, 2) NULL,
	[validade_contrato] [date] NULL,
	[ativo] [bit] NULL,
PRIMARY KEY CLUSTERED 
(
	[id_convenio] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[Exame]    Data do Script: 17/05/2026 15:11:51 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Exame](
	[id_exame] [int] IDENTITY(1,1) NOT NULL,
	[id_consulta] [int] NOT NULL,
	[tipo] [varchar](50) NOT NULL,
	[data_solicitacao] [date] NOT NULL,
	[data_resultado] [date] NULL,
	[resultado] [varchar](255) NULL,
PRIMARY KEY CLUSTERED 
(
	[id_exame] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[Funcionario]    Data do Script: 17/05/2026 15:11:51 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Funcionario](
	[id_funcionario] [int] IDENTITY(1,1) NOT NULL,
	[nome] [varchar](100) NOT NULL,
	[cpf] [varchar](20) NOT NULL,
	[telefone] [varchar](20) NULL,
	[email] [varchar](100) NULL,
	[cargo] [varchar](30) NOT NULL,
	[ativo] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_funcionario] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[MedicoEspecialidade]    Data do Script: 17/05/2026 15:11:51 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MedicoEspecialidade](
	[id_medico] [int] NOT NULL,
	[id_especialidade] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_medico] ASC,
	[id_especialidade] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[Pagamentos]    Data do Script: 17/05/2026 15:11:51 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Pagamentos](
	[id_pagamento] [int] IDENTITY(1,1) NOT NULL,
	[id_consulta] [int] NOT NULL,
	[valor_original] [decimal](10, 2) NOT NULL,
	[valor_pago] [decimal](10, 2) NOT NULL,
	[status] [varchar](20) NOT NULL,
	[forma_pagamento] [varchar](50) NOT NULL,
	[data_pagamento] [date] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_pagamento] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[Prontuario]    Data do Script: 17/05/2026 15:11:51 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Prontuario](
	[id_prontuario] [int] IDENTITY(1,1) NOT NULL,
	[id_consulta] [int] NOT NULL,
	[data_registro] [date] NOT NULL,
	[queixa] [varchar](100) NULL,
	[diagnostico] [varchar](100) NULL,
	[prescricao] [varchar](100) NULL,
	[observacoes] [varchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[id_prontuario] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Consulta] ON 
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (17, 1, 1, 1, CAST(N'2025-06-10T09:00:00.000' AS DateTime), N'REALIZADA', N'Sala 1', CAST(200.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (18, 2, 1, 2, CAST(N'2025-06-10T10:00:00.000' AS DateTime), N'REALIZADA', N'Sala 1', CAST(150.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (19, 3, 2, 3, CAST(N'2025-06-10T09:00:00.000' AS DateTime), N'REALIZADA', N'Sala 2', CAST(180.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (20, 4, 3, 4, CAST(N'2025-06-10T11:00:00.000' AS DateTime), N'CANCELADA', N'Sala 3', CAST(220.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (21, 5, 4, 1, CAST(N'2025-06-10T12:00:00.000' AS DateTime), N'REALIZADA', N'Sala 2', CAST(160.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (22, 6, 5, 2, CAST(N'2025-06-11T08:00:00.000' AS DateTime), N'REALIZADA', N'Sala 1', CAST(150.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (23, 7, 1, 1, CAST(N'2025-06-11T09:00:00.000' AS DateTime), N'REALIZADA', N'Sala 1', CAST(200.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (24, 8, 2, 3, CAST(N'2025-06-11T10:00:00.000' AS DateTime), N'REALIZADA', N'Sala 2', CAST(180.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (25, 9, 3, 4, CAST(N'2025-06-11T11:00:00.000' AS DateTime), N'REALIZADA', N'Sala 3', CAST(220.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (26, 10, 4, 1, CAST(N'2025-06-11T12:00:00.000' AS DateTime), N'CANCELADA', N'Sala 2', CAST(160.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (27, 1, 5, 2, CAST(N'2025-06-12T08:00:00.000' AS DateTime), N'REALIZADA', N'Sala 1', CAST(150.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (28, 2, 1, 2, CAST(N'2025-06-12T09:00:00.000' AS DateTime), N'AGENDADA', N'Sala 1', CAST(150.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (29, 3, 2, 3, CAST(N'2025-06-12T10:00:00.000' AS DateTime), N'REALIZADA', N'Sala 2', CAST(180.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (30, 4, 3, 4, CAST(N'2025-06-12T11:00:00.000' AS DateTime), N'REALIZADA', N'Sala 3', CAST(220.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (31, 5, 4, 1, CAST(N'2025-06-12T12:00:00.000' AS DateTime), N'AGENDADA', N'Sala 2', CAST(160.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (32, 6, 5, 2, CAST(N'2025-06-13T08:00:00.000' AS DateTime), N'CANCELADA', N'Sala 1', CAST(150.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (33, 7, 1, 1, CAST(N'2025-06-13T09:00:00.000' AS DateTime), N'REALIZADA', N'Sala 1', CAST(200.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (34, 8, 2, 3, CAST(N'2025-06-13T10:00:00.000' AS DateTime), N'AGENDADA', N'Sala 2', CAST(180.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (35, 9, 3, 4, CAST(N'2025-06-13T11:00:00.000' AS DateTime), N'REALIZADA', N'Sala 3', CAST(220.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (36, 10, 4, 1, CAST(N'2025-06-13T12:00:00.000' AS DateTime), N'REALIZADA', N'Sala 2', CAST(160.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Consulta] ([id_consulta], [id_paciente], [id_medico], [id_especialidade], [data_hora], [status], [sala], [valor]) VALUES (37, 1, 1, 1, CAST(N'2025-06-20T10:00:00.000' AS DateTime), N'AGENDADA', N'Sala 1', CAST(200.00 AS Decimal(10, 2)))
GO
SET IDENTITY_INSERT [dbo].[Consulta] OFF
GO
SET IDENTITY_INSERT [dbo].[Convenio] ON 
GO
INSERT [dbo].[Convenio] ([id_convenio], [nome], [percentual_cobertura], [validade_contrato], [ativo]) VALUES (1, N'Unimed', CAST(80.00 AS Decimal(5, 2)), CAST(N'2026-12-31' AS Date), 1)
GO
INSERT [dbo].[Convenio] ([id_convenio], [nome], [percentual_cobertura], [validade_contrato], [ativo]) VALUES (2, N'Amil', CAST(70.00 AS Decimal(5, 2)), CAST(N'2025-08-15' AS Date), 1)
GO
INSERT [dbo].[Convenio] ([id_convenio], [nome], [percentual_cobertura], [validade_contrato], [ativo]) VALUES (3, N'SulAmerica', CAST(90.00 AS Decimal(5, 2)), CAST(N'2027-03-20' AS Date), 1)
GO
SET IDENTITY_INSERT [dbo].[Convenio] OFF
GO
SET IDENTITY_INSERT [dbo].[Especialidade] ON 
GO
INSERT [dbo].[Especialidade] ([id_especialidade], [nome]) VALUES (1, N'Cardiologia')
GO
INSERT [dbo].[Especialidade] ([id_especialidade], [nome]) VALUES (2, N'Clinica Geral')
GO
INSERT [dbo].[Especialidade] ([id_especialidade], [nome]) VALUES (3, N'Ortopedia')
GO
INSERT [dbo].[Especialidade] ([id_especialidade], [nome]) VALUES (4, N'Dermatologia')
GO
SET IDENTITY_INSERT [dbo].[Especialidade] OFF
GO
SET IDENTITY_INSERT [dbo].[Medico] ON 
GO
INSERT [dbo].[Medico] ([id_medico], [crm], [nome_completo], [telefone], [email], [ativo]) VALUES (1, N'CRM12345', N'Dr. João Silva', N'11987654321', N'joao.silva@medcare.com', 1)
GO
INSERT [dbo].[Medico] ([id_medico], [crm], [nome_completo], [telefone], [email], [ativo]) VALUES (2, N'CRM23456', N'Dra. Ana Souza', N'11976543210', N'ana.souza@medcare.com', 1)
GO
INSERT [dbo].[Medico] ([id_medico], [crm], [nome_completo], [telefone], [email], [ativo]) VALUES (3, N'CRM34567', N'Dr. Carlos Lima', N'11965432109', N'carlos.lima@medcare.com', 1)
GO
INSERT [dbo].[Medico] ([id_medico], [crm], [nome_completo], [telefone], [email], [ativo]) VALUES (4, N'CRM45678', N'Dra. Fernanda Rocha', N'11954321098', N'fernanda.rocha@medcare.com', 1)
GO
INSERT [dbo].[Medico] ([id_medico], [crm], [nome_completo], [telefone], [email], [ativo]) VALUES (5, N'CRM56789', N'Dr. Pedro Alves', N'11943210987', N'pedro.alves@medcare.com', 1)
GO
SET IDENTITY_INSERT [dbo].[Medico] OFF
GO
INSERT [dbo].[MedicoEspecialidade] ([id_medico], [id_especialidade]) VALUES (1, 1)
GO
INSERT [dbo].[MedicoEspecialidade] ([id_medico], [id_especialidade]) VALUES (1, 2)
GO
INSERT [dbo].[MedicoEspecialidade] ([id_medico], [id_especialidade]) VALUES (2, 2)
GO
INSERT [dbo].[MedicoEspecialidade] ([id_medico], [id_especialidade]) VALUES (2, 3)
GO
INSERT [dbo].[MedicoEspecialidade] ([id_medico], [id_especialidade]) VALUES (3, 2)
GO
INSERT [dbo].[MedicoEspecialidade] ([id_medico], [id_especialidade]) VALUES (3, 4)
GO
INSERT [dbo].[MedicoEspecialidade] ([id_medico], [id_especialidade]) VALUES (4, 1)
GO
INSERT [dbo].[MedicoEspecialidade] ([id_medico], [id_especialidade]) VALUES (4, 4)
GO
INSERT [dbo].[MedicoEspecialidade] ([id_medico], [id_especialidade]) VALUES (5, 2)
GO
SET IDENTITY_INSERT [dbo].[Paciente] ON 
GO
INSERT [dbo].[Paciente] ([id_paciente], [nome], [cpf], [data_nascimento], [telefone], [email], [endereco], [id_convenio]) VALUES (1, N'Luis Henrique', N'12345678901', CAST(N'2005-03-15' AS Date), N'11999990001', N'luis@gmail.com', N'Rua A, 123', 1)
GO
INSERT [dbo].[Paciente] ([id_paciente], [nome], [cpf], [data_nascimento], [telefone], [email], [endereco], [id_convenio]) VALUES (2, N'Ana Clara', N'12345678902', CAST(N'1998-07-22' AS Date), N'11999990002', N'ana@gmail.com', N'Rua B, 456', 2)
GO
INSERT [dbo].[Paciente] ([id_paciente], [nome], [cpf], [data_nascimento], [telefone], [email], [endereco], [id_convenio]) VALUES (3, N'Carlos Eduardo', N'12345678903', CAST(N'1985-11-10' AS Date), N'11999990003', N'carlos@gmail.com', N'Rua C, 789', 3)
GO
INSERT [dbo].[Paciente] ([id_paciente], [nome], [cpf], [data_nascimento], [telefone], [email], [endereco], [id_convenio]) VALUES (4, N'Fernanda Lima', N'12345678904', CAST(N'1992-01-05' AS Date), N'11999990004', N'fernanda@gmail.com', N'Rua D, 321', NULL)
GO
INSERT [dbo].[Paciente] ([id_paciente], [nome], [cpf], [data_nascimento], [telefone], [email], [endereco], [id_convenio]) VALUES (5, N'Pedro Souza', N'12345678905', CAST(N'2000-09-18' AS Date), N'11999990005', N'pedro@gmail.com', N'Rua E, 654', 1)
GO
INSERT [dbo].[Paciente] ([id_paciente], [nome], [cpf], [data_nascimento], [telefone], [email], [endereco], [id_convenio]) VALUES (6, N'Juliana Rocha', N'12345678906', CAST(N'1995-04-30' AS Date), N'11999990006', N'juliana@gmail.com', N'Rua F, 987', 2)
GO
INSERT [dbo].[Paciente] ([id_paciente], [nome], [cpf], [data_nascimento], [telefone], [email], [endereco], [id_convenio]) VALUES (7, N'Marcos Silva', N'12345678907', CAST(N'1988-12-12' AS Date), N'11999990007', N'marcos@gmail.com', N'Rua G, 147', NULL)
GO
INSERT [dbo].[Paciente] ([id_paciente], [nome], [cpf], [data_nascimento], [telefone], [email], [endereco], [id_convenio]) VALUES (8, N'Camila Alves', N'12345678908', CAST(N'1999-06-25' AS Date), N'11999990008', N'camila@gmail.com', N'Rua H, 258', 3)
GO
INSERT [dbo].[Paciente] ([id_paciente], [nome], [cpf], [data_nascimento], [telefone], [email], [endereco], [id_convenio]) VALUES (9, N'Rafael Costa', N'12345678909', CAST(N'1983-02-14' AS Date), N'11999990009', N'rafael@gmail.com', N'Rua I, 369', NULL)
GO
INSERT [dbo].[Paciente] ([id_paciente], [nome], [cpf], [data_nascimento], [telefone], [email], [endereco], [id_convenio]) VALUES (10, N'Beatriz Santos', N'12345678910', CAST(N'2001-10-08' AS Date), N'11999990010', N'beatriz@gmail.com', N'Rua J, 159', 1)
GO
SET IDENTITY_INSERT [dbo].[Paciente] OFF
GO
SET IDENTITY_INSERT [dbo].[Pagamentos] ON 
GO
INSERT [dbo].[Pagamentos] ([id_pagamento], [id_consulta], [valor_original], [valor_pago], [status], [forma_pagamento], [data_pagamento]) VALUES (1, 22, CAST(150.00 AS Decimal(10, 2)), CAST(45.00 AS Decimal(10, 2)), N'PENDENTE', N'CONVENIO', CAST(N'2026-05-17' AS Date))
GO
SET IDENTITY_INSERT [dbo].[Pagamentos] OFF
GO
/****** Objeto:  Index [UQ__Consulta__2F5347DA04ECF81F]    Data do Script: 17/05/2026 15:11:51 ******/
ALTER TABLE [dbo].[Consulta] ADD UNIQUE NONCLUSTERED 
(
	[id_medico] ASC,
	[data_hora] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Objeto:  Index [UQ__Funciona__AB6E6164018ED89B]    Data do Script: 17/05/2026 15:11:51 ******/
ALTER TABLE [dbo].[Funcionario] ADD UNIQUE NONCLUSTERED 
(
	[email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Objeto:  Index [UQ__Funciona__D836E71F82D12710]    Data do Script: 17/05/2026 15:11:51 ******/
ALTER TABLE [dbo].[Funcionario] ADD UNIQUE NONCLUSTERED 
(
	[cpf] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Objeto:  Index [UQ__Paciente__D836E71F90E440B0]    Data do Script: 17/05/2026 15:11:51 ******/
ALTER TABLE [dbo].[Paciente] ADD UNIQUE NONCLUSTERED 
(
	[cpf] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Objeto:  Index [UQ__Prontuar__6F53588A78747274]    Data do Script: 17/05/2026 15:11:51 ******/
ALTER TABLE [dbo].[Prontuario] ADD UNIQUE NONCLUSTERED 
(
	[id_consulta] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Funcionario] ADD  DEFAULT ((1)) FOR [ativo]
GO
ALTER TABLE [dbo].[Consulta]  WITH CHECK ADD FOREIGN KEY([id_especialidade])
REFERENCES [dbo].[Especialidade] ([id_especialidade])
GO
ALTER TABLE [dbo].[Consulta]  WITH CHECK ADD FOREIGN KEY([id_medico])
REFERENCES [dbo].[Medico] ([id_medico])
GO
ALTER TABLE [dbo].[Consulta]  WITH CHECK ADD FOREIGN KEY([id_paciente])
REFERENCES [dbo].[Paciente] ([id_paciente])
GO
ALTER TABLE [dbo].[Exame]  WITH CHECK ADD FOREIGN KEY([id_consulta])
REFERENCES [dbo].[Consulta] ([id_consulta])
GO
ALTER TABLE [dbo].[MedicoEspecialidade]  WITH CHECK ADD FOREIGN KEY([id_especialidade])
REFERENCES [dbo].[Especialidade] ([id_especialidade])
GO
ALTER TABLE [dbo].[MedicoEspecialidade]  WITH CHECK ADD FOREIGN KEY([id_medico])
REFERENCES [dbo].[Medico] ([id_medico])
GO
ALTER TABLE [dbo].[Paciente]  WITH CHECK ADD FOREIGN KEY([id_convenio])
REFERENCES [dbo].[Convenio] ([id_convenio])
GO
ALTER TABLE [dbo].[Pagamentos]  WITH CHECK ADD FOREIGN KEY([id_consulta])
REFERENCES [dbo].[Consulta] ([id_consulta])
GO
ALTER TABLE [dbo].[Prontuario]  WITH CHECK ADD FOREIGN KEY([id_consulta])
REFERENCES [dbo].[Consulta] ([id_consulta])
GO
ALTER TABLE [dbo].[Consulta]  WITH CHECK ADD CHECK  (([status]='CANCELADA' OR [status]='REALIZADA' OR [status]='AGENDADA'))
GO
ALTER TABLE [dbo].[Funcionario]  WITH CHECK ADD CHECK  (([cargo]='ADMINISTRADOR' OR [cargo]='FINANCEIRO' OR [cargo]='RECEPCIONISTA'))
GO
ALTER TABLE [dbo].[Pagamentos]  WITH CHECK ADD CHECK  (([forma_pagamento]='CONVENIO' OR [forma_pagamento]='DINHEIRO' OR [forma_pagamento]='PIX' OR [forma_pagamento]='CARTAO_DEBITO' OR [forma_pagamento]='CARTAO_CREDITO'))
GO
ALTER TABLE [dbo].[Pagamentos]  WITH CHECK ADD CHECK  (([status]='ESTORNADO' OR [status]='CANCELADO' OR [status]='PAGO' OR [status]='PENDENTE'))
GO
/****** Objeto:  StoredProcedure [dbo].[sp_AgendarConsulta]    Data do Script: 17/05/2026 15:11:51 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE  PROCEDURE [dbo].[sp_AgendarConsulta]
	@id_paciente INT,
	@id_medico INT,
	@id_especialidade INT,
	@data_hora DATETIME,
	@sala VARCHAR(20),
	@valor DECIMAL(10,2)
AS
BEGIN

	IF EXISTS (
		SELECT 1
		FROM Consulta
		WHERE id_medico = @id_medico
		AND data_hora = @data_hora
	)
	BEGIN
		PRINT 'Medico ja possui consulta neste horario';
	END

	ELSE
	BEGIN

		INSERT INTO Consulta(
			id_paciente,
			id_medico,
			id_especialidade,
			data_hora,
			status,
			sala,
			valor
		)
		VALUES(
			@id_paciente,
			@id_medico,
			@id_especialidade,
			@data_hora,
			'AGENDADA',
			@sala,
			@valor
		);

		PRINT 'Consulta agendada com sucesso';

	END

END;
GO
/****** Objeto:  Trigger [dbo].[tr_FaturarConsulta]    Data do Script: 17/05/2026 15:11:51 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[tr_FaturarConsulta]
ON [dbo].[Consulta]
AFTER UPDATE
AS
BEGIN

	IF EXISTS (
		SELECT 1
		FROM INSERTED i
		JOIN DELETED d
			ON i.id_consulta = d.id_consulta
		WHERE d.status <> 'REALIZADA'
		AND i.status = 'REALIZADA'
	)
	BEGIN

		INSERT INTO Pagamentos(
			id_consulta,
			valor_original,
			valor_pago,
			status,
			forma_pagamento,
			data_pagamento
		)

		SELECT
			i.id_consulta,
			i.valor,

			i.valor - (
				i.valor * (c.percentual_cobertura / 100)
			),

			'PENDENTE',
			'CONVENIO',
			GETDATE()

		FROM INSERTED i
		JOIN Paciente p
			ON i.id_paciente = p.id_paciente
		JOIN Convenio c
			ON p.id_convenio = c.id_convenio;

	END

END;
GO
ALTER TABLE [dbo].[Consulta] ENABLE TRIGGER [tr_FaturarConsulta]
GO
USE [master]
GO
ALTER DATABASE [MedCareDB] SET  READ_WRITE 
GO
