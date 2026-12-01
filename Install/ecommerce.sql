-- MySQL dump 10.19  Distrib 10.3.28-MariaDB, for Linux (x86_64)
--
-- Host: localhost    Database: ecommerce
-- ------------------------------------------------------
-- Server version	10.3.28-MariaDB-log

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cliente` (
  `server` varchar(100) NOT NULL,
  `port` varchar(30) NOT NULL,
  `user` varchar(30) NOT NULL,
  `password` varchar(30) NOT NULL,
  `data` varchar(30) NOT NULL,
  `usuario` varchar(30) NOT NULL,
  `senha` varchar(30) NOT NULL,
  `codigo` varchar(30) NOT NULL,
  `commit` varchar(150) NOT NULL,
  PRIMARY KEY (`codigo`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES ('127.0.0.1','3306','root','KoNeCt@3313','homologa','api_madrid','MadridEcommerce123','6997','http://127.0.0.1/MediatorPhp/hscript.php');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `control_api`
--

DROP TABLE IF EXISTS `control_api`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `control_api` (
  `ordem` int(10) NOT NULL AUTO_INCREMENT,
  `data` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ordem`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `control_api`
--

LOCK TABLES `control_api` WRITE;
/*!40000 ALTER TABLE `control_api` DISABLE KEYS */;
INSERT INTO `control_api` VALUES (1,1571144974);
/*!40000 ALTER TABLE `control_api` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `listadown_ecm`
--

DROP TABLE IF EXISTS `listadown_ecm`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `listadown_ecm` (
  `codigo` int(10) NOT NULL DEFAULT 0,
  `data` date DEFAULT NULL,
  `numero` int(10) NOT NULL DEFAULT 0,
  `arquivo` varchar(100) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `listadown_ecm`
--

LOCK TABLES `listadown_ecm` WRITE;
/*!40000 ALTER TABLE `listadown_ecm` DISABLE KEYS */;
INSERT INTO `listadown_ecm` VALUES (6997,'2024-12-10',1,'HVlPF50FwUWFHo7Sjxs6hLADGuRK1Q');
/*!40000 ALTER TABLE `listadown_ecm` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `logs`
--

DROP TABLE IF EXISTS `logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `logs` (
  `ordem` int(10) NOT NULL AUTO_INCREMENT,
  `ambiente` char(1) DEFAULT 'H',
  `data_sol` datetime DEFAULT NULL,
  `data_ret` datetime DEFAULT NULL,
  `estatus` decimal(3,0) DEFAULT 0,
  `cestatus` varchar(254) NOT NULL DEFAULT '',
  `element` decimal(10,0) DEFAULT NULL,
  `cliente` decimal(10,0) DEFAULT NULL,
  `operacao` decimal(2,0) DEFAULT NULL,
  `post` text NOT NULL,
  `get` text NOT NULL,
  `ip` varchar(14) DEFAULT '',
  `query` text NOT NULL,
  `complemento` text NOT NULL,
  PRIMARY KEY (`ordem`),
  KEY `ambiente` (`ambiente`,`data_sol`,`operacao`),
  KEY `operacao` (`operacao`,`data_sol`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `logs`
--

LOCK TABLES `logs` WRITE;
/*!40000 ALTER TABLE `logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `logs` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-03-29 15:52:43
