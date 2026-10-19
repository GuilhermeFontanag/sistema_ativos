-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: gerenciador_ativos
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `transacoes_investimento`
--

DROP TABLE IF EXISTS `transacoes_investimento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transacoes_investimento` (
  `id_transacao` int NOT NULL AUTO_INCREMENT,
  `id_carteira` int NOT NULL,
  `id_ativo_financeiro` int NOT NULL,
  `id_corretora` int NOT NULL,
  `tipo_operacao` enum('Compra','Venda','Aporte','Resgate') NOT NULL,
  `data_operacao` datetime NOT NULL,
  `quantidade` decimal(15,4) NOT NULL,
  `preco_unitario` decimal(15,4) NOT NULL,
  `valor_total` decimal(15,2) NOT NULL,
  PRIMARY KEY (`id_transacao`),
  KEY `fk_transacoes_carteira` (`id_carteira`),
  KEY `fk_transacoes_ativo` (`id_ativo_financeiro`),
  KEY `fk_transacoes_corretora` (`id_corretora`),
  CONSTRAINT `fk_transacoes_ativo` FOREIGN KEY (`id_ativo_financeiro`) REFERENCES `ativos_financeiros` (`id_ativo_financeiro`) ON DELETE CASCADE,
  CONSTRAINT `fk_transacoes_carteira` FOREIGN KEY (`id_carteira`) REFERENCES `carteiras_investimento` (`id_carteira`) ON DELETE CASCADE,
  CONSTRAINT `fk_transacoes_corretora` FOREIGN KEY (`id_corretora`) REFERENCES `instituicoes_financeiras` (`id_instituicao`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transacoes_investimento`
--

LOCK TABLES `transacoes_investimento` WRITE;
/*!40000 ALTER TABLE `transacoes_investimento` DISABLE KEYS */;
INSERT INTO `transacoes_investimento` VALUES (1,2,1,2,'Compra','2026-01-15 10:30:00',100.0000,32.5000,3250.00),(2,1,4,4,'Compra','2026-02-20 14:00:00',10.0000,14500.0000,145000.00),(3,3,3,2,'Compra','2026-03-10 11:15:00',50.0000,102.3000,5115.00),(4,2,5,2,'Compra','2026-04-05 15:45:00',200.0000,26.8000,5360.00),(5,2,1,2,'Venda','2026-08-10 16:20:00',50.0000,36.0000,1800.00);
/*!40000 ALTER TABLE `transacoes_investimento` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-10-19 17:00:13
