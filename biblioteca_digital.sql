-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: biblioteca_digital
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `categorias`
--

DROP TABLE IF EXISTS `categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorias` (
  `id_categorias` int NOT NULL AUTO_INCREMENT,
  `nombre_categorias` varchar(100) DEFAULT NULL,
  `id_padre` int DEFAULT NULL,
  PRIMARY KEY (`id_categorias`),
  KEY `id_padre_idx` (`id_padre`),
  CONSTRAINT `id_padre` FOREIGN KEY (`id_padre`) REFERENCES `categorias` (`id_categorias`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias`
--

LOCK TABLES `categorias` WRITE;
/*!40000 ALTER TABLE `categorias` DISABLE KEYS */;
INSERT INTO `categorias` VALUES (1,'Programación',NULL),(2,'Bases de Datos',NULL),(3,'Java',1),(4,'Python',1),(5,'SQL',2),(6,'MySQL',2);
/*!40000 ALTER TABLE `categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evaluaciones`
--

DROP TABLE IF EXISTS `evaluaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evaluaciones` (
  `id_usuario` int DEFAULT NULL,
  `id_libro` int DEFAULT NULL,
  `estrellas` int DEFAULT NULL,
  `comentario` text,
  KEY `id_usuario_idx` (`id_usuario`),
  KEY `fk_evaluaciones_libros` (`id_libro`),
  CONSTRAINT `fk_evaluaciones_libros` FOREIGN KEY (`id_libro`) REFERENCES `libros` (`id_libros`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_evaluaciones_usuarios` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuarios`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_estrellas` CHECK ((`estrellas` between 1 and 5))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evaluaciones`
--

LOCK TABLES `evaluaciones` WRITE;
/*!40000 ALTER TABLE `evaluaciones` DISABLE KEYS */;
INSERT INTO `evaluaciones` VALUES (1,1,5,'Excelente libro'),(1,2,4,'Muy bueno'),(2,3,5,'Muy claro'),(3,5,4,'Recomendado'),(4,7,3,'Interesante'),(5,9,5,'Muy completo');
/*!40000 ALTER TABLE `evaluaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `libro_categoria`
--

DROP TABLE IF EXISTS `libro_categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `libro_categoria` (
  `id_libro` int NOT NULL,
  `id_categoria` int NOT NULL,
  PRIMARY KEY (`id_libro`,`id_categoria`),
  KEY `id_categoria_idx` (`id_categoria`),
  CONSTRAINT `id_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categorias`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `id_libro` FOREIGN KEY (`id_libro`) REFERENCES `libros` (`id_libros`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `libro_categoria`
--

LOCK TABLES `libro_categoria` WRITE;
/*!40000 ALTER TABLE `libro_categoria` DISABLE KEYS */;
INSERT INTO `libro_categoria` VALUES (7,1),(8,1),(9,2),(1,3),(2,3),(5,4),(6,4),(3,5),(4,6);
/*!40000 ALTER TABLE `libro_categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `libros`
--

DROP TABLE IF EXISTS `libros`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `libros` (
  `id_libros` int NOT NULL AUTO_INCREMENT,
  `titulo` varchar(200) DEFAULT NULL,
  `autor` varchar(200) DEFAULT NULL,
  `edicion` varchar(50) DEFAULT NULL,
  `isbn` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_libros`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `libros`
--

LOCK TABLES `libros` WRITE;
/*!40000 ALTER TABLE `libros` DISABLE KEYS */;
INSERT INTO `libros` VALUES (1,'Aprende Java','Luis Pérez','1ra','978000000001'),(2,'Java Avanzado','Ana Ruiz','2da','978000000002'),(3,'Introducción a SQL','Carlos Gómez','1ra','978000000003'),(4,'MySQL desde Cero','María López','3ra','978000000004'),(5,'Python Básico','Juan Torres','1ra','978000000005'),(6,'Python para Datos','Laura Sánchez','2da','978000000006'),(7,'Algoritmos','Robert Martin','4ta','978000000007'),(8,'Estructuras de Datos','Thomas Cormen','3ra','978000000008'),(9,'Bases de Datos','Elmasri','6ta','978000000009');
/*!40000 ALTER TABLE `libros` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `urls`
--

DROP TABLE IF EXISTS `urls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `urls` (
  `id_urls` int NOT NULL AUTO_INCREMENT,
  `id_libro` int DEFAULT NULL,
  `url` tinytext,
  PRIMARY KEY (`id_urls`),
  KEY `id_libro_idx` (`id_libro`),
  CONSTRAINT `id_libros` FOREIGN KEY (`id_libro`) REFERENCES `libros` (`id_libros`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `urls`
--

LOCK TABLES `urls` WRITE;
/*!40000 ALTER TABLE `urls` DISABLE KEYS */;
/*!40000 ALTER TABLE `urls` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id_usuarios` int NOT NULL,
  `nombre_usuario` varchar(45) NOT NULL,
  `correo` varchar(45) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  PRIMARY KEY (`id_usuarios`),
  UNIQUE KEY `nombre_usuario_UNIQUE` (`nombre_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'abel_sg','abel@mail.com','pass123'),(2,'mariana_lp','mariana@mail.com','pass123'),(3,'juan_rm','juan@mail.com','pass123'),(4,'laura_gt','laura@mail.com','pass123'),(5,'carlos_mm','carlos@mail.com','pass123');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios_log`
--

DROP TABLE IF EXISTS `usuarios_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios_log` (
  `id_log` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int DEFAULT NULL,
  `fecha_alta` datetime DEFAULT NULL,
  PRIMARY KEY (`id_log`),
  KEY `id_usuarios_idx` (`id_usuario`),
  CONSTRAINT `id_usuarios` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuarios`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios_log`
--

LOCK TABLES `usuarios_log` WRITE;
/*!40000 ALTER TABLE `usuarios_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `usuarios_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vista_usuarios_categorias`
--

DROP TABLE IF EXISTS `vista_usuarios_categorias`;
/*!50001 DROP VIEW IF EXISTS `vista_usuarios_categorias`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vista_usuarios_categorias` AS SELECT 
 1 AS `id_usuarios`,
 1 AS `nombre_usuario`,
 1 AS `nombre_categorias`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `visualizaciones`
--

DROP TABLE IF EXISTS `visualizaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visualizaciones` (
  `id_usuarios` int DEFAULT NULL,
  `id_libro` int NOT NULL,
  `fecha` datetime DEFAULT NULL,
  PRIMARY KEY (`id_libro`),
  KEY `id_usuario_idx` (`id_usuarios`),
  KEY `id_libro_idx` (`id_libro`),
  CONSTRAINT `fk_visualizaciones_libros` FOREIGN KEY (`id_libro`) REFERENCES `libros` (`id_libros`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `id_usuario` FOREIGN KEY (`id_usuarios`) REFERENCES `usuarios` (`id_usuarios`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visualizaciones`
--

LOCK TABLES `visualizaciones` WRITE;
/*!40000 ALTER TABLE `visualizaciones` DISABLE KEYS */;
INSERT INTO `visualizaciones` VALUES (1,1,'2026-02-20 14:17:55'),(1,2,'2026-02-20 14:17:55'),(2,3,'2026-02-20 14:17:55'),(2,4,'2026-02-20 14:17:55'),(3,5,'2026-02-20 14:17:55'),(3,6,'2026-02-20 14:17:55'),(4,7,'2026-02-20 14:17:55'),(5,8,'2026-02-20 14:17:55'),(5,9,'2026-02-20 14:17:55');
/*!40000 ALTER TABLE `visualizaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `vista_usuarios_categorias`
--

/*!50001 DROP VIEW IF EXISTS `vista_usuarios_categorias`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_usuarios_categorias` AS select `u`.`id_usuarios` AS `id_usuarios`,`u`.`nombre_usuario` AS `nombre_usuario`,`c`.`nombre_categorias` AS `nombre_categorias` from (((`usuarios` `u` join `visualizaciones` `v` on((`u`.`id_usuarios` = `v`.`id_usuarios`))) join `libro_categoria` `lc` on((`v`.`id_libro` = `lc`.`id_libro`))) join `categorias` `c` on((`lc`.`id_categoria` = `c`.`id_categorias`))) order by `u`.`id_usuarios` */;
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
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-23 10:53:16
