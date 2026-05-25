/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.7.2-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: db_estoque08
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
-- Table structure for table `alerta_estoque`
--

DROP TABLE IF EXISTS `alerta_estoque`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `alerta_estoque` (
  `id_alerta` int(11) NOT NULL AUTO_INCREMENT,
  `tipo_alerta` varchar(100) DEFAULT NULL,
  `descricao` varchar(255) DEFAULT NULL,
  `id_produto` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_alerta`),
  KEY `id_produto` (`id_produto`),
  CONSTRAINT `alerta_estoque_ibfk_1` FOREIGN KEY (`id_produto`) REFERENCES `produtos` (`id_produto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alerta_estoque`
--

LOCK TABLES `alerta_estoque` WRITE;
/*!40000 ALTER TABLE `alerta_estoque` DISABLE KEYS */;
/*!40000 ALTER TABLE `alerta_estoque` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categorias`
--

DROP TABLE IF EXISTS `categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorias` (
  `id_categoria` int(11) NOT NULL AUTO_INCREMENT,
  `nome_categoria` varchar(100) NOT NULL,
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias`
--

LOCK TABLES `categorias` WRITE;
/*!40000 ALTER TABLE `categorias` DISABLE KEYS */;
INSERT INTO `categorias` VALUES
(1,'Medicamentos'),
(2,'Materiais'),
(3,'Medicamentos'),
(4,'Materiais'),
(5,'Insumos');
/*!40000 ALTER TABLE `categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `entrada_estoque`
--

DROP TABLE IF EXISTS `entrada_estoque`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `entrada_estoque` (
  `id_entrada` int(11) NOT NULL AUTO_INCREMENT,
  `data_entrada` date DEFAULT NULL,
  `quantidade_recebida` int(11) DEFAULT NULL,
  `id_lote` int(11) DEFAULT NULL,
  `id_item` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_entrada`),
  KEY `id_lote` (`id_lote`),
  KEY `id_item` (`id_item`),
  CONSTRAINT `entrada_estoque_ibfk_1` FOREIGN KEY (`id_lote`) REFERENCES `lotes` (`id_lote`),
  CONSTRAINT `entrada_estoque_ibfk_2` FOREIGN KEY (`id_item`) REFERENCES `item_ordem_compra` (`id_item`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entrada_estoque`
--

LOCK TABLES `entrada_estoque` WRITE;
/*!40000 ALTER TABLE `entrada_estoque` DISABLE KEYS */;
INSERT INTO `entrada_estoque` VALUES
(1,'2026-05-25',100,1,1),
(2,'2026-05-25',10,1,1);
/*!40000 ALTER TABLE `entrada_estoque` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_entrada
AFTER INSERT ON entrada_estoque
FOR EACH ROW
BEGIN
	UPDATE produtos p
	JOIN lotes l ON l.id_produto = p.id_produto
	SET p.estoque_atual = p.estoque_atual + NEW.quantidade_recebida
	WHERE l.id_lote = NEW.id_lote;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `fornecedores`
--

DROP TABLE IF EXISTS `fornecedores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fornecedores` (
  `id_fornecedor` int(11) NOT NULL AUTO_INCREMENT,
  `razao_social` varchar(100) NOT NULL,
  `cnpj` varchar(20) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_fornecedor`),
  UNIQUE KEY `cnpj` (`cnpj`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fornecedores`
--

LOCK TABLES `fornecedores` WRITE;
/*!40000 ALTER TABLE `fornecedores` DISABLE KEYS */;
INSERT INTO `fornecedores` VALUES
(1,'MedFarma','111','med@email.com'),
(2,'MedFarma','11111111111111','med@medfarma.com'),
(3,'HospitalPlus','22222222222222','contato@hospitalplus.com'),
(4,'BioMed','33333333333333','bio@biomed.com'),
(5,'ClinSupply','44444444444444','clin@clinsupply.com'),
(6,'HealthPro','55555555555555','health@healthpro.com');
/*!40000 ALTER TABLE `fornecedores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_ordem_compra`
--

DROP TABLE IF EXISTS `item_ordem_compra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_ordem_compra` (
  `id_item` int(11) NOT NULL AUTO_INCREMENT,
  `quantidade` int(11) DEFAULT NULL,
  `id_ordem` int(11) DEFAULT NULL,
  `id_produto` int(11) DEFAULT NULL,
  `preco_unitario` decimal(10,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`id_item`),
  KEY `id_ordem` (`id_ordem`),
  KEY `id_produto` (`id_produto`),
  CONSTRAINT `item_ordem_compra_ibfk_1` FOREIGN KEY (`id_ordem`) REFERENCES `ordem_compras` (`id_ordem`),
  CONSTRAINT `item_ordem_compra_ibfk_2` FOREIGN KEY (`id_produto`) REFERENCES `produtos` (`id_produto`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_ordem_compra`
--

LOCK TABLES `item_ordem_compra` WRITE;
/*!40000 ALTER TABLE `item_ordem_compra` DISABLE KEYS */;
INSERT INTO `item_ordem_compra` VALUES
(1,100,1,1,0.00);
/*!40000 ALTER TABLE `item_ordem_compra` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `local_estoque`
--

DROP TABLE IF EXISTS `local_estoque`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `local_estoque` (
  `id_local` int(11) NOT NULL AUTO_INCREMENT,
  `nome_local` varchar(100) NOT NULL,
  `descricao` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`id_local`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `local_estoque`
--

LOCK TABLES `local_estoque` WRITE;
/*!40000 ALTER TABLE `local_estoque` DISABLE KEYS */;
/*!40000 ALTER TABLE `local_estoque` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lotes`
--

DROP TABLE IF EXISTS `lotes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `lotes` (
  `id_lote` int(11) NOT NULL AUTO_INCREMENT,
  `numero_lote` varchar(50) DEFAULT NULL,
  `quantidade` int(11) DEFAULT NULL,
  `data_validade` date DEFAULT NULL,
  `id_produto` int(11) DEFAULT NULL,
  `data_fabricacao` date DEFAULT NULL,
  `id_local` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_lote`),
  KEY `id_produto` (`id_produto`),
  KEY `fk_lote_local` (`id_local`),
  CONSTRAINT `fk_lote_local` FOREIGN KEY (`id_local`) REFERENCES `local_estoque` (`id_local`),
  CONSTRAINT `lotes_ibfk_1` FOREIGN KEY (`id_produto`) REFERENCES `produtos` (`id_produto`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lotes`
--

LOCK TABLES `lotes` WRITE;
/*!40000 ALTER TABLE `lotes` DISABLE KEYS */;
INSERT INTO `lotes` VALUES
(1,'L1',100,'2026-01-01',1,NULL,NULL),
(2,'L2',200,'2026-01-01',2,NULL,NULL),
(3,'L3',300,'2026-01-01',3,NULL,NULL);
/*!40000 ALTER TABLE `lotes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ordem_compras`
--

DROP TABLE IF EXISTS `ordem_compras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ordem_compras` (
  `id_ordem` int(11) NOT NULL AUTO_INCREMENT,
  `data_ordem` date DEFAULT NULL,
  `status_ordem` enum('Pendente','Recebida') DEFAULT 'Pendente',
  `id_fornecedor` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_ordem`),
  KEY `id_fornecedor` (`id_fornecedor`),
  CONSTRAINT `ordem_compras_ibfk_1` FOREIGN KEY (`id_fornecedor`) REFERENCES `fornecedores` (`id_fornecedor`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ordem_compras`
--

LOCK TABLES `ordem_compras` WRITE;
/*!40000 ALTER TABLE `ordem_compras` DISABLE KEYS */;
INSERT INTO `ordem_compras` VALUES
(1,'2026-05-25','Recebida',1);
/*!40000 ALTER TABLE `ordem_compras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produtos`
--

DROP TABLE IF EXISTS `produtos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `produtos` (
  `id_produto` int(11) NOT NULL AUTO_INCREMENT,
  `nome_produto` varchar(100) NOT NULL,
  `estoque_atual` int(11) DEFAULT 0,
  `estoque_minimo` int(11) DEFAULT 5,
  `controlado` tinyint(1) DEFAULT 0,
  `id_categoria` int(11) DEFAULT NULL,
  `id_fornecedor` int(11) DEFAULT NULL,
  `estoque_maximo` int(11) DEFAULT 300,
  PRIMARY KEY (`id_produto`),
  KEY `id_categoria` (`id_categoria`),
  KEY `id_fornecedor` (`id_fornecedor`),
  CONSTRAINT `produtos_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`),
  CONSTRAINT `produtos_ibfk_2` FOREIGN KEY (`id_fornecedor`) REFERENCES `fornecedores` (`id_fornecedor`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produtos`
--

LOCK TABLES `produtos` WRITE;
/*!40000 ALTER TABLE `produtos` DISABLE KEYS */;
INSERT INTO `produtos` VALUES
(1,'Dipirona',95,5,0,1,1,300),
(2,'Ibuprofeno',0,5,0,1,1,300),
(3,'Seringa',0,5,0,2,1,300),
(4,'Amoxicilina',0,5,0,1,1,300),
(5,'Ibuprofeno',0,5,0,1,1,300),
(6,'Omeprazol',0,5,0,1,1,300),
(7,'Dipirona',44,5,0,1,1,300),
(8,'Paracetamol',0,5,0,1,1,300),
(9,'Morfina',0,5,0,1,1,300),
(10,'Diazepam',0,5,0,1,1,300),
(11,'Clonazepam',0,5,0,1,1,300),
(12,'Lidocaina',47,5,0,1,1,300),
(13,'Tramadol',0,5,0,1,1,300),
(14,'Seringa 10ml',0,5,0,2,1,300),
(15,'Seringa 20ml',41,5,0,2,1,300),
(16,'Gaze',0,5,0,2,1,300),
(17,'Algodao',0,5,0,2,1,300),
(18,'Esparadrapo',0,5,0,2,1,300),
(19,'Luva Cirurgica',0,5,0,2,1,300),
(20,'Mascara Cirurgica',0,5,0,2,1,300),
(21,'Touca Descartavel',0,5,0,2,1,300),
(22,'Avental Hospitalar',0,5,0,2,1,300),
(23,'Termometro Digital',0,5,0,2,1,300),
(24,'Alcool 70',0,5,0,3,1,300),
(25,'Soro Fisiologico',0,5,0,3,1,300),
(26,'Clorexidina',0,5,0,3,1,300),
(27,'Agulha 25x7',0,5,0,2,1,300),
(28,'Agulha 40x12',0,5,0,2,1,300),
(29,'Cateter',0,5,0,2,1,300),
(30,'Sonda Uretral',0,5,0,2,1,300),
(31,'Luvas Nitrilicas',0,5,0,2,1,300),
(32,'Micropore',0,5,0,2,1,300),
(33,'Scalp',0,5,0,2,1,300),
(34,'Atadura',0,5,0,2,1,300),
(35,'Lanceta',0,5,0,2,1,300),
(36,'Glicose 50%',0,5,0,3,1,300),
(37,'Ringer Lactato',0,5,0,3,1,300),
(38,'Adrenalina',0,5,0,1,1,300),
(39,'Noradrenalina',0,5,0,1,1,300),
(40,'Fentanil',0,5,0,1,1,300),
(41,'Midazolam',0,5,0,1,1,300),
(42,'Omeprazol Injetavel',0,5,0,1,1,300),
(43,'Dipirona Injetavel',0,5,0,1,1,300),
(44,'Ceftriaxona',0,5,0,1,1,300),
(45,'Amiodarona',0,5,0,1,1,300),
(46,'Heparina',0,5,0,1,1,300),
(47,'Insulina',0,5,0,1,1,300),
(48,'Salbutamol',0,5,0,1,1,300),
(49,'Metronidazol',0,5,0,1,1,300),
(50,'Azitromicina',0,5,0,1,1,300),
(51,'Ciprofloxacino',0,5,0,1,1,300);
/*!40000 ALTER TABLE `produtos` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_alerta_estoque

AFTER UPDATE
ON produtos

FOR EACH ROW

BEGIN

IF NEW.estoque_atual<=NEW.estoque_minimo THEN

INSERT INTO alerta_estoque(
tipo_alerta,
descricao,
id_produto
)

VALUES(
'Estoque Baixo',
'Produto abaixo do mínimo',
NEW.id_produto
);

END IF;

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `saida_estoque`
--

DROP TABLE IF EXISTS `saida_estoque`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `saida_estoque` (
  `id_saida` int(11) NOT NULL AUTO_INCREMENT,
  `data_saida` date DEFAULT NULL,
  `quantidade` int(11) DEFAULT NULL,
  `id_produto` int(11) DEFAULT NULL,
  `motivo` enum('Consulta','Descarte','Transferencias','Uso interno') DEFAULT NULL,
  `id_lote` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_saida`),
  KEY `id_produto` (`id_produto`),
  KEY `fk_saida_lote` (`id_lote`),
  CONSTRAINT `fk_saida_lote` FOREIGN KEY (`id_lote`) REFERENCES `lotes` (`id_lote`),
  CONSTRAINT `saida_estoque_ibfk_1` FOREIGN KEY (`id_produto`) REFERENCES `produtos` (`id_produto`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `saida_estoque`
--

LOCK TABLES `saida_estoque` WRITE;
/*!40000 ALTER TABLE `saida_estoque` DISABLE KEYS */;
INSERT INTO `saida_estoque` VALUES
(1,'2026-05-25',10,1,NULL,NULL),
(2,'2026-05-25',5,1,'Uso interno',1),
(9,'2026-05-25',2,7,'Consulta',NULL),
(10,'2026-05-25',1,12,'Consulta',NULL),
(11,'2026-05-25',3,15,'Consulta',NULL);
/*!40000 ALTER TABLE `saida_estoque` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_bloqueia_saida

BEFORE INSERT
ON saida_estoque

FOR EACH ROW

BEGIN

DECLARE atual INT;

SELECT estoque_atual
INTO atual
FROM produtos
WHERE id_produto=NEW.id_produto;

IF atual<NEW.quantidade THEN

SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='Estoque insuficiente';

END IF;

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_saida
AFTER INSERT ON saida_estoque
FOR EACH ROW
BEGIN
	UPDATE produtos
	SET estoque_atual = estoque_atual - NEW.quantidade
	WHERE id_produto = NEW.id_produto;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary table structure for view `vw_compras`
--

DROP TABLE IF EXISTS `vw_compras`;
/*!50001 DROP VIEW IF EXISTS `vw_compras`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vw_compras` AS SELECT
 1 AS `id_ordem`,
  1 AS `data_ordem`,
  1 AS `status_ordem`,
  1 AS `razao_social`,
  1 AS `nome_produto`,
  1 AS `quantidade`,
  1 AS `preco_unitario` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_estoque_baixo`
--

DROP TABLE IF EXISTS `vw_estoque_baixo`;
/*!50001 DROP VIEW IF EXISTS `vw_estoque_baixo`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vw_estoque_baixo` AS SELECT
 1 AS `id_produto`,
  1 AS `nome_produto`,
  1 AS `estoque_atual`,
  1 AS `estoque_minimo` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_lotes_vencendo`
--

DROP TABLE IF EXISTS `vw_lotes_vencendo`;
/*!50001 DROP VIEW IF EXISTS `vw_lotes_vencendo`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vw_lotes_vencendo` AS SELECT
 1 AS `nome_produto`,
  1 AS `numero_lote`,
  1 AS `data_validade`,
  1 AS `quantidade` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_movimentacoes`
--

DROP TABLE IF EXISTS `vw_movimentacoes`;
/*!50001 DROP VIEW IF EXISTS `vw_movimentacoes`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vw_movimentacoes` AS SELECT
 1 AS `tipo`,
  1 AS `data`,
  1 AS `quantidade`,
  1 AS `nome_produto`,
  1 AS `numero_lote` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_relatorio_estoque`
--

DROP TABLE IF EXISTS `vw_relatorio_estoque`;
/*!50001 DROP VIEW IF EXISTS `vw_relatorio_estoque`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vw_relatorio_estoque` AS SELECT
 1 AS `nome_produto`,
  1 AS `estoque_atual`,
  1 AS `estoque_minimo`,
  1 AS `estoque_maximo`,
  1 AS `status_estoque` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_resumo_movimentacao`
--

DROP TABLE IF EXISTS `vw_resumo_movimentacao`;
/*!50001 DROP VIEW IF EXISTS `vw_resumo_movimentacao`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vw_resumo_movimentacao` AS SELECT
 1 AS `nome_produto`,
  1 AS `total_entradas`,
  1 AS `total_saidas` */;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'db_estoque08'
--

--
-- Final view structure for view `vw_compras`
--

/*!50001 DROP VIEW IF EXISTS `vw_compras`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_uca1400_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_compras` AS select `oc`.`id_ordem` AS `id_ordem`,`oc`.`data_ordem` AS `data_ordem`,`oc`.`status_ordem` AS `status_ordem`,`f`.`razao_social` AS `razao_social`,`p`.`nome_produto` AS `nome_produto`,`ic`.`quantidade` AS `quantidade`,`ic`.`preco_unitario` AS `preco_unitario` from (((`ordem_compras` `oc` join `fornecedores` `f` on(`f`.`id_fornecedor` = `oc`.`id_fornecedor`)) join `item_ordem_compra` `ic` on(`ic`.`id_ordem` = `oc`.`id_ordem`)) join `produtos` `p` on(`p`.`id_produto` = `ic`.`id_produto`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_estoque_baixo`
--

/*!50001 DROP VIEW IF EXISTS `vw_estoque_baixo`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_uca1400_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_estoque_baixo` AS select `produtos`.`id_produto` AS `id_produto`,`produtos`.`nome_produto` AS `nome_produto`,`produtos`.`estoque_atual` AS `estoque_atual`,`produtos`.`estoque_minimo` AS `estoque_minimo` from `produtos` where `produtos`.`estoque_atual` <= `produtos`.`estoque_minimo` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_lotes_vencendo`
--

/*!50001 DROP VIEW IF EXISTS `vw_lotes_vencendo`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_uca1400_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_lotes_vencendo` AS select `p`.`nome_produto` AS `nome_produto`,`l`.`numero_lote` AS `numero_lote`,`l`.`data_validade` AS `data_validade`,`l`.`quantidade` AS `quantidade` from (`lotes` `l` join `produtos` `p` on(`p`.`id_produto` = `l`.`id_produto`)) where `l`.`data_validade` <= curdate() + interval 30 day */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_movimentacoes`
--

/*!50001 DROP VIEW IF EXISTS `vw_movimentacoes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_uca1400_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_movimentacoes` AS select 'ENTRADA' AS `tipo`,`e`.`data_entrada` AS `data`,`e`.`quantidade_recebida` AS `quantidade`,`p`.`nome_produto` AS `nome_produto`,`l`.`numero_lote` AS `numero_lote` from ((`entrada_estoque` `e` join `lotes` `l` on(`l`.`id_lote` = `e`.`id_lote`)) join `produtos` `p` on(`p`.`id_produto` = `l`.`id_produto`)) union all select 'SAIDA' AS `SAIDA`,`s`.`data_saida` AS `data_saida`,`s`.`quantidade` AS `quantidade`,`p`.`nome_produto` AS `nome_produto`,NULL AS `NULL` from (`saida_estoque` `s` join `produtos` `p` on(`p`.`id_produto` = `s`.`id_produto`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_relatorio_estoque`
--

/*!50001 DROP VIEW IF EXISTS `vw_relatorio_estoque`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_uca1400_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_relatorio_estoque` AS select `p`.`nome_produto` AS `nome_produto`,`p`.`estoque_atual` AS `estoque_atual`,`p`.`estoque_minimo` AS `estoque_minimo`,`p`.`estoque_maximo` AS `estoque_maximo`,case when `p`.`estoque_atual` <= `p`.`estoque_minimo` then 'BAIXO' when `p`.`estoque_atual` >= `p`.`estoque_maximo` then 'ALTO' else 'NORMAL' end AS `status_estoque` from `produtos` `p` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_resumo_movimentacao`
--

/*!50001 DROP VIEW IF EXISTS `vw_resumo_movimentacao`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_uca1400_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_resumo_movimentacao` AS select `p`.`nome_produto` AS `nome_produto`,sum(case when `e`.`id_entrada` is not null then `e`.`quantidade_recebida` else 0 end) AS `total_entradas`,sum(case when `s`.`id_saida` is not null then `s`.`quantidade` else 0 end) AS `total_saidas` from (((`produtos` `p` left join `lotes` `l` on(`l`.`id_produto` = `p`.`id_produto`)) left join `entrada_estoque` `e` on(`e`.`id_lote` = `l`.`id_lote`)) left join `saida_estoque` `s` on(`s`.`id_produto` = `p`.`id_produto`)) group by `p`.`id_produto` */;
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

-- Dump completed on 2026-05-25 12:14:42
