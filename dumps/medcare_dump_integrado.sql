/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.7.2-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: medcaredb
-- ------------------------------------------------------
-- Server version	12.0.2-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `consulta`
--

DROP TABLE IF EXISTS `consulta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `consulta` (
  `id_consulta` int(11) NOT NULL AUTO_INCREMENT,
  `id_paciente` int(11) NOT NULL,
  `id_medico` int(11) NOT NULL,
  `id_especialidade` int(11) NOT NULL,
  `data_hora` datetime NOT NULL,
  `status` varchar(20) NOT NULL,
  `sala` varchar(20) DEFAULT NULL,
  `valor` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_consulta`),
  UNIQUE KEY `UQ_Consulta_medico_horario` (`id_medico`,`data_hora`),
  KEY `FK_Consulta_Paciente` (`id_paciente`),
  KEY `FK_Consulta_Especialidade` (`id_especialidade`),
  CONSTRAINT `FK_Consulta_Especialidade` FOREIGN KEY (`id_especialidade`) REFERENCES `especialidade` (`id_especialidade`),
  CONSTRAINT `FK_Consulta_Medico` FOREIGN KEY (`id_medico`) REFERENCES `medico` (`id_medico`),
  CONSTRAINT `FK_Consulta_Paciente` FOREIGN KEY (`id_paciente`) REFERENCES `paciente` (`id_paciente`),
  CONSTRAINT `CHK_Consulta_status` CHECK (`status` in ('AGENDADA','REALIZADA','CANCELADA'))
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `consulta`
--

LOCK TABLES `consulta` WRITE;
/*!40000 ALTER TABLE `consulta` DISABLE KEYS */;
INSERT INTO `consulta` VALUES
(17,1,1,1,'2025-06-10 09:00:00','REALIZADA','Sala 1',200.00),
(18,2,1,2,'2025-06-10 10:00:00','REALIZADA','Sala 1',150.00),
(19,3,2,3,'2025-06-10 09:00:00','REALIZADA','Sala 2',180.00),
(20,4,3,4,'2025-06-10 11:00:00','REALIZADA','Sala 3',220.00),
(21,5,4,1,'2025-06-10 12:00:00','REALIZADA','Sala 2',160.00),
(22,6,5,2,'2025-06-11 08:00:00','REALIZADA','Sala 1',150.00),
(23,7,1,1,'2025-06-11 09:00:00','REALIZADA','Sala 1',200.00),
(24,8,2,3,'2025-06-11 10:00:00','REALIZADA','Sala 2',180.00),
(25,9,3,4,'2025-06-11 11:00:00','REALIZADA','Sala 3',220.00),
(26,10,4,1,'2025-06-11 12:00:00','CANCELADA','Sala 2',160.00),
(27,1,5,2,'2025-06-12 08:00:00','REALIZADA','Sala 1',150.00),
(28,2,1,2,'2025-06-12 09:00:00','AGENDADA','Sala 1',150.00),
(29,3,2,3,'2025-06-12 10:00:00','REALIZADA','Sala 2',180.00),
(30,4,3,4,'2025-06-12 11:00:00','REALIZADA','Sala 3',220.00),
(31,5,4,1,'2025-06-12 12:00:00','AGENDADA','Sala 2',160.00),
(32,6,5,2,'2025-06-13 08:00:00','CANCELADA','Sala 1',150.00),
(33,7,1,1,'2025-06-13 09:00:00','REALIZADA','Sala 1',200.00),
(34,8,2,3,'2025-06-13 10:00:00','AGENDADA','Sala 2',180.00),
(35,9,3,4,'2025-06-13 11:00:00','REALIZADA','Sala 3',220.00),
(36,10,4,1,'2025-06-13 12:00:00','REALIZADA','Sala 2',160.00),
(37,1,1,1,'2025-06-20 10:00:00','REALIZADA','Sala 1',200.00),
(38,1,2,2,'2026-06-20 14:00:00','AGENDADA','Sala 10',180.00);
/*!40000 ALTER TABLE `consulta` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER tr_FaturarConsulta
AFTER UPDATE ON Consulta
FOR EACH ROW
BEGIN

    DECLARE cobertura DECIMAL(5,2) DEFAULT 0;

    IF OLD.status <> 'REALIZADA'
       AND NEW.status='REALIZADA'
    THEN

        SELECT COALESCE(c.percentual_cobertura,0)
        INTO cobertura

        FROM Paciente p
        LEFT JOIN Convenio c
        ON p.id_convenio=c.id_convenio

        WHERE p.id_paciente=NEW.id_paciente;


        INSERT INTO Pagamentos(
            id_consulta,
            valor_original,
            valor_pago,
            status,
            forma_pagamento,
            data_pagamento
        )

        VALUES(
            NEW.id_consulta,
            NEW.valor,
            NEW.valor-(NEW.valor*(cobertura/100)),
            'PENDENTE',
            'CONVENIO',
            CURDATE()
        );


        INSERT INTO db_estoque08.saida_estoque(
            data_saida,
            quantidade,
            motivo,
            id_produto,
            id_lote
        )

        SELECT
            CURDATE(),
            cp.quantidade,
            'Consulta',
            cp.id_produto,

            (
                SELECT l.id_lote
                FROM db_estoque08.lotes l
                WHERE l.id_produto=cp.id_produto
                LIMIT 1
            )

        FROM ConsultaProduto cp
        WHERE cp.id_consulta=NEW.id_consulta;

    END IF;

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `consultaproduto`
--

DROP TABLE IF EXISTS `consultaproduto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `consultaproduto` (
  `id_consulta` int(11) NOT NULL,
  `id_produto` int(11) NOT NULL,
  `quantidade` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_consulta`,`id_produto`),
  CONSTRAINT `consultaproduto_ibfk_1` FOREIGN KEY (`id_consulta`) REFERENCES `consulta` (`id_consulta`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `consultaproduto`
--

LOCK TABLES `consultaproduto` WRITE;
/*!40000 ALTER TABLE `consultaproduto` DISABLE KEYS */;
INSERT INTO `consultaproduto` VALUES
(20,7,2),
(20,12,1),
(20,15,3);
/*!40000 ALTER TABLE `consultaproduto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `convenio`
--

DROP TABLE IF EXISTS `convenio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `convenio` (
  `id_convenio` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `percentual_cobertura` decimal(5,2) DEFAULT NULL,
  `validade_contrato` date DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id_convenio`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `convenio`
--

LOCK TABLES `convenio` WRITE;
/*!40000 ALTER TABLE `convenio` DISABLE KEYS */;
INSERT INTO `convenio` VALUES
(1,'Unimed',80.00,'2026-12-31',1),
(2,'Amil',70.00,'2025-08-15',1),
(3,'SulAmerica',90.00,'2027-03-20',1);
/*!40000 ALTER TABLE `convenio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `especialidade`
--

DROP TABLE IF EXISTS `especialidade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `especialidade` (
  `id_especialidade` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  PRIMARY KEY (`id_especialidade`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `especialidade`
--

LOCK TABLES `especialidade` WRITE;
/*!40000 ALTER TABLE `especialidade` DISABLE KEYS */;
INSERT INTO `especialidade` VALUES
(1,'Cardiologia'),
(2,'Clinica Geral'),
(3,'Ortopedia'),
(4,'Dermatologia');
/*!40000 ALTER TABLE `especialidade` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exame`
--

DROP TABLE IF EXISTS `exame`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `exame` (
  `id_exame` int(11) NOT NULL AUTO_INCREMENT,
  `id_consulta` int(11) NOT NULL,
  `tipo` varchar(50) NOT NULL,
  `data_solicitacao` date NOT NULL,
  `data_resultado` date DEFAULT NULL,
  `resultado` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_exame`),
  KEY `FK_Exame_Consulta` (`id_consulta`),
  CONSTRAINT `FK_Exame_Consulta` FOREIGN KEY (`id_consulta`) REFERENCES `consulta` (`id_consulta`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exame`
--

LOCK TABLES `exame` WRITE;
/*!40000 ALTER TABLE `exame` DISABLE KEYS */;
/*!40000 ALTER TABLE `exame` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `funcionario`
--

DROP TABLE IF EXISTS `funcionario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `funcionario` (
  `id_funcionario` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `cpf` varchar(20) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `cargo` varchar(30) NOT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id_funcionario`),
  UNIQUE KEY `UQ_Funcionario_cpf` (`cpf`),
  UNIQUE KEY `UQ_Funcionario_email` (`email`),
  CONSTRAINT `CHK_Funcionario_cargo` CHECK (`cargo` in ('ADMINISTRADOR','FINANCEIRO','RECEPCIONISTA'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `funcionario`
--

LOCK TABLES `funcionario` WRITE;
/*!40000 ALTER TABLE `funcionario` DISABLE KEYS */;
/*!40000 ALTER TABLE `funcionario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medico`
--

DROP TABLE IF EXISTS `medico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `medico` (
  `id_medico` int(11) NOT NULL AUTO_INCREMENT,
  `crm` varchar(20) NOT NULL,
  `nome_completo` varchar(100) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id_medico`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medico`
--

LOCK TABLES `medico` WRITE;
/*!40000 ALTER TABLE `medico` DISABLE KEYS */;
INSERT INTO `medico` VALUES
(1,'CRM12345','Dr. João Silva','11987654321','joao.silva@medcare.com',1),
(2,'CRM23456','Dra. Ana Souza','11976543210','ana.souza@medcare.com',1),
(3,'CRM34567','Dr. Carlos Lima','11965432109','carlos.lima@medcare.com',1),
(4,'CRM45678','Dra. Fernanda Rocha','11954321098','fernanda.rocha@medcare.com',1),
(5,'CRM56789','Dr. Pedro Alves','11943210987','pedro.alves@medcare.com',1);
/*!40000 ALTER TABLE `medico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medicoespecialidade`
--

DROP TABLE IF EXISTS `medicoespecialidade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `medicoespecialidade` (
  `id_medico` int(11) NOT NULL,
  `id_especialidade` int(11) NOT NULL,
  PRIMARY KEY (`id_medico`,`id_especialidade`),
  KEY `FK_MedEsp_Especialidade` (`id_especialidade`),
  CONSTRAINT `FK_MedEsp_Especialidade` FOREIGN KEY (`id_especialidade`) REFERENCES `especialidade` (`id_especialidade`),
  CONSTRAINT `FK_MedEsp_Medico` FOREIGN KEY (`id_medico`) REFERENCES `medico` (`id_medico`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medicoespecialidade`
--

LOCK TABLES `medicoespecialidade` WRITE;
/*!40000 ALTER TABLE `medicoespecialidade` DISABLE KEYS */;
INSERT INTO `medicoespecialidade` VALUES
(1,1),
(4,1),
(1,2),
(2,2),
(3,2),
(5,2),
(2,3),
(3,4),
(4,4);
/*!40000 ALTER TABLE `medicoespecialidade` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `paciente`
--

DROP TABLE IF EXISTS `paciente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `paciente` (
  `id_paciente` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `cpf` varchar(20) NOT NULL,
  `data_nascimento` date DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `endereco` varchar(100) DEFAULT NULL,
  `id_convenio` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_paciente`),
  UNIQUE KEY `UQ_Paciente_cpf` (`cpf`),
  KEY `FK_Paciente_Convenio` (`id_convenio`),
  CONSTRAINT `FK_Paciente_Convenio` FOREIGN KEY (`id_convenio`) REFERENCES `convenio` (`id_convenio`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `paciente`
--

LOCK TABLES `paciente` WRITE;
/*!40000 ALTER TABLE `paciente` DISABLE KEYS */;
INSERT INTO `paciente` VALUES
(1,'Luis Henrique','12345678901','2005-03-15','11999990001','luis@gmail.com','Rua A, 123',1),
(2,'Ana Clara','12345678902','1998-07-22','11999990002','ana@gmail.com','Rua B, 456',2),
(3,'Carlos Eduardo','12345678903','1985-11-10','11999990003','carlos@gmail.com','Rua C, 789',3),
(4,'Fernanda Lima','12345678904','1992-01-05','11999990004','fernanda@gmail.com','Rua D, 321',NULL),
(5,'Pedro Souza','12345678905','2000-09-18','11999990005','pedro@gmail.com','Rua E, 654',1),
(6,'Juliana Rocha','12345678906','1995-04-30','11999990006','juliana@gmail.com','Rua F, 987',2),
(7,'Marcos Silva','12345678907','1988-12-12','11999990007','marcos@gmail.com','Rua G, 147',NULL),
(8,'Camila Alves','12345678908','1999-06-25','11999990008','camila@gmail.com','Rua H, 258',3),
(9,'Rafael Costa','12345678909','1983-02-14','11999990009','rafael@gmail.com','Rua I, 369',NULL),
(10,'Beatriz Santos','12345678910','2001-10-08','11999990010','beatriz@gmail.com','Rua J, 159',1);
/*!40000 ALTER TABLE `paciente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pagamentos`
--

DROP TABLE IF EXISTS `pagamentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pagamentos` (
  `id_pagamento` int(11) NOT NULL AUTO_INCREMENT,
  `id_consulta` int(11) NOT NULL,
  `valor_original` decimal(10,2) NOT NULL,
  `valor_pago` decimal(10,2) NOT NULL,
  `status` varchar(20) NOT NULL,
  `forma_pagamento` varchar(50) NOT NULL,
  `data_pagamento` date NOT NULL,
  PRIMARY KEY (`id_pagamento`),
  KEY `FK_Pagamentos_Consulta` (`id_consulta`),
  CONSTRAINT `FK_Pagamentos_Consulta` FOREIGN KEY (`id_consulta`) REFERENCES `consulta` (`id_consulta`),
  CONSTRAINT `CHK_Pagamentos_forma` CHECK (`forma_pagamento` in ('CARTAO_CREDITO','CARTAO_DEBITO','PIX','DINHEIRO','CONVENIO')),
  CONSTRAINT `CHK_Pagamentos_status` CHECK (`status` in ('PENDENTE','PAGO','CANCELADO','ESTORNADO'))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pagamentos`
--

LOCK TABLES `pagamentos` WRITE;
/*!40000 ALTER TABLE `pagamentos` DISABLE KEYS */;
INSERT INTO `pagamentos` VALUES
(1,22,150.00,45.00,'PENDENTE','CONVENIO','2026-05-17'),
(2,37,200.00,40.00,'PENDENTE','CONVENIO','2026-05-25'),
(3,20,220.00,220.00,'PENDENTE','CONVENIO','2026-05-25');
/*!40000 ALTER TABLE `pagamentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prontuario`
--

DROP TABLE IF EXISTS `prontuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prontuario` (
  `id_prontuario` int(11) NOT NULL AUTO_INCREMENT,
  `id_consulta` int(11) NOT NULL,
  `data_registro` date NOT NULL,
  `queixa` varchar(100) DEFAULT NULL,
  `diagnostico` varchar(100) DEFAULT NULL,
  `prescricao` varchar(100) DEFAULT NULL,
  `observacoes` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_prontuario`),
  UNIQUE KEY `UQ_Prontuario_consulta` (`id_consulta`),
  CONSTRAINT `FK_Prontuario_Consulta` FOREIGN KEY (`id_consulta`) REFERENCES `consulta` (`id_consulta`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prontuario`
--

LOCK TABLES `prontuario` WRITE;
/*!40000 ALTER TABLE `prontuario` DISABLE KEYS */;
/*!40000 ALTER TABLE `prontuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `vw_consultasdetalhadas`
--

DROP TABLE IF EXISTS `vw_consultasdetalhadas`;
/*!50001 DROP VIEW IF EXISTS `vw_consultasdetalhadas`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vw_consultasdetalhadas` AS SELECT
 1 AS `id_consulta`,
  1 AS `paciente`,
  1 AS `medico`,
  1 AS `escepialidade`,
  1 AS `data_hora`,
  1 AS `status`,
  1 AS `sala`,
  1 AS `valor` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_consultasporstatus`
--

DROP TABLE IF EXISTS `vw_consultasporstatus`;
/*!50001 DROP VIEW IF EXISTS `vw_consultasporstatus`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vw_consultasporstatus` AS SELECT
 1 AS `status`,
  1 AS `total_consultas` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_faturamentoespecialidades`
--

DROP TABLE IF EXISTS `vw_faturamentoespecialidades`;
/*!50001 DROP VIEW IF EXISTS `vw_faturamentoespecialidades`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vw_faturamentoespecialidades` AS SELECT
 1 AS `especialidade`,
  1 AS `faturamento_total` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_faturamentomedicos`
--

DROP TABLE IF EXISTS `vw_faturamentomedicos`;
/*!50001 DROP VIEW IF EXISTS `vw_faturamentomedicos`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vw_faturamentomedicos` AS SELECT
 1 AS `medico`,
  1 AS `faturamento_total` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_totalconsultasmedicos`
--

DROP TABLE IF EXISTS `vw_totalconsultasmedicos`;
/*!50001 DROP VIEW IF EXISTS `vw_totalconsultasmedicos`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vw_totalconsultasmedicos` AS SELECT
 1 AS `medico`,
  1 AS `total_consultas` */;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'medcaredb'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_AgendarConsulta` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_AgendarConsulta`(
  IN p_id_paciente     INT,
  IN p_id_medico       INT,
  IN p_id_especialidade INT,
  IN p_data_hora       DATETIME,
  IN p_sala            VARCHAR(20),
  IN p_valor           DECIMAL(10,2)
)
BEGIN
  IF EXISTS (
    SELECT 1
    FROM `Consulta`
    WHERE id_medico = p_id_medico
      AND data_hora = p_data_hora
  ) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Medico ja possui consulta neste horario';
  ELSE
    INSERT INTO `Consulta`(
      id_paciente,
      id_medico,
      id_especialidade,
      data_hora,
      status,
      sala,
      valor
    ) VALUES (
      p_id_paciente,
      p_id_medico,
      p_id_especialidade,
      p_data_hora,
      'AGENDADA',
      p_sala,
      p_valor
    );
    SELECT 'Consulta agendada com sucesso' AS mensagem;
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `vw_consultasdetalhadas`
--

/*!50001 DROP VIEW IF EXISTS `vw_consultasdetalhadas`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_uca1400_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_consultasdetalhadas` AS select `c`.`id_consulta` AS `id_consulta`,`p`.`nome` AS `paciente`,`m`.`nome_completo` AS `medico`,`e`.`nome` AS `escepialidade`,`c`.`data_hora` AS `data_hora`,`c`.`status` AS `status`,`c`.`sala` AS `sala`,`c`.`valor` AS `valor` from (((`consulta` `c` join `paciente` `p` on(`c`.`id_paciente` = `p`.`id_paciente`)) join `medico` `m` on(`c`.`id_medico` = `m`.`id_medico`)) join `especialidade` `e` on(`c`.`id_especialidade` = `e`.`id_especialidade`)) where `c`.`status` = 'REALIZADA' */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_consultasporstatus`
--

/*!50001 DROP VIEW IF EXISTS `vw_consultasporstatus`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_uca1400_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_consultasporstatus` AS select `c`.`status` AS `status`,count(0) AS `total_consultas` from `consulta` `c` group by `c`.`status` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_faturamentoespecialidades`
--

/*!50001 DROP VIEW IF EXISTS `vw_faturamentoespecialidades`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_uca1400_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_faturamentoespecialidades` AS select `e`.`nome` AS `especialidade`,sum(`c`.`valor`) AS `faturamento_total` from (`consulta` `c` join `especialidade` `e` on(`c`.`id_especialidade` = `e`.`id_especialidade`)) where `c`.`status` = 'REALIZADA' group by `e`.`nome` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_faturamentomedicos`
--

/*!50001 DROP VIEW IF EXISTS `vw_faturamentomedicos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_uca1400_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_faturamentomedicos` AS select `m`.`nome_completo` AS `medico`,sum(`c`.`valor`) AS `faturamento_total` from (`consulta` `c` join `medico` `m` on(`c`.`id_medico` = `m`.`id_medico`)) where `c`.`status` = 'REALIZADA' group by `m`.`nome_completo` having sum(`c`.`valor`) > 300 */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_totalconsultasmedicos`
--

/*!50001 DROP VIEW IF EXISTS `vw_totalconsultasmedicos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_uca1400_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_totalconsultasmedicos` AS select `m`.`nome_completo` AS `medico`,count(0) AS `total_consultas` from (`consulta` `c` join `medico` `m` on(`c`.`id_medico` = `m`.`id_medico`)) group by `m`.`nome_completo` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-05-25 12:13:55
