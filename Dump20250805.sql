-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: citasdb
-- ------------------------------------------------------
-- Server version	8.3.0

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
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `contrasena_hash` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES (1,'Admin Principal','admin@gmail.com','scrypt:32768:8:1$CKzpJ6tyCMQQGlzL$e13151dd17a036e55e13e08ce313bc0942328e8b263b7bf11e0c9645b3654731e798a41973dbe5330d1fb7bbb4e6208b5b71fad55244a35bfc4b5754a4592b8b');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bitacora`
--

DROP TABLE IF EXISTS `bitacora`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bitacora` (
  `id_bitacora` int NOT NULL AUTO_INCREMENT,
  `fecha_hora` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `accion` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `id_usuario` int DEFAULT NULL,
  `ip_origen` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `tabla_afectada` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id_bitacora`),
  KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `bitacora_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `profesionales` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bitacora`
--

LOCK TABLES `bitacora` WRITE;
/*!40000 ALTER TABLE `bitacora` DISABLE KEYS */;
INSERT INTO `bitacora` VALUES (1,'2025-07-03 11:07:46','Insert','Registro de profesional',NULL,'192.168.1.1','profesionales'),(2,'2025-07-03 11:07:46','Insert','Registro de cliente',NULL,'192.168.1.2','clientes');
/*!40000 ALTER TABLE `bitacora` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cita`
--

DROP TABLE IF EXISTS `cita`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cita` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fecha` date DEFAULT NULL,
  `estado` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `hora_inicio` time DEFAULT NULL,
  `hora_fin` time DEFAULT NULL,
  `Clientes_id` int NOT NULL,
  `Profesionales_id` int NOT NULL,
  `Servicios_id` int NOT NULL,
  `Sede_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Clientes_id` (`Clientes_id`),
  KEY `Profesionales_id` (`Profesionales_id`),
  KEY `Servicios_id` (`Servicios_id`),
  KEY `Sede_id` (`Sede_id`),
  CONSTRAINT `cita_ibfk_1` FOREIGN KEY (`Clientes_id`) REFERENCES `clientes` (`id`),
  CONSTRAINT `cita_ibfk_2` FOREIGN KEY (`Profesionales_id`) REFERENCES `profesionales` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cita_ibfk_3` FOREIGN KEY (`Servicios_id`) REFERENCES `servicios` (`id`),
  CONSTRAINT `cita_ibfk_4` FOREIGN KEY (`Sede_id`) REFERENCES `sede` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cita`
--

LOCK TABLES `cita` WRITE;
/*!40000 ALTER TABLE `cita` DISABLE KEYS */;
INSERT INTO `cita` VALUES (26,'2025-07-12','cancelada','07:00:00','12:00:00',4,16,23,1),(27,'2025-07-12','cancelada','07:00:00','12:00:00',4,16,23,1),(28,'2025-07-13','cancelada','12:30:00','00:30:00',4,16,23,1),(29,'2025-07-13','cancelada','12:00:00','12:30:00',4,16,23,1),(30,'2025-07-15','cancelada','12:00:00','12:30:00',4,16,23,1),(31,'2025-07-13','cancelada','13:00:00','13:30:00',4,16,23,1),(32,'2025-07-13','cancelada','13:30:00','14:00:00',4,16,23,1),(33,'2025-07-13','cancelada','14:00:00','14:30:00',4,16,23,1),(34,'2025-07-13','cancelada','14:30:00','15:00:00',4,16,23,1),(35,'2025-07-13','cancelada','15:00:00','15:30:00',4,16,23,1),(36,'2025-07-13','cancelada','15:00:00','15:30:00',4,16,23,1),(37,'2025-07-13','cancelada','15:30:00','16:00:00',4,16,23,1),(38,'2025-07-13','cancelada','16:00:00','16:30:00',4,16,23,1),(39,'2025-07-13','cancelada','16:30:00','17:00:00',4,16,23,1),(40,'2025-07-15','cancelada','12:30:00','13:00:00',4,16,23,1),(41,'2025-07-15','cancelada','13:00:00','13:30:00',4,16,23,1),(42,'2025-07-15','cancelada','13:30:00','14:00:00',4,16,23,1),(43,'2025-07-15','cancelada','14:00:00','14:30:00',4,16,23,1),(44,'2025-07-15','cancelada','14:30:00','15:00:00',4,16,23,1),(45,'2025-07-15','cancelada','15:00:00','15:30:00',4,16,23,1),(46,'2025-07-15','cancelada','15:30:00','16:00:00',4,16,23,1),(47,'2025-07-15','cancelada','16:00:00','16:30:00',4,16,23,1),(48,'2025-07-13','pendiente','12:30:00','00:30:00',6,16,23,1),(49,'2025-07-29','completado','12:30:00','00:30:00',6,19,23,1),(50,'2025-08-29','completado','12:30:00','00:30:00',6,19,23,1),(51,'2025-07-13','cancelada','12:00:00','12:30:00',4,16,23,1),(52,'2025-07-15','cancelada','12:00:00','12:30:00',4,16,23,1),(53,'2025-07-15','cancelada','12:00:00','12:30:00',4,16,23,1),(54,'2025-07-13','pendiente','12:00:00','12:30:00',4,16,23,1),(55,'2025-07-13','cancelada','13:00:00','13:30:00',4,16,23,1),(56,'2025-08-05','pendiente','13:00:00','13:30:00',6,19,23,1),(57,'2025-07-13','pendiente','13:00:00','13:30:00',4,16,23,1);
/*!40000 ALTER TABLE `cita` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `numero` bigint DEFAULT NULL,
  `correo` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `apellido` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `edad` int DEFAULT NULL,
  `contraseña` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `estado` tinyint DEFAULT NULL,
  `cedula` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cedula_UNIQUE` (`cedula`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (4,'Juan',3001234567,'juan.perez@example.com','Pérez',28,'clave123',1,'1193118830'),(5,'María',3129876543,'maria.gomez@example.com','Gómez',35,'maria456',1,'1000987654'),(6,'Carlos',3204567890,'carlos.ruiz@example.com','Ruiz',42,'carlos789',1,'1000456789'),(7,'Laura',3111231234,'laura.moreno@example.com','Moreno',31,'laura123',1,'1000112233'),(8,'Andrés',3182223344,'andres.torres@example.com','Torres',26,'andres321',1,'1000223344');
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estado_modalidad`
--

DROP TABLE IF EXISTS `estado_modalidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estado_modalidad` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estado_modalidad`
--

LOCK TABLES `estado_modalidad` WRITE;
/*!40000 ALTER TABLE `estado_modalidad` DISABLE KEYS */;
INSERT INTO `estado_modalidad` VALUES (1,'Activo'),(2,'Inactivo');
/*!40000 ALTER TABLE `estado_modalidad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estado_profesional`
--

DROP TABLE IF EXISTS `estado_profesional`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estado_profesional` (
  `id` tinyint NOT NULL,
  `nombre` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estado_profesional`
--

LOCK TABLES `estado_profesional` WRITE;
/*!40000 ALTER TABLE `estado_profesional` DISABLE KEYS */;
INSERT INTO `estado_profesional` VALUES (1,'Activo'),(2,'Inactivo'),(3,'Suspendido');
/*!40000 ALTER TABLE `estado_profesional` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estado_sede`
--

DROP TABLE IF EXISTS `estado_sede`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estado_sede` (
  `id` int NOT NULL,
  `nombre` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estado_sede`
--

LOCK TABLES `estado_sede` WRITE;
/*!40000 ALTER TABLE `estado_sede` DISABLE KEYS */;
INSERT INTO `estado_sede` VALUES (1,'Activo'),(2,'Inactivo');
/*!40000 ALTER TABLE `estado_sede` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estado_servicio`
--

DROP TABLE IF EXISTS `estado_servicio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estado_servicio` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre_estado` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estado_servicio`
--

LOCK TABLES `estado_servicio` WRITE;
/*!40000 ALTER TABLE `estado_servicio` DISABLE KEYS */;
INSERT INTO `estado_servicio` VALUES (1,'Activo'),(2,'Inactivo');
/*!40000 ALTER TABLE `estado_servicio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `horario`
--

DROP TABLE IF EXISTS `horario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `horario` (
  `id` int NOT NULL AUTO_INCREMENT,
  `estado` varchar(46) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fecha` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `hora_inicio` time DEFAULT NULL,
  `hora_fin` time DEFAULT NULL,
  `Profesionales_id` int NOT NULL,
  `modalidad_id` int NOT NULL,
  `Sede_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_horario_unico` (`fecha`,`hora_inicio`,`Profesionales_id`),
  KEY `Profesionales_id` (`Profesionales_id`),
  KEY `fk_modalidad_horario` (`modalidad_id`),
  KEY `fk_horario_sede` (`Sede_id`),
  CONSTRAINT `fk_horario_profesional` FOREIGN KEY (`Profesionales_id`) REFERENCES `profesionales` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_horario_sede` FOREIGN KEY (`Sede_id`) REFERENCES `sede` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_modalidad_horario` FOREIGN KEY (`modalidad_id`) REFERENCES `modalidad` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `horario_ibfk_1` FOREIGN KEY (`Profesionales_id`) REFERENCES `profesionales` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `horario`
--

LOCK TABLES `horario` WRITE;
/*!40000 ALTER TABLE `horario` DISABLE KEYS */;
INSERT INTO `horario` VALUES (15,'ocupado','2025-07-12','07:00:00','12:00:00',16,1,1),(16,'ocupado','2025-07-13','12:30:00','00:30:00',16,1,1),(17,'ocupado','2025-07-13','12:00:00','12:30:00',16,1,1),(18,'ocupado','2025-07-13','13:00:00','13:30:00',16,1,1),(19,'libre','2025-07-13','13:30:00','14:00:00',16,1,1),(20,'libre','2025-07-13','14:00:00','14:30:00',16,1,1),(21,'libre','2025-07-13','14:30:00','15:00:00',16,1,1),(22,'libre','2025-07-13','15:00:00','15:30:00',16,1,1),(23,'libre','2025-07-13','15:30:00','16:00:00',16,1,1),(24,'libre','2025-07-13','16:00:00','16:30:00',16,1,1),(25,'libre','2025-07-13','16:30:00','17:00:00',16,1,1),(26,'libre','2025-07-15','12:00:00','12:30:00',16,1,1),(27,'libre','2025-07-15','12:30:00','13:00:00',16,1,1),(28,'libre','2025-07-15','13:00:00','13:30:00',16,1,1),(29,'libre','2025-07-15','13:30:00','14:00:00',16,1,1),(30,'libre','2025-07-15','14:00:00','14:30:00',16,1,1),(31,'libre','2025-07-15','14:30:00','15:00:00',16,1,1),(32,'libre','2025-07-15','15:00:00','15:30:00',16,1,1),(33,'libre','2025-07-15','15:30:00','16:00:00',16,1,1),(34,'libre','2025-07-15','16:00:00','16:30:00',16,1,1),(35,'libre','2025-07-15','16:30:00','17:00:00',16,1,1),(36,'libre','2025-07-15','17:00:00','17:30:00',16,1,1),(37,'libre','2025-07-15','17:30:00','18:00:00',16,1,1);
/*!40000 ALTER TABLE `horario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `horario_profesional`
--

DROP TABLE IF EXISTS `horario_profesional`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `horario_profesional` (
  `id` int NOT NULL AUTO_INCREMENT,
  `dia_semana` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL,
  `profesional_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `profesional_id` (`profesional_id`),
  CONSTRAINT `horario_profesional_ibfk_1` FOREIGN KEY (`profesional_id`) REFERENCES `profesionales` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `horario_profesional`
--

LOCK TABLES `horario_profesional` WRITE;
/*!40000 ALTER TABLE `horario_profesional` DISABLE KEYS */;
/*!40000 ALTER TABLE `horario_profesional` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `horarios`
--

DROP TABLE IF EXISTS `horarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `horarios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL,
  `estado` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `profesional_id` int NOT NULL,
  `servicio_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `profesional_id` (`profesional_id`),
  CONSTRAINT `horarios_ibfk_1` FOREIGN KEY (`profesional_id`) REFERENCES `profesionales` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `horarios`
--

LOCK TABLES `horarios` WRITE;
/*!40000 ALTER TABLE `horarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `horarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `modalidad`
--

DROP TABLE IF EXISTS `modalidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `modalidad` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `estado_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_estado_modalidad` (`estado_id`),
  CONSTRAINT `fk_estado_modalidad` FOREIGN KEY (`estado_id`) REFERENCES `estado_modalidad` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `modalidad`
--

LOCK TABLES `modalidad` WRITE;
/*!40000 ALTER TABLE `modalidad` DISABLE KEYS */;
INSERT INTO `modalidad` VALUES (1,'Presencial',1),(2,'Virtual',1),(3,'Domicilio',1),(4,'Teleconsulta',1);
/*!40000 ALTER TABLE `modalidad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `profesionales`
--

DROP TABLE IF EXISTS `profesionales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `profesionales` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `apellido` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `correo` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `cedula` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `telefono` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `especialidad` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `contraseña` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `estado` tinyint DEFAULT NULL,
  `Sede_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cedula_UNIQUE` (`cedula`),
  KEY `Sede_id` (`Sede_id`),
  KEY `fk_estado_profesional` (`estado`),
  CONSTRAINT `fk_estado_profesional` FOREIGN KEY (`estado`) REFERENCES `estado_profesional` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_prof_sede` FOREIGN KEY (`Sede_id`) REFERENCES `sede` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `profesionales`
--

LOCK TABLES `profesionales` WRITE;
/*!40000 ALTER TABLE `profesionales` DISABLE KEYS */;
INSERT INTO `profesionales` VALUES (16,'Alex','Gonzalez','alexgonzalez@gmail.com','1193118830','3144674872','Médico General','12345',1,1),(18,'Uber','Rodriguez','Uber@gmail.com','3121221','3144674872','Odontólogo','scrypt:32768:8:1$GatEiIXgfPtQSkzc$98a3d5cb90e716035b648aa916f81dad8e481a150f786229d70594e2c216e983551371c66ea08af0ceb63eb5523e460535b78b79f71aefb437728d91dec7b300',1,1),(19,'maria','garcia','maria@gmail.com','1111111111','1111111','medicina general','1234',1,1),(20,'MAR','GAR','mariaaa@gmail.com','123456','123456789','media general','123455',1,1);
/*!40000 ALTER TABLE `profesionales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sede`
--

DROP TABLE IF EXISTS `sede`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sede` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `direccion` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `telefono` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ciudad` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `estado_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_estado_sede` (`estado_id`),
  CONSTRAINT `fk_estado_sede` FOREIGN KEY (`estado_id`) REFERENCES `estado_sede` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sede`
--

LOCK TABLES `sede` WRITE;
/*!40000 ALTER TABLE `sede` DISABLE KEYS */;
INSERT INTO `sede` VALUES (1,'Sede Central','Calle 123','3012345678','Bogotá',1),(2,'Sede Norte','Carrera 45','3023456789','Medellín',1);
/*!40000 ALTER TABLE `sede` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `servicios`
--

DROP TABLE IF EXISTS `servicios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `servicios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `duracion` int DEFAULT NULL,
  `fecha` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `id_estado` int DEFAULT NULL,
  `modalidad_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_estado_servicio` (`id_estado`),
  KEY `fk_modalidad_servicio` (`modalidad_id`),
  CONSTRAINT `fk_estado_servicio` FOREIGN KEY (`id_estado`) REFERENCES `estado_servicio` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_modalidad_servicio` FOREIGN KEY (`modalidad_id`) REFERENCES `modalidad` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servicios`
--

LOCK TABLES `servicios` WRITE;
/*!40000 ALTER TABLE `servicios` DISABLE KEYS */;
INSERT INTO `servicios` VALUES (23,'Medicina General',40,'2025-07-12 02:34:52',1,1);
/*!40000 ALTER TABLE `servicios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `servicios_has_profesionales`
--

DROP TABLE IF EXISTS `servicios_has_profesionales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `servicios_has_profesionales` (
  `Servicios_id` int NOT NULL,
  `Profesionales_id` int NOT NULL,
  PRIMARY KEY (`Servicios_id`,`Profesionales_id`),
  KEY `Profesionales_id` (`Profesionales_id`),
  CONSTRAINT `servicios_has_profesionales_ibfk_1` FOREIGN KEY (`Servicios_id`) REFERENCES `servicios` (`id`),
  CONSTRAINT `servicios_has_profesionales_ibfk_2` FOREIGN KEY (`Profesionales_id`) REFERENCES `profesionales` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servicios_has_profesionales`
--

LOCK TABLES `servicios_has_profesionales` WRITE;
/*!40000 ALTER TABLE `servicios_has_profesionales` DISABLE KEYS */;
INSERT INTO `servicios_has_profesionales` VALUES (23,16);
/*!40000 ALTER TABLE `servicios_has_profesionales` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-05  3:51:50
