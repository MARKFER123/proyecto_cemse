-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 14, 2026 at 10:25 PM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cemse_asistencias_prototipo`
--

-- --------------------------------------------------------

--
-- Table structure for table `asistencias`
--

CREATE TABLE `asistencias` (
  `id_asistencia` int(11) NOT NULL,
  `id_inscripcion` int(11) NOT NULL,
  `id_sesion` int(11) NOT NULL,
  `hora_entrada` datetime DEFAULT NULL,
  `hora_salida` datetime DEFAULT NULL,
  `estado` enum('PENDIENTE','PRESENTE','AUSENTE','OBSERVADO') NOT NULL DEFAULT 'PENDIENTE',
  `observaciones` varchar(255) DEFAULT NULL,
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_actualizacion` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `asistencias`
--

INSERT INTO `asistencias` (`id_asistencia`, `id_inscripcion`, `id_sesion`, `hora_entrada`, `hora_salida`, `estado`, `observaciones`, `fecha_creacion`, `fecha_actualizacion`) VALUES
(1, 1, 1, '2026-11-23 09:00:00', '2026-11-23 11:00:00', 'PRESENTE', 'Completó la sesión', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(2, 2, 1, '2026-11-23 09:00:00', '2026-11-23 11:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(3, 3, 1, '2026-11-23 09:20:00', '2026-11-23 11:00:00', 'OBSERVADO', 'Llegó 20 minutos tarde', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(4, 4, 1, '2026-11-23 09:00:00', '2026-11-23 11:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(5, 5, 1, '2026-11-23 09:00:00', '2026-11-23 10:15:00', 'OBSERVADO', 'Retiro anticipado', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(6, 6, 1, NULL, NULL, 'OBSERVADO', 'No asistió a la sesión.', '2026-11-26 16:10:14', '2026-12-11 03:30:55'),
(7, 7, 1, '2026-11-23 09:00:00', '2026-11-23 11:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(8, 8, 1, '2026-11-23 09:00:00', '2026-11-23 11:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-12-11 04:10:24'),
(9, 9, 1, '2026-11-23 09:00:00', '2026-11-23 11:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(10, 10, 1, '2026-11-23 09:00:00', '2026-11-23 11:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(11, 11, 3, '2026-11-24 14:00:00', '2026-11-24 16:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(12, 12, 3, '2026-11-24 14:00:00', '2026-11-24 16:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(13, 13, 3, '2026-11-24 14:15:00', '2026-11-24 16:00:00', 'OBSERVADO', 'Llegó 15 minutos tarde', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(14, 14, 3, '2026-11-24 14:00:00', '2026-11-24 16:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(15, 15, 3, NULL, NULL, 'AUSENTE', 'No asistió a la sesión.', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(16, 16, 3, '2026-11-24 14:00:00', '2026-11-24 15:20:00', 'OBSERVADO', 'Se retiró 40 minutos antes', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(17, 17, 3, '2026-11-24 14:00:00', '2026-11-24 16:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(18, 18, 3, '2026-11-24 14:00:00', '2026-11-24 16:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(19, 19, 3, '2026-11-24 14:00:00', '2026-11-24 16:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(20, 20, 5, '2026-11-20 10:00:00', '2026-11-20 12:00:00', 'PRESENTE', 'Completó la sesión', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(21, 21, 5, '2026-11-20 10:00:00', '2026-11-20 12:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(22, 22, 5, '2026-11-20 10:10:00', '2026-11-20 12:00:00', 'OBSERVADO', 'Llegó 10 minutos tarde', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(23, 23, 5, '2026-11-20 10:00:00', '2026-11-20 12:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(24, 24, 5, '2026-11-20 10:00:00', '2026-11-20 12:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(25, 25, 5, NULL, NULL, 'AUSENTE', 'No asistió a la sesión.', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(26, 26, 5, '2026-11-20 10:00:00', '2026-11-20 11:30:00', 'OBSERVADO', 'Retiro anticipado', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(27, 27, 5, '2026-11-20 10:00:00', '2026-11-20 12:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(28, 20, 6, '2026-11-25 10:00:00', '2026-11-25 12:00:00', 'PRESENTE', 'Completó la sesión', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(29, 21, 6, '2026-11-25 10:15:00', '2026-11-25 12:00:00', 'OBSERVADO', 'Ingresó 15 minutos tarde', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(30, 22, 6, '2026-11-25 10:00:00', '2026-11-25 12:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(31, 23, 6, NULL, NULL, 'AUSENTE', 'No ingresó a la sesión', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(32, 24, 6, '2026-11-25 10:00:00', '2026-11-25 12:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(33, 25, 6, '2026-11-25 10:00:00', '2026-11-25 12:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(34, 26, 6, '2026-11-25 10:00:00', '2026-11-25 12:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(35, 27, 6, '2026-11-25 10:00:00', '2026-11-25 12:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(36, 28, 7, '2026-11-25 15:00:00', '2026-11-25 17:00:00', 'PRESENTE', 'Completó la sesión', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(37, 29, 7, '2026-11-25 15:00:00', '2026-11-25 17:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(38, 30, 7, '2026-11-25 15:15:00', '2026-11-25 17:00:00', 'OBSERVADO', 'Llegó 15 minutos tarde', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(39, 31, 7, '2026-11-25 15:00:00', '2026-11-25 17:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(40, 32, 7, NULL, NULL, 'AUSENTE', 'No asistió a la sesión.', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(41, 33, 7, '2026-11-25 15:00:00', '2026-11-25 16:30:00', 'OBSERVADO', 'Retiro anticipado', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(42, 34, 7, '2026-11-25 15:00:00', '2026-11-25 17:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(43, 41, 11, '2026-11-16 08:00:00', '2026-11-16 10:00:00', 'PRESENTE', 'Completó la sesión', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(44, 42, 11, '2026-11-16 08:00:00', '2026-11-16 10:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(45, 43, 11, '2026-11-16 08:10:00', '2026-11-16 10:00:00', 'OBSERVADO', 'Llegó 10 minutos tarde', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(46, 44, 11, '2026-11-16 08:00:00', '2026-11-16 10:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(47, 45, 11, '2026-11-16 08:00:00', '2026-11-16 10:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(48, 46, 11, NULL, NULL, 'AUSENTE', 'No asistió a la sesión.', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(49, 47, 11, '2026-11-16 08:00:00', '2026-11-16 10:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(50, 48, 11, '2026-11-16 08:00:00', '2026-11-16 09:30:00', 'OBSERVADO', 'Retiro anticipado', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(51, 49, 11, '2026-11-16 08:00:00', '2026-11-16 10:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(52, 50, 11, '2026-11-16 08:00:00', '2026-11-16 10:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(53, 41, 12, '2026-11-23 08:00:00', '2026-11-23 10:00:00', 'PRESENTE', 'Completó la sesión', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(54, 42, 12, '2026-11-23 08:20:00', '2026-11-23 10:00:00', 'OBSERVADO', 'Ingresó 20 minutos tarde', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(55, 43, 12, '2026-11-23 08:00:00', '2026-11-23 10:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(56, 44, 12, '2026-11-23 08:00:00', '2026-11-23 10:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(57, 45, 12, NULL, NULL, 'AUSENTE', 'No ingresó a la sesión', '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(58, 46, 12, '2026-11-23 08:00:00', '2026-11-23 10:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(59, 47, 12, '2026-11-23 08:00:00', '2026-11-23 10:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(60, 48, 12, '2026-11-23 08:00:00', '2026-11-23 10:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(61, 49, 12, '2026-11-23 08:00:00', '2026-11-23 10:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32'),
(62, 50, 12, '2026-11-23 08:00:00', '2026-11-23 10:00:00', 'PRESENTE', NULL, '2026-11-26 16:10:14', '2026-11-26 16:18:32');

-- --------------------------------------------------------

--
-- Table structure for table `auditoria`
--

CREATE TABLE `auditoria` (
  `id_auditoria` int(11) NOT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `correo` varchar(120) DEFAULT NULL,
  `rol` varchar(30) DEFAULT NULL,
  `accion` varchar(60) NOT NULL,
  `modulo` varchar(60) NOT NULL,
  `id_registro` int(11) DEFAULT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `resultado` enum('EXITOSO','FALLIDO') NOT NULL,
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auditoria`
--

INSERT INTO `auditoria` (`id_auditoria`, `id_usuario`, `correo`, `rol`, `accion`, `modulo`, `id_registro`, `descripcion`, `resultado`, `fecha_creacion`) VALUES
(1, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-11-27 10:04:21'),
(2, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-11-27 10:05:32'),
(3, NULL, 'encargado@cemse.test', 'encargado', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-11-27 10:06:02'),
(4, 2, 'encargado@cemse.test', 'encargado', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-11-27 10:06:32'),
(5, 2, 'encargado@cemse.test', 'encargado', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-11-27 10:07:25'),
(6, NULL, 'encargado10@cemse.test', 'encargado', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-11-27 10:09:58'),
(7, 13, 'encargado10@cemse.test', 'encargado', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-11-27 10:10:09'),
(8, 13, 'encargado10@cemse.test', 'encargado', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-11-27 10:11:18'),
(9, 3, 'pasante@cemse.test', 'pasante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-11-27 10:11:57'),
(10, 3, 'pasante@cemse.test', 'pasante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-11-27 10:12:23'),
(11, 4, 'participante@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-11-27 10:12:54'),
(12, 4, 'participante@cemse.test', 'participante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-11-27 10:13:23'),
(13, NULL, 'administrador@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-11-27 10:14:29'),
(14, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-11-27 10:14:35'),
(15, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-11-27 10:14:37'),
(16, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-11-27 10:14:41'),
(17, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-11-27 10:14:41'),
(18, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-11-27 10:14:42'),
(19, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-11-27 10:14:42'),
(20, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-11-27 10:14:43'),
(21, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-11-27 10:14:50'),
(22, 1, 'admin@cemse.test', 'administrador', 'CANCELAR_TALLER', 'talleres', 10, 'Estado: PLANIFICADO → CANCELADO', 'EXITOSO', '2026-11-27 10:15:04'),
(23, 1, 'admin@cemse.test', 'administrador', 'REACTIVAR_TALLER', 'talleres', 10, 'Estado: CANCELADO → ACTIVO', 'EXITOSO', '2026-11-27 10:15:09'),
(24, 1, 'admin@cemse.test', 'administrador', 'CREAR_USUARIO', 'usuarios', NULL, 'Operación no completada', 'FALLIDO', '2026-11-27 10:17:14'),
(25, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-11-27 10:44:49'),
(26, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-11-27 11:15:37'),
(27, 1, 'admin@cemse.test', 'administrador', 'CANCELAR_TALLER', 'talleres', 10, 'Estado: ACTIVO → CANCELADO', 'EXITOSO', '2026-11-27 11:16:44'),
(28, 1, 'admin@cemse.test', 'administrador', 'REACTIVAR_TALLER', 'talleres', 10, 'Estado: CANCELADO → ACTIVO', 'EXITOSO', '2026-11-27 11:16:50'),
(29, 1, 'admin@cemse.test', 'administrador', 'CREAR', 'participantes', 51, 'Registro guardado correctamente', 'EXITOSO', '2026-11-27 11:24:24'),
(30, 1, 'admin@cemse.test', 'administrador', 'CREAR_USUARIO', 'usuarios', 82, 'Cuenta creada; perfil: participante', 'EXITOSO', '2026-11-27 11:24:24'),
(31, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-11-27 11:26:38'),
(32, 82, 'anderson@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-11-27 11:27:10'),
(33, 82, 'anderson@cemse.test', 'participante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-11-27 11:28:11'),
(34, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-11-27 11:28:38'),
(35, 1, 'admin@cemse.test', 'administrador', 'CREAR', 'inscripciones', 76, 'Registro guardado correctamente', 'EXITOSO', '2026-11-27 11:29:41'),
(36, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-11-27 11:30:28'),
(37, 82, 'anderson@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-11-27 11:30:50'),
(38, 82, 'anderson@cemse.test', 'participante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-11-27 11:31:19'),
(39, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-11-27 11:31:33'),
(40, 1, 'admin@cemse.test', 'administrador', 'CANCELAR_TALLER', 'talleres', 10, 'Estado: ACTIVO → CANCELADO', 'EXITOSO', '2026-11-27 11:31:47'),
(41, 1, 'admin@cemse.test', 'administrador', 'REACTIVAR_TALLER', 'talleres', 10, 'Estado: CANCELADO → ACTIVO', 'EXITOSO', '2026-11-27 11:31:55'),
(42, 1, 'admin@cemse.test', 'administrador', 'CANCELAR_TALLER', 'talleres', 10, 'Estado: ACTIVO → CANCELADO', 'EXITOSO', '2026-11-27 12:33:02'),
(43, 1, 'admin@cemse.test', 'administrador', 'REACTIVAR_TALLER', 'talleres', 10, 'Estado: CANCELADO → ACTIVO', 'EXITOSO', '2026-11-27 12:33:09'),
(44, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre del programa', 'EXITOSO', '2026-11-27 12:35:01'),
(45, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-11-29 22:44:24'),
(46, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-11-29 22:44:33'),
(47, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre del programa', 'EXITOSO', '2026-11-30 21:43:35'),
(48, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-01 14:31:55'),
(49, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-03 08:03:31'),
(50, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-03 08:03:40'),
(51, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-03 08:43:51'),
(52, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-04 08:08:05'),
(53, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-04 08:08:06'),
(54, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-04 08:08:12'),
(55, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre del programa', 'EXITOSO', '2026-12-04 08:11:48'),
(56, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-04 08:16:55'),
(57, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre del programa', 'EXITOSO', '2026-12-04 13:56:44'),
(58, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-06 22:27:43'),
(59, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre del programa', 'EXITOSO', '2026-12-06 22:57:26'),
(60, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-06 23:00:25'),
(61, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-06 23:00:32'),
(62, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-06 23:05:04'),
(63, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-06 23:05:15'),
(64, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre del programa', 'EXITOSO', '2026-12-06 23:08:26'),
(65, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-06 23:09:15'),
(66, 1, 'admin@cemse.test', 'administrador', 'CREAR', 'inscripciones', 77, 'Inscripción asignada desde participantes (taller 1)', 'EXITOSO', '2026-12-06 23:09:27'),
(67, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre del programa', 'EXITOSO', '2026-12-06 23:17:20'),
(68, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-06 23:18:03'),
(69, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-07 10:41:54'),
(70, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-07 11:29:47'),
(71, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-07 11:29:57'),
(72, 1, 'admin@cemse.test', 'administrador', 'CANCELAR_TALLER', 'talleres', 6, 'Estado: FINALIZADO → CANCELADO', 'EXITOSO', '2026-12-07 11:33:39'),
(73, 1, 'admin@cemse.test', 'administrador', 'REACTIVAR_TALLER', 'talleres', 6, 'Estado: CANCELADO → ACTIVO', 'EXITOSO', '2026-12-07 11:33:55'),
(74, 1, 'admin@cemse.test', 'administrador', 'EDITAR', 'asistencias', 57, 'Registro guardado correctamente', 'EXITOSO', '2026-12-07 11:35:20'),
(75, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-07 11:37:19'),
(76, 2, 'encargado@cemse.test', 'encargado', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-07 11:37:41'),
(77, 2, 'encargado@cemse.test', 'encargado', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-07 11:38:17'),
(78, 3, 'pasante@cemse.test', 'pasante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-07 11:38:37'),
(79, 3, 'pasante@cemse.test', 'pasante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-07 11:39:23'),
(80, NULL, 'participante@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-07 11:39:41'),
(81, 4, 'participante@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-07 11:39:47'),
(82, 4, 'participante@cemse.test', 'participante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-07 11:41:52'),
(83, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-10 08:15:46'),
(84, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-10 08:15:53'),
(85, NULL, 'andersonarismendi@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-10 23:23:39'),
(86, 82, 'anderson@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-10 23:23:46'),
(87, 82, 'anderson@cemse.test', 'participante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-10 23:24:03'),
(88, 82, 'anderson@cemse.test', 'participante', 'RECUPERAR_CONTRASENA', 'acceso', 82, 'Contraseña restablecida (automática)', 'EXITOSO', '2026-12-10 23:25:14'),
(89, 82, 'anderson@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-10 23:25:37'),
(90, 82, 'anderson@cemse.test', 'participante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-10 23:25:54'),
(91, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 00:57:21'),
(92, 1, 'admin@cemse.test', 'administrador', 'CREAR_USUARIO', 'usuarios', NULL, 'Operación no completada', 'FALLIDO', '2026-12-11 01:06:22'),
(93, 1, 'admin@cemse.test', 'administrador', 'CREAR_USUARIO', 'usuarios', NULL, 'Operación no completada', 'FALLIDO', '2026-12-11 01:06:51'),
(94, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-11 01:07:44'),
(95, NULL, 'participante5@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:08:16'),
(96, NULL, 'participante5@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:08:23'),
(97, NULL, 'participante5@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:08:25'),
(98, NULL, 'participante5@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:08:25'),
(99, NULL, 'participante5@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:08:26'),
(100, NULL, 'participante5@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:08:26'),
(101, NULL, 'participante5@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:08:27'),
(102, NULL, 'participante5@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:08:27'),
(103, NULL, 'participante5@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:08:28'),
(104, NULL, 'participante5@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:08:28'),
(105, NULL, 'participante05@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:10:30'),
(106, NULL, 'participante5@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:10:34'),
(107, NULL, 'participante5@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:10:36'),
(108, NULL, 'participante5@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:10:36'),
(109, NULL, 'participante5@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:10:37'),
(110, NULL, 'participante5@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:10:37'),
(111, NULL, 'participante5@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:10:50'),
(112, NULL, 'participante5@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:11:13'),
(113, NULL, 'participante5@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:11:15'),
(114, NULL, 'participante5@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:11:16'),
(115, 77, 'participante5@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 01:11:18'),
(116, 77, 'participante5@cemse.test', 'participante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-11 01:14:31'),
(117, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 01:35:59'),
(118, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre del programa', 'EXITOSO', '2026-12-11 01:42:56'),
(119, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 01:43:59'),
(120, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre del programa', 'EXITOSO', '2026-12-11 01:55:01'),
(121, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 01:56:27'),
(122, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 01:56:31'),
(123, 1, 'admin@cemse.test', 'administrador', 'EXPORTAR_REPORTE', 'reportes', NULL, 'Reporte CSV guardado', 'EXITOSO', '2026-12-11 01:58:41'),
(124, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre del programa', 'EXITOSO', '2026-12-11 02:14:32'),
(125, NULL, 'admin@cense,test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 02:16:57'),
(126, NULL, 'admin@cense.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 02:17:15'),
(127, NULL, 'admin@cense.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 02:17:17'),
(128, NULL, 'admin@cense.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 02:17:17'),
(129, NULL, 'admin@cense.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 02:17:18'),
(130, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 02:17:23'),
(131, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-11 02:36:55'),
(132, 2, 'encargado@cemse.test', 'encargado', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 02:37:08'),
(133, 2, 'encargado@cemse.test', 'encargado', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-11 02:38:45'),
(134, NULL, 'pasante@cemse.test', 'pasante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 02:38:58'),
(135, 3, 'pasante@cemse.test', 'pasante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 02:39:02'),
(136, 3, 'pasante@cemse.test', 'pasante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre del programa', 'EXITOSO', '2026-12-11 02:39:17'),
(137, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 02:40:58'),
(138, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 02:41:06'),
(139, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre del programa', 'EXITOSO', '2026-12-11 02:52:54'),
(140, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 02:54:12'),
(141, 1, 'admin@cemse.test', 'administrador', 'CREAR', 'instituciones', 31, 'Registro guardado correctamente', 'EXITOSO', '2026-12-11 02:56:18'),
(142, 1, 'admin@cemse.test', 'administrador', 'ELIMINAR', 'instituciones', 31, 'Registro eliminado', 'EXITOSO', '2026-12-11 02:56:41'),
(143, 1, 'admin@cemse.test', 'administrador', 'EXPORTAR_REPORTE', 'reportes', NULL, 'Reporte Excel (.xlsx) con tablas guardado', 'EXITOSO', '2026-12-11 02:58:14'),
(144, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-11 03:00:49'),
(145, NULL, 'anderson@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 03:01:05'),
(146, NULL, 'anderson@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 03:01:10'),
(147, NULL, 'anderson@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 03:01:12'),
(148, NULL, 'anderson@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 03:01:34'),
(149, 82, 'anderson@cemse.test', 'participante', 'RECUPERAR_CONTRASENA', 'acceso', 82, 'Contraseña restablecida (automática)', 'EXITOSO', '2026-12-11 03:03:16'),
(150, 82, 'anderson@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 03:04:15'),
(151, 82, 'anderson@cemse.test', 'participante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-11 03:04:41'),
(152, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 03:04:52'),
(153, 1, 'admin@cemse.test', 'administrador', 'EDITAR', 'participantes', 51, 'Registro guardado correctamente', 'EXITOSO', '2026-12-11 03:07:39'),
(154, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-11 03:07:43'),
(155, 82, 'anderson@cemse.test', 'participante', 'RECUPERAR_CONTRASENA', 'acceso', 82, 'Contraseña restablecida (automática)', 'EXITOSO', '2026-12-11 03:08:05'),
(156, 82, 'anderson@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 03:08:10'),
(157, 82, 'anderson@cemse.test', 'participante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-11 03:08:43'),
(158, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 03:08:55'),
(159, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 03:09:00'),
(160, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 03:20:21'),
(161, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 03:20:27'),
(162, 1, 'admin@cemse.test', 'administrador', 'EDITAR', 'participantes', 51, 'Registro guardado correctamente', 'EXITOSO', '2026-12-11 03:22:51'),
(163, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-11 03:22:58'),
(164, 82, 'anderson@cemse.test', 'participante', 'RECUPERAR_CONTRASENA', 'acceso', 82, 'Contraseña restablecida (automática)', 'EXITOSO', '2026-12-11 03:23:17'),
(165, 82, 'anderson@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 03:23:21'),
(166, 82, 'anderson@cemse.test', 'participante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-11 03:24:50'),
(167, 82, 'anderson@cemse.test', 'participante', 'RECUPERAR_CONTRASENA', 'acceso', 82, 'Contraseña restablecida (manual)', 'EXITOSO', '2026-12-11 03:25:18'),
(168, 82, 'anderson@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 03:25:25'),
(169, 82, 'anderson@cemse.test', 'participante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-11 03:25:37'),
(170, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 03:25:47'),
(171, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-11 03:27:37'),
(172, 2, 'encargado@cemse.test', 'encargado', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 03:27:48'),
(173, 2, 'encargado@cemse.test', 'encargado', 'EDITAR', 'encargados', 1, 'Actualización de foto de perfil propia', 'EXITOSO', '2026-12-11 03:28:44'),
(174, 2, 'encargado@cemse.test', 'encargado', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-11 03:30:22'),
(175, 3, 'pasante@cemse.test', 'pasante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 03:30:37'),
(176, 3, 'pasante@cemse.test', 'pasante', 'ASISTENCIA_OBSERVADO', 'control', 6, 'Sesión 1; inscripción 6', 'EXITOSO', '2026-12-11 03:30:55'),
(177, 3, 'pasante@cemse.test', 'pasante', 'ASISTENCIA_SALIDA', 'control', NULL, 'Sesión 1; inscripción 6', 'FALLIDO', '2026-12-11 03:31:45'),
(178, 3, 'pasante@cemse.test', 'pasante', 'ASISTENCIA_ENTRADA', 'control', NULL, 'Sesión 1; inscripción 6', 'FALLIDO', '2026-12-11 03:31:53'),
(179, 3, 'pasante@cemse.test', 'pasante', 'ASISTENCIA_OBSERVADO', 'control', 8, 'Sesión 1; inscripción 8', 'EXITOSO', '2026-12-11 03:31:58'),
(180, 3, 'pasante@cemse.test', 'pasante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre del programa', 'EXITOSO', '2026-12-11 03:46:42'),
(181, 3, 'pasante@cemse.test', 'pasante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 03:49:25'),
(182, 3, 'pasante@cemse.test', 'pasante', 'CORREGIR_ASISTENCIA', 'control', 8, 'Sesión 1; inscripción 8 -> PENDIENTE', 'EXITOSO', '2026-12-11 03:49:59'),
(183, 3, 'pasante@cemse.test', 'pasante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-11 03:51:15'),
(184, NULL, 'pasante@cemse.test', 'pasante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 04:07:38'),
(185, 3, 'pasante@cemse.test', 'pasante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 04:07:43'),
(186, 3, 'pasante@cemse.test', 'pasante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-11 04:08:18'),
(187, 3, 'pasante@cemse.test', 'pasante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 04:09:33'),
(188, 3, 'pasante@cemse.test', 'pasante', 'CORREGIR_ASISTENCIA', 'control', 8, 'Sesión 1; inscripción 8 -> PRESENTE', 'EXITOSO', '2026-12-11 04:10:24'),
(189, 3, 'pasante@cemse.test', 'pasante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 04:15:12'),
(190, 3, 'pasante@cemse.test', 'pasante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre del programa', 'EXITOSO', '2026-12-11 04:15:29'),
(191, 3, 'pasante@cemse.test', 'pasante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 04:17:44'),
(192, 3, 'pasante@cemse.test', 'pasante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre del programa', 'EXITOSO', '2026-12-11 04:18:21'),
(193, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-11 08:15:10'),
(194, 82, 'anderson@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 08:15:36'),
(195, 82, 'anderson@cemse.test', 'participante', 'EDITAR', 'participantes', 51, 'Actualización de foto de perfil propia', 'EXITOSO', '2026-12-11 08:15:53'),
(196, 82, 'anderson@cemse.test', 'participante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-11 08:16:53'),
(197, 82, 'anderson@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 08:17:05'),
(198, 82, 'anderson@cemse.test', 'participante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-11 08:17:58'),
(199, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-11 08:18:12'),
(200, 1, 'admin@cemse.test', 'administrador', 'EDITAR', 'participantes', 51, 'Registro guardado correctamente', 'EXITOSO', '2026-12-11 08:19:05'),
(201, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-12 19:31:59'),
(202, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-12 19:32:29'),
(203, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-12 19:32:36'),
(204, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre del programa', 'EXITOSO', '2026-12-12 19:39:17'),
(205, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-12 22:46:12'),
(206, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-12 22:54:08'),
(207, 2, 'encargado@cemse.test', 'encargado', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-12 22:54:22'),
(208, 2, 'encargado@cemse.test', 'encargado', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-12 22:54:37'),
(209, 82, 'anderson@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-12 22:54:53'),
(210, 82, 'anderson@cemse.test', 'participante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-12 22:55:00'),
(211, 2, 'encargado@cemse.test', 'encargado', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-12 22:55:26'),
(212, 2, 'encargado@cemse.test', 'encargado', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-12 22:59:47'),
(213, 3, 'pasante@cemse.test', 'pasante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-12 22:59:59'),
(214, 3, 'pasante@cemse.test', 'pasante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-12 23:00:17'),
(215, 4, 'participante@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-12 23:00:32'),
(216, 4, 'participante@cemse.test', 'participante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-12 23:00:55'),
(217, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-13 09:46:06'),
(218, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-13 09:46:10'),
(219, NULL, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-13 09:50:56'),
(220, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-13 09:51:05'),
(221, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-13 09:52:49'),
(222, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-13 13:34:24'),
(223, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-13 13:37:00'),
(224, 2, 'encargado@cemse.test', 'encargado', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-13 13:37:20'),
(225, 2, 'encargado@cemse.test', 'encargado', 'CERRAR_SESION', 'acceso', NULL, 'Cierre del programa', 'EXITOSO', '2026-12-13 14:02:32'),
(226, 2, 'encargado@cemse.test', 'encargado', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-13 14:06:18'),
(227, 2, 'encargado@cemse.test', 'encargado', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-13 14:08:23'),
(228, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-13 14:08:43'),
(229, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-13 14:13:27'),
(230, NULL, 'encargado@cemse.test', 'pasante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-13 14:13:45'),
(231, NULL, 'encargado@cemse.test', 'pasante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-13 14:13:49'),
(232, NULL, 'encargado@cemse.test', 'pasante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-13 14:13:50'),
(233, NULL, 'encargado@cemse.test', 'pasante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-13 14:13:52'),
(234, 3, 'pasante@cemse.test', 'pasante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-13 14:14:04'),
(235, 3, 'pasante@cemse.test', 'pasante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-13 14:14:52'),
(236, NULL, 'paticipante@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-13 14:15:13'),
(237, 4, 'participante@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-13 14:15:26'),
(238, 4, 'participante@cemse.test', 'participante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre del programa', 'EXITOSO', '2026-12-13 14:16:31'),
(239, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-14 09:01:29'),
(240, 1, 'admin@cemse.test', 'administrador', 'EDITAR', 'participantes', 51, 'Registro guardado correctamente', 'EXITOSO', '2026-12-14 09:03:03'),
(241, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-14 09:04:22'),
(242, NULL, 'anderson@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-14 09:04:33'),
(243, 82, 'anderson@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-14 09:04:37'),
(244, 82, 'anderson@cemse.test', 'participante', 'EDITAR', 'participantes', 51, 'Actualización de foto de perfil propia', 'EXITOSO', '2026-12-14 09:06:35'),
(245, 82, 'anderson@cemse.test', 'participante', 'EDITAR', 'participantes', 51, 'Actualización de foto de perfil propia', 'EXITOSO', '2026-12-14 09:06:49'),
(246, 82, 'anderson@cemse.test', 'participante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-14 09:07:31'),
(247, 2, 'encargado@cemse.test', 'encargado', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-14 09:07:49'),
(248, 2, 'encargado@cemse.test', 'encargado', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-14 09:10:21'),
(249, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-14 10:21:32'),
(250, 1, 'admin@cemse.test', 'administrador', 'EXPORTAR_REPORTE', 'reportes', NULL, 'Reporte Excel (.xlsx) con tablas guardado', 'EXITOSO', '2026-12-14 10:29:03'),
(251, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-14 10:38:43'),
(252, NULL, 'anderson@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-14 10:40:08'),
(253, NULL, 'anderson@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-14 10:40:22'),
(254, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-14 10:41:08'),
(255, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-14 10:49:26'),
(256, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-14 14:38:56'),
(257, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre del programa', 'EXITOSO', '2026-12-14 15:06:40'),
(258, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-14 15:08:24'),
(259, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-14 15:08:38'),
(260, 82, 'anderson@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-14 15:08:48'),
(261, 82, 'anderson@cemse.test', 'participante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-14 15:12:43'),
(262, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-14 15:13:36'),
(263, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-14 15:14:22'),
(264, NULL, 'encargado@cemse.test', 'acceso', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-14 15:15:10'),
(265, 2, 'encargado@cemse.test', 'encargado', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-14 15:15:16'),
(266, 2, 'encargado@cemse.test', 'encargado', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-14 15:15:48'),
(267, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-14 15:16:03'),
(268, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-14 15:30:00'),
(269, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-14 15:40:27'),
(270, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-14 15:41:51'),
(271, NULL, 'admin@cemse.test', 'acceso', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-14 15:51:53'),
(272, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-14 15:51:57'),
(273, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-14 15:53:42'),
(274, NULL, 'admin@cemse.test', 'acceso', 'INICIAR_SESION', 'acceso', NULL, 'Credenciales o vínculo no válidos', 'FALLIDO', '2026-12-14 16:00:38'),
(275, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-14 16:00:43'),
(276, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-14 16:08:03'),
(277, 82, 'anderson@cemse.test', 'participante', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-14 16:08:18'),
(278, 82, 'anderson@cemse.test', 'participante', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-14 16:10:31'),
(279, 1, 'admin@cemse.test', 'administrador', 'INICIAR_SESION', 'acceso', NULL, 'Acceso correcto', 'EXITOSO', '2026-12-14 16:10:40'),
(280, 1, 'admin@cemse.test', 'administrador', 'EXPORTAR_REPORTE', 'reportes', NULL, 'Reporte Excel (.xlsx) con tablas guardado', 'EXITOSO', '2026-12-14 16:11:12'),
(281, 1, 'admin@cemse.test', 'administrador', 'CERRAR_SESION', 'acceso', NULL, 'Cierre de sesión', 'EXITOSO', '2026-12-14 16:45:42');

-- --------------------------------------------------------

--
-- Table structure for table `encargados`
--

CREATE TABLE `encargados` (
  `id_encargado` int(11) NOT NULL,
  `nombres` varchar(80) NOT NULL,
  `apellido_paterno` varchar(60) NOT NULL,
  `apellido_materno` varchar(60) DEFAULT NULL,
  `ci` varchar(20) NOT NULL,
  `cargo` varchar(80) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `correo` varchar(120) DEFAULT NULL,
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_actualizacion` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `encargados`
--

INSERT INTO `encargados` (`id_encargado`, `nombres`, `apellido_paterno`, `apellido_materno`, `ci`, `cargo`, `telefono`, `correo`, `fecha_creacion`, `fecha_actualizacion`) VALUES
(1, 'Carlos Daniel', 'Quispe', 'Mamani', '14852736', 'Encargado de computación', '71258364', 'carlos@cemse.test', '2026-11-26 08:52:31', '2026-11-26 17:45:16'),
(2, 'Diego Alejandro', 'Vargas', 'Rojas', '9364812', 'Encargado de robótica', '69842715', 'diego@cemse.test', '2026-11-26 08:54:40', '2026-11-26 17:45:16'),
(3, 'Gabriela', 'Mendoza', 'Flores', '12589743', 'Coordinadora de psicología', '76519382', 'gabriela@cemse.test', '2026-11-26 08:55:45', '2026-11-26 17:45:16'),
(4, 'Mauricio', 'Salazar', 'Condori', '8763521', 'Encargado de emprendimiento', '62481953', 'mauricio@cemse.test', '2026-11-26 08:56:38', '2026-11-26 17:45:16'),
(5, 'Andrea Lucía', 'Morales', 'Cruz', '15264839', 'Encargada de educación financiera', '73826491', 'andrea@cemse.test', '2026-11-26 08:57:51', '2026-11-26 17:45:16'),
(6, 'Daniela', 'Fernández', 'Choque', '10472956', 'Encargada de idiomas', '68153927', 'daniela@cemse.test', '2026-11-26 08:59:29', '2026-11-26 17:45:16'),
(7, 'Rodrigo', 'Gutiérrez', 'Lima', '7953814', 'Coordinador de liderazgo', '71948263', 'rodrigo@cemse.test', '2026-11-26 09:09:03', '2026-11-26 17:45:16'),
(8, 'Valeria', 'Romero', 'Aguilar', '13692587', 'Encargada de diseño gráfico', '65729418', 'valeria@cemse.test', '2026-11-26 09:09:49', '2026-11-26 17:45:16'),
(9, 'Sebastián', 'Paredes', 'Apaza', '11284653', 'Encargado de educación ambiental', '78416295', 'sebastian@cemse.test', '2026-11-26 09:11:00', '2026-11-26 17:45:16'),
(10, 'Marcela', 'Torrez', 'Huanca', '98567442', 'Orientadora vocacional', '69283741', 'marcela@cemse.test', '2026-11-26 09:11:31', '2026-11-26 17:45:16');

-- --------------------------------------------------------

--
-- Table structure for table `inscripciones`
--

CREATE TABLE `inscripciones` (
  `id_inscripcion` int(11) NOT NULL,
  `id_participante` int(11) NOT NULL,
  `id_taller` int(11) NOT NULL,
  `estado` enum('INSCRITO','CANCELADO','FINALIZADO') NOT NULL DEFAULT 'INSCRITO',
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_actualizacion` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `inscripciones`
--

INSERT INTO `inscripciones` (`id_inscripcion`, `id_participante`, `id_taller`, `estado`, `fecha_creacion`, `fecha_actualizacion`) VALUES
(1, 1, 1, 'INSCRITO', '2026-11-26 10:52:09', '2026-11-26 10:52:09'),
(2, 2, 1, 'INSCRITO', '2026-11-26 10:52:33', '2026-11-26 10:52:33'),
(3, 3, 1, 'INSCRITO', '2026-11-26 10:53:04', '2026-11-26 10:53:04'),
(4, 4, 1, 'INSCRITO', '2026-11-26 10:53:19', '2026-11-26 10:53:19'),
(5, 5, 1, 'INSCRITO', '2026-11-26 10:54:10', '2026-11-26 10:54:10'),
(6, 6, 1, 'INSCRITO', '2026-11-26 10:54:18', '2026-11-26 10:54:18'),
(7, 7, 1, 'INSCRITO', '2026-11-26 10:54:29', '2026-11-26 10:54:29'),
(8, 8, 1, 'INSCRITO', '2026-11-26 10:54:42', '2026-11-26 10:54:42'),
(9, 9, 1, 'INSCRITO', '2026-11-26 10:55:02', '2026-11-26 10:55:02'),
(10, 10, 1, 'INSCRITO', '2026-11-26 10:55:14', '2026-11-26 10:55:14'),
(11, 11, 2, 'INSCRITO', '2026-11-26 10:55:45', '2026-11-26 10:55:45'),
(12, 12, 2, 'INSCRITO', '2026-11-26 10:56:01', '2026-11-26 10:56:01'),
(13, 13, 2, 'INSCRITO', '2026-11-26 10:57:52', '2026-11-26 10:57:52'),
(14, 14, 2, 'INSCRITO', '2026-11-26 10:58:05', '2026-11-26 10:58:05'),
(15, 15, 2, 'INSCRITO', '2026-11-26 10:58:18', '2026-11-26 10:58:18'),
(16, 16, 2, 'INSCRITO', '2026-11-26 10:58:30', '2026-11-26 10:58:30'),
(17, 17, 2, 'INSCRITO', '2026-11-26 10:58:44', '2026-11-26 10:58:44'),
(18, 18, 2, 'INSCRITO', '2026-11-26 10:58:57', '2026-11-26 10:58:57'),
(19, 19, 2, 'INSCRITO', '2026-11-26 10:59:08', '2026-11-26 10:59:08'),
(20, 20, 3, 'INSCRITO', '2026-11-26 10:59:41', '2026-11-26 10:59:41'),
(21, 21, 3, 'INSCRITO', '2026-11-26 11:00:20', '2026-11-26 11:00:20'),
(22, 22, 3, 'INSCRITO', '2026-11-26 11:00:38', '2026-11-26 11:00:38'),
(23, 23, 3, 'INSCRITO', '2026-11-26 11:00:54', '2026-11-26 11:00:54'),
(24, 24, 3, 'INSCRITO', '2026-11-26 11:01:06', '2026-11-26 11:01:06'),
(25, 25, 3, 'INSCRITO', '2026-11-26 11:01:19', '2026-11-26 11:01:19'),
(26, 26, 3, 'INSCRITO', '2026-11-26 11:01:49', '2026-11-26 11:01:49'),
(27, 27, 3, 'INSCRITO', '2026-11-26 11:02:06', '2026-11-26 11:02:06'),
(28, 28, 4, 'INSCRITO', '2026-11-26 11:02:25', '2026-11-26 11:02:25'),
(29, 29, 4, 'INSCRITO', '2026-11-26 11:02:41', '2026-11-26 11:02:41'),
(30, 30, 4, 'INSCRITO', '2026-11-26 11:03:34', '2026-11-26 11:03:34'),
(31, 31, 4, 'INSCRITO', '2026-11-26 11:03:48', '2026-11-26 11:03:48'),
(32, 32, 4, 'INSCRITO', '2026-11-26 11:04:02', '2026-11-26 11:04:02'),
(33, 33, 4, 'INSCRITO', '2026-11-26 11:04:23', '2026-11-26 11:04:23'),
(34, 34, 4, 'INSCRITO', '2026-11-26 11:04:43', '2026-11-26 11:04:43'),
(35, 35, 5, 'INSCRITO', '2026-11-26 11:05:40', '2026-11-26 11:05:40'),
(36, 36, 5, 'INSCRITO', '2026-11-26 11:05:51', '2026-11-26 11:05:51'),
(37, 37, 5, 'INSCRITO', '2026-11-26 11:06:04', '2026-11-26 11:06:04'),
(38, 38, 5, 'INSCRITO', '2026-11-26 11:06:21', '2026-11-26 11:06:21'),
(39, 39, 5, 'INSCRITO', '2026-11-26 11:06:33', '2026-11-26 11:06:33'),
(40, 40, 5, 'INSCRITO', '2026-11-26 11:06:47', '2026-11-26 11:06:47'),
(41, 41, 6, 'INSCRITO', '2026-11-26 11:07:05', '2026-11-26 11:07:05'),
(42, 42, 6, 'INSCRITO', '2026-11-26 11:07:28', '2026-11-26 11:07:28'),
(43, 43, 6, 'INSCRITO', '2026-11-26 11:08:17', '2026-11-26 11:08:17'),
(44, 44, 6, 'INSCRITO', '2026-11-26 11:08:27', '2026-11-26 11:08:27'),
(45, 45, 6, 'INSCRITO', '2026-11-26 11:08:36', '2026-11-26 11:08:36'),
(46, 46, 6, 'INSCRITO', '2026-11-26 11:08:49', '2026-11-26 11:08:49'),
(47, 47, 6, 'INSCRITO', '2026-11-26 11:09:01', '2026-11-26 11:09:01'),
(48, 48, 6, 'INSCRITO', '2026-11-26 11:09:15', '2026-11-26 11:09:15'),
(49, 49, 6, 'INSCRITO', '2026-11-26 11:09:28', '2026-11-26 11:09:28'),
(50, 50, 6, 'INSCRITO', '2026-11-26 11:09:37', '2026-11-26 11:09:37'),
(51, 1, 7, 'INSCRITO', '2026-11-26 11:10:05', '2026-11-26 11:10:05'),
(52, 2, 7, 'INSCRITO', '2026-11-26 11:10:24', '2026-11-26 11:10:24'),
(53, 11, 7, 'INSCRITO', '2026-11-26 11:11:25', '2026-11-26 11:11:25'),
(54, 12, 7, 'INSCRITO', '2026-11-26 11:12:23', '2026-11-26 11:12:23'),
(55, 20, 7, 'INSCRITO', '2026-11-26 11:12:43', '2026-11-26 11:12:43'),
(56, 21, 7, 'INSCRITO', '2026-11-26 11:13:04', '2026-11-26 11:13:04'),
(57, 28, 7, 'INSCRITO', '2026-11-26 11:14:28', '2026-11-26 11:14:28'),
(58, 29, 7, 'INSCRITO', '2026-11-26 11:14:54', '2026-11-26 11:14:54'),
(59, 3, 8, 'INSCRITO', '2026-11-26 11:15:24', '2026-11-26 11:15:24'),
(60, 4, 8, 'INSCRITO', '2026-11-26 11:15:40', '2026-11-26 11:15:40'),
(61, 13, 8, 'INSCRITO', '2026-11-26 11:15:56', '2026-11-26 11:15:56'),
(62, 14, 8, 'INSCRITO', '2026-11-26 11:17:17', '2026-11-26 11:17:17'),
(63, 22, 8, 'INSCRITO', '2026-11-26 11:17:39', '2026-11-26 11:17:39'),
(64, 23, 8, 'INSCRITO', '2026-11-26 11:17:59', '2026-11-26 11:17:59'),
(65, 30, 8, 'INSCRITO', '2026-11-26 11:18:21', '2026-11-26 11:18:21'),
(66, 5, 9, 'INSCRITO', '2026-11-26 11:19:18', '2026-11-26 11:19:18'),
(67, 6, 9, 'INSCRITO', '2026-11-26 11:20:00', '2026-11-26 11:20:00'),
(68, 15, 9, 'INSCRITO', '2026-11-26 11:20:36', '2026-11-26 11:20:36'),
(69, 16, 9, 'INSCRITO', '2026-11-26 11:20:57', '2026-11-26 11:20:57'),
(70, 41, 9, 'INSCRITO', '2026-11-26 11:21:11', '2026-11-26 11:21:11'),
(71, 7, 10, 'INSCRITO', '2026-11-26 11:21:33', '2026-11-26 11:21:33'),
(72, 8, 10, 'INSCRITO', '2026-11-26 11:21:56', '2026-11-26 11:21:56'),
(73, 17, 10, 'INSCRITO', '2026-11-26 11:22:16', '2026-11-26 11:22:16'),
(74, 24, 10, 'INSCRITO', '2026-11-26 11:22:34', '2026-11-26 11:22:34'),
(75, 42, 10, 'INSCRITO', '2026-11-26 11:22:44', '2026-11-26 11:22:44'),
(76, 51, 8, 'INSCRITO', '2026-11-27 11:29:41', '2026-11-27 11:29:41'),
(77, 51, 1, 'INSCRITO', '2026-12-06 23:09:27', '2026-12-06 23:09:27');

-- --------------------------------------------------------

--
-- Table structure for table `instituciones`
--

CREATE TABLE `instituciones` (
  `id_institucion` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `sigla` varchar(30) DEFAULT NULL,
  `correo` varchar(120) DEFAULT NULL,
  `telefono_referencia` varchar(20) DEFAULT NULL,
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_actualizacion` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `instituciones`
--

INSERT INTO `instituciones` (`id_institucion`, `nombre`, `sigla`, `correo`, `telefono_referencia`, `fecha_creacion`, `fecha_actualizacion`) VALUES
(1, 'Universidad Franz Tamayo', 'UNIFRANZ', 'informaciones.lp@unifranz.edu.bo', '+591 2 2487700', '2026-11-24 20:45:00', '2026-12-11 02:16:06'),
(2, 'Universidad Mayor de San Andrés', 'UMSA', 'bienestar.estudiantil@umsa.bo', '+591 2 2441570', '2026-11-26 08:14:04', '2026-12-11 02:16:06'),
(3, 'Universidad Pública de El Alto', 'UPEA', 'vinculacion@upea.edu.bo', '+591 2 2844177', '2026-11-26 08:14:18', '2026-12-11 02:16:06'),
(4, 'Universidad Central', 'UNICEN', 'contacto.lp@unicen.edu.bo', '+591 2 2442990', '2026-11-26 08:14:29', '2026-12-11 02:16:06'),
(5, 'Universidad Privada del Valle', 'UNIVALLE', 'pasantias.lp@univalle.edu', '+591 2 2001800', '2026-11-26 08:14:49', '2026-12-11 02:16:06'),
(6, 'Universidad Católica Boliviana', 'UCB', 'pasantias.lpz@ucb.edu.bo', '+591 2 2782222', '2026-11-26 08:15:04', '2026-12-11 02:16:06'),
(7, 'Universidad Tecnológica Privada de Santa Cruz', 'UTEPSA', 'extension@utepsa.edu', '+591 3 3639000', '2026-11-26 08:15:36', '2026-12-11 02:16:06'),
(8, 'Universidad Privada Boliviana', 'UPB', 'admisiones.lp@upb.edu', '+591 2 2165700', '2026-11-26 08:15:51', '2026-12-11 02:16:06'),
(9, 'Universidad Mayor de San Simón', 'UMSS', 'extension@umss.edu.bo', '+591 4 4525161', '2026-11-26 08:16:01', '2026-12-11 02:16:06'),
(10, 'Universidad Tecnológica de Cochabamba', 'UCATEC', 'contacto@ucatec.edu.bo', '+591 4 4200406', '2026-11-26 08:16:16', '2026-12-11 02:16:06'),
(11, 'Gobierno Autónomo Municipal de La Paz', 'GAMLP', 'educacion@lapaz.bo', '+591 2 2650000', '2026-11-26 08:16:58', '2026-12-11 02:16:06'),
(12, 'Gobierno Autónomo Municipal de El Alto', 'GAMEA', 'educacion@elalto.gob.bo', '+591 2 2834400', '2026-11-26 08:17:17', '2026-12-11 02:16:06'),
(13, 'Gobierno Autónomo Municipal de Santa Cruz de la Sierra', 'GAMSCS', 'educacion@gmsantacruz.gob.bo', '+591 3 3338596', '2026-11-26 08:17:30', '2026-12-11 02:16:06'),
(14, 'Dirección Departamental de Educación de La Paz', 'DDE LP', 'contacto@ddelapaz.gob.bo', '+591 2 2440512', '2026-11-26 08:17:58', '2026-12-11 02:16:06'),
(15, 'Dirección Departamental de Educación de Cochabamba', 'DDE CBBA', 'contacto@ddecochabamba.gob.bo', '+591 4 4228761', '2026-11-26 08:18:31', '2026-12-11 02:16:06'),
(16, 'Fundación Munasim Kullakita', 'FMK', 'contacto@munasimkullakita.org', '+591 2 2823140', '2026-11-26 08:19:21', '2026-12-11 02:16:06'),
(17, 'Fundación ENDA El Alto', 'ENDA', 'contacto@endaelalto.org.bo', '+591 2 2821955', '2026-11-26 08:19:35', '2026-12-11 02:16:06'),
(18, 'Fundación Kallpa', 'KALLPA', 'info@fundacionkallpa.org.bo', '+591 2 2418320', '2026-11-26 08:19:47', '2026-12-11 02:16:06'),
(19, 'ChildFund Bolivia', 'CHILDFUND', 'bolivia@childfund.org', '+591 2 2796800', '2026-11-26 08:19:59', '2026-12-11 02:16:06'),
(20, 'Visión Mundial Bolivia', 'WORLD VISION', 'contacto_bolivia@wvi.org', '+591 2 2798800', '2026-11-26 08:20:14', '2026-12-11 02:16:06'),
(21, 'Cáritas Bolivia', 'CARITAS', 'secretaria@caritasbolivia.org', '+591 2 2406220', '2026-11-26 08:21:49', '2026-12-11 02:16:06'),
(22, 'Save the Children', 'SCI', 'bolivia@savethechildren.org', '+591 2 2774560', '2026-11-26 08:21:59', '2026-12-11 02:16:06'),
(23, 'Comisión Episcopal de Educación', 'CEE', 'educacion@cee.org.bo', '+591 2 2406790', '2026-11-26 08:22:10', '2026-12-11 02:16:06'),
(24, 'Fundación InteRed', 'INTERED', 'bolivia@intered.org', '+591 2 2415920', '2026-11-26 08:22:22', '2026-12-11 02:16:06'),
(25, 'Fe y Alegría Bolivia', 'FYA', 'nacional@feyalegria.edu.bo', '+591 2 2406690', '2026-11-26 08:22:34', '2026-12-11 02:16:06'),
(26, 'Fundación Gaia Pacha', 'GAIA PACHA', 'contacto@gaiapacha.org', '+591 4 4451290', '2026-11-26 08:22:45', '2026-12-11 02:16:06'),
(27, 'Instituto de Formación Femenina Integra', 'IFFI', 'contacto@iffi.org.bo', '+591 4 4282410', '2026-11-26 08:23:38', '2026-12-11 02:16:06'),
(28, 'Manq\'a', 'MANQA', 'info@manqa.org', '+591 2 2824610', '2026-11-26 08:23:49', '2026-12-11 02:16:06'),
(29, 'Servicio de Liechtenstein para el Desarrollo', 'LED', 'bolivia@led.li', '+591 2 2794315', '2026-11-26 08:24:04', '2026-12-11 02:16:06'),
(30, 'Agencia Extremeña de Cooperación Internacional para el Desarrollo', 'AEXCID', 'cooperacion.bolivia@aexcid.es', '+591 2 2431890', '2026-11-26 08:24:18', '2026-12-11 02:16:06');

-- --------------------------------------------------------

--
-- Table structure for table `participantes`
--

CREATE TABLE `participantes` (
  `id_participante` int(11) NOT NULL,
  `nombres` varchar(80) NOT NULL,
  `apellido_paterno` varchar(60) NOT NULL,
  `apellido_materno` varchar(60) DEFAULT NULL,
  `ci` varchar(20) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `estado` enum('ACTIVO','INACTIVO') NOT NULL DEFAULT 'ACTIVO',
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_actualizacion` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `participantes`
--

INSERT INTO `participantes` (`id_participante`, `nombres`, `apellido_paterno`, `apellido_materno`, `ci`, `telefono`, `estado`, `fecha_creacion`, `fecha_actualizacion`) VALUES
(1, 'Santiago', 'Mamani', 'Flores', '13572846', NULL, 'ACTIVO', '2026-11-26 10:23:15', '2026-11-26 10:23:15'),
(2, 'Lucía', 'Quispe', 'Vargas', '8274193', NULL, 'ACTIVO', '2026-11-26 10:23:58', '2026-11-26 10:23:58'),
(3, 'Joaquín', 'Rojas', 'Condori', '14958362', NULL, 'ACTIVO', '2026-11-26 10:24:21', '2026-11-26 10:24:21'),
(4, 'María Fernanda', 'Mendoza', 'Cruz', '10628475', NULL, 'ACTIVO', '2026-11-26 10:24:50', '2026-11-26 10:24:50'),
(5, 'Samuel', 'Apaza', 'Morales', '9538271', NULL, 'ACTIVO', '2026-11-26 10:25:11', '2026-11-26 10:25:11'),
(6, 'Antonella', 'Salazar', 'Lima', '12784635', NULL, 'ACTIVO', '2026-11-26 10:25:53', '2026-11-26 10:25:53'),
(7, 'Thiago', 'Fernández', 'Choque', '15839264', NULL, 'ACTIVO', '2026-11-26 10:26:18', '2026-11-26 10:26:18'),
(8, 'Mariana', 'Romero', 'Huanca', '7462819', NULL, 'ACTIVO', '2026-11-26 10:26:44', '2026-11-26 10:26:44'),
(9, 'Benjamín', 'Gutiérrez', 'Paredes', '11463827', NULL, 'ACTIVO', '2026-11-26 10:27:18', '2026-11-26 10:27:18'),
(10, 'Victoria', 'Aguilar', 'Torrez', '9862531', NULL, 'ACTIVO', '2026-11-26 10:27:40', '2026-11-26 10:27:40'),
(11, 'David', 'Vargas', 'Ríos', '13259478', NULL, 'ACTIVO', '2026-11-26 10:28:03', '2026-11-26 10:28:03'),
(12, 'Emilia', 'Castro', 'Mendoza', '8736152', NULL, 'ACTIVO', '2026-11-26 10:28:32', '2026-11-26 10:28:32'),
(13, 'Matías', 'Condori', 'Rojas', '14726395', NULL, 'ACTIVO', '2026-11-26 10:28:55', '2026-11-26 10:28:55'),
(14, 'Nicole', 'Morales', 'Flores', '1098462', NULL, 'ACTIVO', '2026-11-26 10:30:01', '2026-11-26 10:30:01'),
(15, 'Bruno', 'Cruz', 'Mamani', '7684295', NULL, 'ACTIVO', '2026-11-26 10:30:27', '2026-11-26 10:30:27'),
(16, 'Elena', 'Paredes', 'Romero', '15682743', NULL, 'ACTIVO', '2026-11-26 10:30:51', '2026-11-26 10:30:51'),
(17, 'Leonardo', 'Huanca', 'Quispe', '9283641', NULL, 'ACTIVO', '2026-11-26 10:31:15', '2026-11-26 10:31:15'),
(18, 'Andrea', 'Lima', 'Salazar', '12375984', NULL, 'ACTIVO', '2026-11-26 10:31:37', '2026-11-26 10:31:37'),
(19, 'Sebastián', 'Choque', 'Fernández', '11849263', NULL, 'ACTIVO', '2026-11-26 10:32:37', '2026-11-26 10:32:37'),
(20, 'Paula', 'Torrez', 'Apaza', '8469275', NULL, 'ACTIVO', '2026-11-26 10:32:59', '2026-11-26 10:32:59'),
(21, 'Daniel', 'Arias', 'Mendoza', '13927586', NULL, 'ACTIVO', '2026-11-26 10:33:25', '2026-11-26 10:33:25'),
(22, 'Gabriela', 'Ríos', 'Vargas', '9726438', NULL, 'ACTIVO', '2026-11-26 10:33:49', '2026-11-26 10:33:49'),
(23, 'Esteban', 'Calle', 'Mamani', '16253849', NULL, 'ACTIVO', '2026-11-26 10:34:46', '2026-11-26 10:34:46'),
(24, 'Ana Lucía', 'Flores', 'Quispe', '10582637', NULL, 'ACTIVO', '2026-11-26 10:35:14', '2026-11-26 10:35:14'),
(25, 'Martín', 'Chávez', 'Condori', '7936482', NULL, 'ACTIVO', '2026-11-26 10:35:42', '2026-11-26 10:35:42'),
(26, 'Claudia', 'Vargas', 'Rocha', '14286735', NULL, 'ACTIVO', '2026-11-26 10:36:04', '2026-11-26 10:36:04'),
(27, 'Pablo', 'Miranda', 'Aguilar', '11739582', NULL, 'ACTIVO', '2026-11-26 10:36:29', '2026-11-26 10:36:29'),
(28, 'Daniela', 'Poma', 'Cruz', '8642519', NULL, 'ACTIVO', '2026-11-26 10:36:55', '2026-11-26 10:36:55'),
(29, 'Juan Pablo', 'López', 'Rojas', '15364827', NULL, 'ACTIVO', '2026-11-26 10:37:28', '2026-11-26 10:37:28'),
(30, 'Adriana', 'Sánchez', 'Lima', '9347285', NULL, 'ACTIVO', '2026-11-26 10:37:50', '2026-11-26 10:37:50'),
(31, 'Cristian', 'Morales', 'Apaza', '12684953', NULL, 'ACTIVO', '2026-11-26 10:38:26', '2026-11-26 10:38:26'),
(32, 'Micaela', 'Mendoza', 'Castro', '10857264', NULL, 'ACTIVO', '2026-11-26 10:38:50', '2026-11-26 10:38:50'),
(33, 'Isaac', 'Rojas', 'Fernández', '7829356', NULL, 'ACTIVO', '2026-11-26 10:39:19', '2026-11-26 10:39:19'),
(34, 'Laura', 'Condori', 'Paredes', '14863927', NULL, 'ACTIVO', '2026-11-26 10:40:03', '2026-11-26 10:40:03'),
(35, 'Emmanuel', 'Choque', 'Flores', '9652843', NULL, 'ACTIVO', '2026-11-26 10:40:26', '2026-11-26 10:40:26'),
(36, 'Fabiola', 'Romero', 'Vargas', '13482759', NULL, 'ACTIVO', '2026-11-26 10:40:52', '2026-11-26 10:40:52'),
(37, 'Felipe', 'Salazar', 'Huanca', '8194736', NULL, 'ACTIVO', '2026-11-26 10:41:28', '2026-11-26 10:41:28'),
(38, 'Carolina', 'Gutiérrez', 'Mamani', '15729486', NULL, 'ACTIVO', '2026-11-26 10:42:06', '2026-11-26 10:42:06'),
(39, 'Diego', 'Aguilar', 'Cruz', '11258397', NULL, 'ACTIVO', '2026-11-26 10:42:54', '2026-11-26 10:42:54'),
(40, 'Amanda', 'Torrez', 'Quispe', '8974621', NULL, 'ACTIVO', '2026-11-26 10:43:15', '2026-11-26 10:43:15'),
(41, 'Eduardo', 'Paredes', 'Mendoza', '14392658', NULL, 'ACTIVO', '2026-11-26 10:43:39', '2026-11-26 10:43:39'),
(42, 'Sara', 'Fernández', 'Morales', '10375829', NULL, 'ACTIVO', '2026-11-26 10:44:05', '2026-11-26 10:44:05'),
(43, 'Lucas', 'Huanca', 'Ríos', '7592846', NULL, 'ACTIVO', '2026-11-26 10:44:26', '2026-11-26 10:44:26'),
(44, 'Jimena', 'Lima', 'Apaza', '16839527', NULL, 'ACTIVO', '2026-11-26 10:44:51', '2026-11-26 10:44:51'),
(45, 'Marco Antonio', 'Castro', 'Vargas', '9478263', NULL, 'ACTIVO', '2026-11-26 10:45:20', '2026-11-26 10:45:20'),
(46, 'Natalia', 'Cruz', 'Romero', '12946385', NULL, 'ACTIVO', '2026-11-26 10:46:12', '2026-11-26 10:46:12'),
(47, 'Rafael', 'Quispe', 'Salazar', '8857392', NULL, 'ACTIVO', '2026-11-26 10:46:34', '2026-11-26 10:46:34'),
(48, 'Pamela', 'Mamani', 'Aguilar', '15182746', NULL, 'ACTIVO', '2026-11-26 10:46:54', '2026-11-26 10:46:54'),
(49, 'Oscar', 'Flores', 'Choque', '11629478', NULL, 'ACTIVO', '2026-11-26 10:47:19', '2026-11-26 10:47:19'),
(50, 'Abigail', 'Rojas', 'Poma', '9783526', NULL, 'ACTIVO', '2026-11-26 10:47:43', '2026-11-26 10:47:43'),
(51, 'Anderson', 'Arismendi', 'Choque', '2255889', NULL, 'ACTIVO', '2026-11-27 11:24:24', '2026-12-11 08:19:05');

-- --------------------------------------------------------

--
-- Table structure for table `pasantes`
--

CREATE TABLE `pasantes` (
  `id_pasante` int(11) NOT NULL,
  `nombres` varchar(80) NOT NULL,
  `apellido_paterno` varchar(60) NOT NULL,
  `apellido_materno` varchar(60) DEFAULT NULL,
  `ci` varchar(20) NOT NULL,
  `id_institucion` int(11) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date DEFAULT NULL,
  `estado` enum('ACTIVO','FINALIZADO','RETIRADO') NOT NULL DEFAULT 'ACTIVO',
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_actualizacion` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `pasantes`
--

INSERT INTO `pasantes` (`id_pasante`, `nombres`, `apellido_paterno`, `apellido_materno`, `ci`, `id_institucion`, `telefono`, `fecha_inicio`, `fecha_fin`, `estado`, `fecha_creacion`, `fecha_actualizacion`) VALUES
(1, 'Alejandro', 'Mamani', 'Flores', '13748265', 1, NULL, '2026-11-01', '2026-12-31', 'ACTIVO', '2026-11-26 09:16:00', '2026-11-26 17:10:32'),
(2, 'Camila', 'Quispe', 'Vargas', '8527964', 2, NULL, '2026-11-01', '2026-12-31', 'ACTIVO', '2026-11-26 09:25:33', '2026-11-26 09:25:33'),
(3, 'Luis Fernando', 'Rojas', 'Condori', '12058397', 3, NULL, '2026-11-01', '2026-12-31', 'ACTIVO', '2026-11-26 09:27:00', '2026-11-26 09:27:00'),
(4, 'Natalia', 'Mendoza', 'Cruz', '9637158', 5, NULL, '2026-11-01', '2026-12-31', 'ACTIVO', '2026-11-26 09:28:22', '2026-11-26 09:28:22'),
(5, 'María José', 'Apaza', 'Morales', '14582763', 6, NULL, '2026-11-01', '2026-12-31', 'ACTIVO', '2026-11-26 09:30:15', '2026-11-26 09:30:15'),
(6, 'Andrés', 'Salazar', 'Lima', '10836492', 4, NULL, '2026-11-01', '2026-12-31', 'ACTIVO', '2026-11-26 09:32:16', '2026-11-26 09:32:16'),
(7, 'Nicolás', 'Fernández', 'Choque', '7846291', 8, NULL, '2026-11-01', '2026-12-31', 'ACTIVO', '2026-11-26 09:33:31', '2026-11-26 09:33:31'),
(8, 'Luciana', 'Romero', 'Huanca', '15397624', 1, NULL, '2026-11-01', '2026-12-31', 'ACTIVO', '2026-11-26 09:35:34', '2026-11-26 09:35:34'),
(9, 'Javier', 'Gutiérrez', 'Paredes', '11948257', 2, NULL, '2026-11-01', '2026-12-31', 'ACTIVO', '2026-11-26 09:36:22', '2026-11-26 09:36:22'),
(10, 'Sofía', 'Aguilar', 'Torrez', '8963417', 5, NULL, '2026-11-01', '2026-12-31', 'ACTIVO', '2026-11-26 09:37:15', '2026-11-26 09:37:15'),
(11, 'Miguel Ángel', 'Vargas', 'Ríos', '12753968', 6, NULL, '2026-11-01', '2026-12-31', 'ACTIVO', '2026-11-26 09:38:22', '2026-11-26 09:38:22'),
(12, 'Valentina', 'Castro', 'Mendoza', '9426815', 4, NULL, '2026-11-01', '2026-12-31', 'ACTIVO', '2026-11-26 09:39:17', '2026-11-26 09:39:17'),
(13, 'José Manuel', 'Condori', 'Rojas', '16482739', 3, NULL, '2026-11-01', '2026-12-31', 'ACTIVO', '2026-11-26 09:40:00', '2026-11-26 09:40:00'),
(14, 'Fernanda', 'Morales', 'Flores', '10573926', 1, NULL, '2026-11-01', '2026-12-31', 'ACTIVO', '2026-11-26 09:40:45', '2026-11-26 09:40:45'),
(15, 'Adrián', 'Cruz', 'Mamani', '8162954', 10, NULL, '2026-11-01', '2026-12-31', 'ACTIVO', '2026-11-26 09:43:22', '2026-11-26 09:43:22'),
(16, 'Isabella', 'Paredes', 'Romero', '13865472', 7, NULL, '2026-11-01', '2026-12-31', 'ACTIVO', '2026-11-26 09:44:39', '2026-11-26 09:44:39'),
(17, 'Gabriel', 'Huanca', 'Quispe', '9715283', 9, NULL, '2026-11-01', '2026-12-31', 'ACTIVO', '2026-11-26 09:45:28', '2026-11-26 09:45:28'),
(18, 'Alejandra', 'Lima', 'Salazar', '14923685', 2, NULL, '2026-11-01', '2026-12-31', 'ACTIVO', '2026-11-26 09:46:18', '2026-11-26 09:46:18'),
(19, 'Mateo', 'Choque', 'Fernández', '11693749', 5, NULL, '2026-11-01', '2026-12-31', 'ACTIVO', '2026-11-26 09:46:59', '2026-11-26 09:46:59'),
(20, 'Carla', 'Torrez', 'Apaza', '8657249', 6, NULL, '2026-11-01', '2026-12-31', 'ACTIVO', '2026-11-26 09:47:43', '2026-11-26 09:47:43');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id_rol` int(11) NOT NULL,
  `nombre` varchar(30) NOT NULL,
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_actualizacion` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id_rol`, `nombre`, `fecha_creacion`, `fecha_actualizacion`) VALUES
(1, 'administrador', '2026-11-29 22:23:34', '2026-11-29 22:23:34'),
(2, 'encargado', '2026-11-29 22:23:34', '2026-11-29 22:23:34'),
(3, 'pasante', '2026-11-29 22:23:34', '2026-11-29 22:23:34'),
(4, 'participante', '2026-11-29 22:23:34', '2026-11-29 22:23:34');

-- --------------------------------------------------------

--
-- Table structure for table `sesiones`
--

CREATE TABLE `sesiones` (
  `id_sesion` int(11) NOT NULL,
  `id_taller` int(11) NOT NULL,
  `id_pasante` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL,
  `modalidad` enum('PRESENCIAL','VIRTUAL','HIBRIDA') NOT NULL DEFAULT 'PRESENCIAL',
  `lugar` varchar(150) DEFAULT NULL,
  `enlace_virtual` varchar(255) DEFAULT NULL,
  `estado` enum('PROGRAMADA','REALIZADA','CANCELADA') NOT NULL DEFAULT 'PROGRAMADA',
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_actualizacion` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `sesiones`
--

INSERT INTO `sesiones` (`id_sesion`, `id_taller`, `id_pasante`, `fecha`, `hora_inicio`, `hora_fin`, `modalidad`, `lugar`, `enlace_virtual`, `estado`, `fecha_creacion`, `fecha_actualizacion`) VALUES
(1, 1, 1, '2026-11-23', '09:00:00', '11:00:00', 'PRESENCIAL', 'Laboratorio de computación', NULL, 'REALIZADA', '2026-11-26 10:01:55', '2026-11-26 10:01:55'),
(2, 1, 2, '2026-11-30', '09:00:00', '11:00:00', 'VIRTUAL', NULL, 'https://example.com/computacion', 'PROGRAMADA', '2026-11-26 10:03:12', '2026-11-26 10:03:12'),
(3, 2, 3, '2026-11-24', '14:00:00', '16:00:00', 'PRESENCIAL', 'Laboratorio de robótica', NULL, 'REALIZADA', '2026-11-26 10:04:06', '2026-11-26 10:04:06'),
(4, 2, 4, '2026-12-01', '14:00:00', '16:00:00', 'PRESENCIAL', 'Laboratorio de robótica', NULL, 'PROGRAMADA', '2026-11-26 10:05:00', '2026-11-26 10:05:00'),
(5, 3, 5, '2026-11-20', '10:00:00', '12:00:00', 'PRESENCIAL', 'Sala de psicología', NULL, 'REALIZADA', '2026-11-26 10:05:53', '2026-11-26 10:05:53'),
(6, 3, 6, '2026-11-25', '10:00:00', '12:00:00', 'VIRTUAL', NULL, 'https://example.com/psicologia', 'REALIZADA', '2026-11-26 10:06:45', '2026-11-26 10:06:45'),
(7, 4, 7, '2026-11-25', '15:00:00', '17:00:00', 'PRESENCIAL', 'Aula 1', NULL, 'REALIZADA', '2026-11-26 10:08:13', '2026-11-26 10:08:13'),
(8, 4, 8, '2026-12-02', '15:00:00', '17:00:00', 'HIBRIDA', 'Aula 1', 'https://example.com/emprendimiento', 'PROGRAMADA', '2026-11-26 10:09:18', '2026-11-26 10:09:18'),
(9, 5, 9, '2026-11-26', '09:00:00', '11:00:00', 'PRESENCIAL', 'Aula 2', NULL, 'REALIZADA', '2026-11-26 10:10:55', '2026-11-26 10:10:55'),
(10, 5, 10, '2026-12-03', '09:00:00', '11:00:00', 'VIRTUAL', NULL, 'https://example.com/finanzas', 'PROGRAMADA', '2026-11-26 10:11:53', '2026-11-26 10:11:53'),
(11, 6, 11, '2026-11-16', '08:00:00', '10:00:00', 'PRESENCIAL', 'Aula 3', NULL, 'REALIZADA', '2026-11-26 10:12:47', '2026-11-26 10:12:47'),
(12, 6, 12, '2026-11-23', '08:00:00', '10:00:00', 'VIRTUAL', NULL, 'https://example.com/ingles', 'REALIZADA', '2026-11-26 10:13:46', '2026-11-26 10:13:46'),
(13, 7, 13, '2026-11-27', '14:00:00', '16:00:00', 'PRESENCIAL', 'Salón principal', NULL, 'PROGRAMADA', '2026-11-26 10:14:40', '2026-11-26 10:14:40'),
(14, 7, 14, '2026-12-04', '14:00:00', '16:00:00', 'HIBRIDA', 'Salón principal', 'https://example.com/liderazgo', 'PROGRAMADA', '2026-11-26 10:15:19', '2026-11-26 10:15:19'),
(15, 8, 15, '2026-11-26', '15:00:00', '17:00:00', 'PRESENCIAL', 'Laboratorio de computación', NULL, 'PROGRAMADA', '2026-11-26 10:16:07', '2026-11-26 10:16:07'),
(16, 8, 16, '2026-12-03', '15:00:00', '17:00:00', 'VIRTUAL', NULL, 'https://example.com/diseno', 'PROGRAMADA', '2026-11-26 10:16:46', '2026-11-26 10:16:46'),
(17, 9, 17, '2026-11-30', '10:00:00', '12:00:00', 'PRESENCIAL', 'Patio educativo', NULL, 'PROGRAMADA', '2026-11-26 10:17:34', '2026-11-26 10:17:34'),
(18, 9, 18, '2026-12-07', '10:00:00', '12:00:00', 'PRESENCIAL', 'Aula 4', NULL, 'PROGRAMADA', '2026-11-26 10:18:06', '2026-11-26 10:18:06'),
(19, 10, 19, '2026-12-01', '09:00:00', '11:00:00', 'VIRTUAL', NULL, 'https://example.com/orientacion', 'PROGRAMADA', '2026-11-26 10:18:42', '2026-11-26 10:18:42'),
(20, 10, 20, '2026-12-08', '09:00:00', '11:00:00', 'HIBRIDA', 'Salón principal', 'https://example.com/orientacion-final', 'PROGRAMADA', '2026-11-26 10:19:23', '2026-11-26 10:19:23');

-- --------------------------------------------------------

--
-- Table structure for table `talleres`
--

CREATE TABLE `talleres` (
  `id_taller` int(11) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `id_encargado` int(11) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `cupo_maximo` int(11) DEFAULT NULL,
  `estado` enum('PLANIFICADO','ACTIVO','FINALIZADO','CANCELADO') NOT NULL DEFAULT 'PLANIFICADO',
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_actualizacion` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `talleres`
--

INSERT INTO `talleres` (`id_taller`, `nombre`, `descripcion`, `id_encargado`, `fecha_inicio`, `fecha_fin`, `cupo_maximo`, `estado`, `fecha_creacion`, `fecha_actualizacion`) VALUES
(1, 'Computación básica', 'Manejo de computadoras y herramientas de ofimática.', 1, '2026-11-23', '2026-11-30', 25, 'ACTIVO', '2026-11-26 09:50:25', '2026-11-26 09:50:25'),
(2, 'Robótica educativa', 'Introducción a la programación y robótica.', 2, '2026-11-24', '2026-12-01', 20, 'ACTIVO', '2026-11-26 09:51:10', '2026-11-26 09:51:10'),
(3, 'Psicología y bienestar emocional', 'Desarrollo de habilidades emocionales y sociales.', 3, '2026-11-20', '2026-11-25', 30, 'FINALIZADO', '2026-11-26 09:51:42', '2026-11-26 09:51:42'),
(4, 'Emprendimiento juvenil', 'Desarrollo de ideas de negocio y proyectos productivos.', 4, '2026-11-25', '2026-12-02', 25, 'ACTIVO', '2026-11-26 09:52:16', '2026-11-26 09:52:16'),
(5, 'Educación financiera', 'Administración del dinero, ahorro y presupuesto.', 5, '2026-11-26', '2026-12-03', 20, 'ACTIVO', '2026-11-26 09:52:53', '2026-11-26 09:52:53'),
(6, 'Inglés básico', 'Aprendizaje de vocabulario y comunicación en inglés.', 6, '2026-11-16', '2026-11-23', 25, 'ACTIVO', '2026-11-26 09:53:28', '2026-12-07 11:33:55'),
(7, 'Liderazgo juvenil', 'Fortalecimiento del liderazgo y trabajo en equipo.', 7, '2026-11-27', '2026-12-04', 30, 'PLANIFICADO', '2026-11-26 09:54:14', '2026-11-26 09:54:14'),
(8, 'Diseño gráfico digital', 'Creación de contenido visual mediante herramientas digitales.', 8, '2026-11-26', '2026-12-03', 20, 'ACTIVO', '2026-11-26 09:54:48', '2026-11-26 09:54:48'),
(9, 'Educación ambiental', 'Reciclaje y cuidado del medio ambiente.', 9, '2026-11-30', '2026-12-07', 25, 'PLANIFICADO', '2026-11-26 09:55:25', '2026-11-26 09:55:25'),
(10, 'Orientación vocacional', 'Identificación de intereses y oportunidades profesionales.', 10, '2026-12-01', '2026-12-08', 30, 'ACTIVO', '2026-11-26 09:56:00', '2026-11-27 12:33:09');

-- --------------------------------------------------------

--
-- Table structure for table `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `id_rol` int(11) NOT NULL,
  `correo` varchar(120) NOT NULL,
  `contrasena_hash` varchar(255) NOT NULL,
  `id_encargado` int(11) DEFAULT NULL,
  `id_pasante` int(11) DEFAULT NULL,
  `id_participante` int(11) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `observaciones` varchar(255) DEFAULT NULL,
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_actualizacion` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `id_rol`, `correo`, `contrasena_hash`, `id_encargado`, `id_pasante`, `id_participante`, `activo`, `observaciones`, `fecha_creacion`, `fecha_actualizacion`) VALUES
(1, 1, 'admin@cemse.test', 'pbkdf2_sha256$600000$54a81ba19e73ba5c5ceeb83fd4597e12$e5226f3e7d504b579a397886165595f8d1bfa33c76d0a8271366ed44c7398a76', NULL, NULL, NULL, 1, NULL, '2026-11-24 20:35:13', '2026-11-24 20:35:13'),
(2, 2, 'encargado@cemse.test', 'pbkdf2_sha256$600000$c95e81de325fdd42cbec7a656d46eb76$5c9a6a136f55a1b5057643040dec3f992a7b6c3e827c963fd451f293663baa37', 1, NULL, NULL, 1, NULL, '2026-11-26 16:28:06', '2026-11-26 16:28:06'),
(3, 3, 'pasante@cemse.test', 'pbkdf2_sha256$600000$4954922bdef2224e6c810dedecc30ae2$803d943b2f86d0f7c5c53124a254c65e9c1870df7e3c08bfccbcfe9b059d5634', NULL, 1, NULL, 1, NULL, '2026-11-26 16:29:36', '2026-11-26 16:29:36'),
(4, 4, 'participante@cemse.test', 'pbkdf2_sha256$600000$5ba4aadd5d6bcaf7e075aae9b682ce5c$3a4d8c4977195b9243c40a981b6bd263533c1942de9f5f4416a2ae40f2080c5f', NULL, NULL, 1, 1, NULL, '2026-11-26 16:30:11', '2026-11-26 16:30:11'),
(5, 2, 'encargado6@cemse.test', 'pbkdf2_sha256$600000$35b81eabbc5ae4dd8d630cb0dfe98047$88c8f502142b36dad9e4cba2f8344a22314e3bc29d705a936aceec09b4258ebd', 6, NULL, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(6, 2, 'encargado9@cemse.test', 'pbkdf2_sha256$600000$35b81eabbc5ae4dd8d630cb0dfe98047$88c8f502142b36dad9e4cba2f8344a22314e3bc29d705a936aceec09b4258ebd', 9, NULL, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(7, 2, 'encargado3@cemse.test', 'pbkdf2_sha256$600000$35b81eabbc5ae4dd8d630cb0dfe98047$88c8f502142b36dad9e4cba2f8344a22314e3bc29d705a936aceec09b4258ebd', 3, NULL, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(8, 2, 'encargado8@cemse.test', 'pbkdf2_sha256$600000$35b81eabbc5ae4dd8d630cb0dfe98047$88c8f502142b36dad9e4cba2f8344a22314e3bc29d705a936aceec09b4258ebd', 8, NULL, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(9, 2, 'encargado5@cemse.test', 'pbkdf2_sha256$600000$35b81eabbc5ae4dd8d630cb0dfe98047$88c8f502142b36dad9e4cba2f8344a22314e3bc29d705a936aceec09b4258ebd', 5, NULL, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(10, 2, 'encargado7@cemse.test', 'pbkdf2_sha256$600000$35b81eabbc5ae4dd8d630cb0dfe98047$88c8f502142b36dad9e4cba2f8344a22314e3bc29d705a936aceec09b4258ebd', 7, NULL, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(11, 2, 'encargado4@cemse.test', 'pbkdf2_sha256$600000$35b81eabbc5ae4dd8d630cb0dfe98047$88c8f502142b36dad9e4cba2f8344a22314e3bc29d705a936aceec09b4258ebd', 4, NULL, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(12, 2, 'encargado2@cemse.test', 'pbkdf2_sha256$600000$35b81eabbc5ae4dd8d630cb0dfe98047$88c8f502142b36dad9e4cba2f8344a22314e3bc29d705a936aceec09b4258ebd', 2, NULL, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(13, 2, 'encargado10@cemse.test', 'pbkdf2_sha256$600000$35b81eabbc5ae4dd8d630cb0dfe98047$88c8f502142b36dad9e4cba2f8344a22314e3bc29d705a936aceec09b4258ebd', 10, NULL, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(14, 3, 'pasante8@cemse.test', 'pbkdf2_sha256$600000$887d6e54aeef7b7524be1c6e4b4b098c$ebd8581ff1188e97513a352033e69bf93960d73af98e6c227ebf2e54ec495230', NULL, 8, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(15, 3, 'pasante14@cemse.test', 'pbkdf2_sha256$600000$887d6e54aeef7b7524be1c6e4b4b098c$ebd8581ff1188e97513a352033e69bf93960d73af98e6c227ebf2e54ec495230', NULL, 14, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(16, 3, 'pasante2@cemse.test', 'pbkdf2_sha256$600000$887d6e54aeef7b7524be1c6e4b4b098c$ebd8581ff1188e97513a352033e69bf93960d73af98e6c227ebf2e54ec495230', NULL, 2, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(17, 3, 'pasante9@cemse.test', 'pbkdf2_sha256$600000$887d6e54aeef7b7524be1c6e4b4b098c$ebd8581ff1188e97513a352033e69bf93960d73af98e6c227ebf2e54ec495230', NULL, 9, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(18, 3, 'pasante18@cemse.test', 'pbkdf2_sha256$600000$887d6e54aeef7b7524be1c6e4b4b098c$ebd8581ff1188e97513a352033e69bf93960d73af98e6c227ebf2e54ec495230', NULL, 18, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(19, 3, 'pasante3@cemse.test', 'pbkdf2_sha256$600000$887d6e54aeef7b7524be1c6e4b4b098c$ebd8581ff1188e97513a352033e69bf93960d73af98e6c227ebf2e54ec495230', NULL, 3, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(20, 3, 'pasante13@cemse.test', 'pbkdf2_sha256$600000$887d6e54aeef7b7524be1c6e4b4b098c$ebd8581ff1188e97513a352033e69bf93960d73af98e6c227ebf2e54ec495230', NULL, 13, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(21, 3, 'pasante6@cemse.test', 'pbkdf2_sha256$600000$887d6e54aeef7b7524be1c6e4b4b098c$ebd8581ff1188e97513a352033e69bf93960d73af98e6c227ebf2e54ec495230', NULL, 6, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(22, 3, 'pasante12@cemse.test', 'pbkdf2_sha256$600000$887d6e54aeef7b7524be1c6e4b4b098c$ebd8581ff1188e97513a352033e69bf93960d73af98e6c227ebf2e54ec495230', NULL, 12, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(23, 3, 'pasante4@cemse.test', 'pbkdf2_sha256$600000$887d6e54aeef7b7524be1c6e4b4b098c$ebd8581ff1188e97513a352033e69bf93960d73af98e6c227ebf2e54ec495230', NULL, 4, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(24, 3, 'pasante10@cemse.test', 'pbkdf2_sha256$600000$887d6e54aeef7b7524be1c6e4b4b098c$ebd8581ff1188e97513a352033e69bf93960d73af98e6c227ebf2e54ec495230', NULL, 10, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(25, 3, 'pasante19@cemse.test', 'pbkdf2_sha256$600000$887d6e54aeef7b7524be1c6e4b4b098c$ebd8581ff1188e97513a352033e69bf93960d73af98e6c227ebf2e54ec495230', NULL, 19, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(26, 3, 'pasante5@cemse.test', 'pbkdf2_sha256$600000$887d6e54aeef7b7524be1c6e4b4b098c$ebd8581ff1188e97513a352033e69bf93960d73af98e6c227ebf2e54ec495230', NULL, 5, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(27, 3, 'pasante11@cemse.test', 'pbkdf2_sha256$600000$887d6e54aeef7b7524be1c6e4b4b098c$ebd8581ff1188e97513a352033e69bf93960d73af98e6c227ebf2e54ec495230', NULL, 11, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(28, 3, 'pasante20@cemse.test', 'pbkdf2_sha256$600000$887d6e54aeef7b7524be1c6e4b4b098c$ebd8581ff1188e97513a352033e69bf93960d73af98e6c227ebf2e54ec495230', NULL, 20, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(29, 3, 'pasante16@cemse.test', 'pbkdf2_sha256$600000$887d6e54aeef7b7524be1c6e4b4b098c$ebd8581ff1188e97513a352033e69bf93960d73af98e6c227ebf2e54ec495230', NULL, 16, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(30, 3, 'pasante7@cemse.test', 'pbkdf2_sha256$600000$887d6e54aeef7b7524be1c6e4b4b098c$ebd8581ff1188e97513a352033e69bf93960d73af98e6c227ebf2e54ec495230', NULL, 7, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(31, 3, 'pasante17@cemse.test', 'pbkdf2_sha256$600000$887d6e54aeef7b7524be1c6e4b4b098c$ebd8581ff1188e97513a352033e69bf93960d73af98e6c227ebf2e54ec495230', NULL, 17, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(32, 3, 'pasante15@cemse.test', 'pbkdf2_sha256$600000$887d6e54aeef7b7524be1c6e4b4b098c$ebd8581ff1188e97513a352033e69bf93960d73af98e6c227ebf2e54ec495230', NULL, 15, NULL, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(33, 4, 'participante42@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 42, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(34, 4, 'participante24@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 24, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(35, 4, 'participante4@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 4, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(36, 4, 'participante32@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 32, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(37, 4, 'participante14@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 14, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(38, 4, 'participante39@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 39, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(39, 4, 'participante9@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 9, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(40, 4, 'participante49@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 49, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(41, 4, 'participante27@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 27, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(42, 4, 'participante19@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 19, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(43, 4, 'participante18@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 18, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(44, 4, 'participante31@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 31, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(45, 4, 'participante6@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 6, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(46, 4, 'participante46@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 46, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(47, 4, 'participante11@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 11, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(48, 4, 'participante36@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 36, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(49, 4, 'participante21@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 21, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(50, 4, 'participante26@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 26, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(51, 4, 'participante41@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 41, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(52, 4, 'participante13@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 13, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(53, 4, 'participante34@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 34, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(54, 4, 'participante3@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 3, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(55, 4, 'participante48@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 48, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(56, 4, 'participante29@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 29, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(57, 4, 'participante16@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 16, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(58, 4, 'participante38@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 38, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(59, 4, 'participante7@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 7, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(60, 4, 'participante23@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 23, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(61, 4, 'participante44@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 44, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(62, 4, 'participante8@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 8, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(63, 4, 'participante43@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 43, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(64, 4, 'participante15@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 15, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(65, 4, 'participante33@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 33, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(66, 4, 'participante25@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 25, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(67, 4, 'participante37@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 37, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(68, 4, 'participante2@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 2, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(69, 4, 'participante20@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 20, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(70, 4, 'participante28@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 28, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(71, 4, 'participante12@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 12, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(72, 4, 'participante47@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 47, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(73, 4, 'participante40@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 40, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(74, 4, 'participante17@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 17, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(75, 4, 'participante30@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 30, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(76, 4, 'participante45@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 45, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(77, 4, 'participante5@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 5, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(78, 4, 'participante35@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 35, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(79, 4, 'participante22@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 22, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(80, 4, 'participante50@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 50, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(81, 4, 'participante10@cemse.test', 'pbkdf2_sha256$600000$6b36348587f0a98e7709dc748fa56f19$d58395edcc78fe2e4508275e3799f7327048dd082d3e2d2172384b66fd1b262e', NULL, NULL, 10, 1, NULL, '2026-11-26 16:34:25', '2026-11-26 16:34:25'),
(82, 4, 'anderson@cemse.test', 'pbkdf2_sha256$600000$ed21e4d5e245f1866e6c79ff9810e9cf$b40c2cf1c3973f77711deba620d5d4ea15e9489d0d663a89875b415fe1586c96', NULL, NULL, 51, 1, NULL, '2026-11-27 11:24:24', '2026-12-11 03:25:18');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `asistencias`
--
ALTER TABLE `asistencias`
  ADD PRIMARY KEY (`id_asistencia`),
  ADD UNIQUE KEY `uq_asistencia_inscripcion_sesion` (`id_inscripcion`,`id_sesion`),
  ADD KEY `fk_asistencias_sesion` (`id_sesion`);

--
-- Indexes for table `auditoria`
--
ALTER TABLE `auditoria`
  ADD PRIMARY KEY (`id_auditoria`),
  ADD KEY `fk_auditoria_usuario` (`id_usuario`);

--
-- Indexes for table `encargados`
--
ALTER TABLE `encargados`
  ADD PRIMARY KEY (`id_encargado`),
  ADD UNIQUE KEY `ci_UNIQUE` (`ci`);

--
-- Indexes for table `inscripciones`
--
ALTER TABLE `inscripciones`
  ADD PRIMARY KEY (`id_inscripcion`),
  ADD UNIQUE KEY `uq_inscripcion_participante_taller` (`id_participante`,`id_taller`),
  ADD KEY `fk_inscripciones_taller` (`id_taller`);

--
-- Indexes for table `instituciones`
--
ALTER TABLE `instituciones`
  ADD PRIMARY KEY (`id_institucion`),
  ADD UNIQUE KEY `nombre_UNIQUE` (`nombre`);

--
-- Indexes for table `participantes`
--
ALTER TABLE `participantes`
  ADD PRIMARY KEY (`id_participante`),
  ADD UNIQUE KEY `ci_UNIQUE` (`ci`);

--
-- Indexes for table `pasantes`
--
ALTER TABLE `pasantes`
  ADD PRIMARY KEY (`id_pasante`),
  ADD UNIQUE KEY `ci_UNIQUE` (`ci`),
  ADD KEY `fk_pasantes_institucion_idx` (`id_institucion`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id_rol`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indexes for table `sesiones`
--
ALTER TABLE `sesiones`
  ADD PRIMARY KEY (`id_sesion`),
  ADD KEY `fk_sesiones_taller_idx` (`id_taller`),
  ADD KEY `fk_sesiones_pasante_idx` (`id_pasante`);

--
-- Indexes for table `talleres`
--
ALTER TABLE `talleres`
  ADD PRIMARY KEY (`id_taller`),
  ADD KEY `fk_talleres_encargado_idx` (`id_encargado`);

--
-- Indexes for table `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `correo` (`correo`),
  ADD UNIQUE KEY `id_encargado` (`id_encargado`),
  ADD UNIQUE KEY `id_pasante` (`id_pasante`),
  ADD UNIQUE KEY `id_participante` (`id_participante`),
  ADD KEY `id_rol` (`id_rol`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `asistencias`
--
ALTER TABLE `asistencias`
  MODIFY `id_asistencia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT for table `auditoria`
--
ALTER TABLE `auditoria`
  MODIFY `id_auditoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=282;

--
-- AUTO_INCREMENT for table `encargados`
--
ALTER TABLE `encargados`
  MODIFY `id_encargado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `inscripciones`
--
ALTER TABLE `inscripciones`
  MODIFY `id_inscripcion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=78;

--
-- AUTO_INCREMENT for table `instituciones`
--
ALTER TABLE `instituciones`
  MODIFY `id_institucion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `participantes`
--
ALTER TABLE `participantes`
  MODIFY `id_participante` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `pasantes`
--
ALTER TABLE `pasantes`
  MODIFY `id_pasante` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id_rol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `sesiones`
--
ALTER TABLE `sesiones`
  MODIFY `id_sesion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `talleres`
--
ALTER TABLE `talleres`
  MODIFY `id_taller` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `asistencias`
--
ALTER TABLE `asistencias`
  ADD CONSTRAINT `fk_asistencias_inscripcion` FOREIGN KEY (`id_inscripcion`) REFERENCES `inscripciones` (`id_inscripcion`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_asistencias_sesion` FOREIGN KEY (`id_sesion`) REFERENCES `sesiones` (`id_sesion`) ON UPDATE CASCADE;

--
-- Constraints for table `auditoria`
--
ALTER TABLE `auditoria`
  ADD CONSTRAINT `fk_auditoria_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `inscripciones`
--
ALTER TABLE `inscripciones`
  ADD CONSTRAINT `fk_inscripciones_participante` FOREIGN KEY (`id_participante`) REFERENCES `participantes` (`id_participante`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_inscripciones_taller` FOREIGN KEY (`id_taller`) REFERENCES `talleres` (`id_taller`) ON UPDATE CASCADE;

--
-- Constraints for table `pasantes`
--
ALTER TABLE `pasantes`
  ADD CONSTRAINT `fk_pasantes_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `instituciones` (`id_institucion`) ON UPDATE CASCADE;

--
-- Constraints for table `sesiones`
--
ALTER TABLE `sesiones`
  ADD CONSTRAINT `fk_sesiones_pasante` FOREIGN KEY (`id_pasante`) REFERENCES `pasantes` (`id_pasante`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_sesiones_taller` FOREIGN KEY (`id_taller`) REFERENCES `talleres` (`id_taller`) ON UPDATE CASCADE;

--
-- Constraints for table `talleres`
--
ALTER TABLE `talleres`
  ADD CONSTRAINT `fk_talleres_encargado` FOREIGN KEY (`id_encargado`) REFERENCES `encargados` (`id_encargado`) ON UPDATE CASCADE;

--
-- Constraints for table `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`),
  ADD CONSTRAINT `usuarios_ibfk_2` FOREIGN KEY (`id_encargado`) REFERENCES `encargados` (`id_encargado`),
  ADD CONSTRAINT `usuarios_ibfk_3` FOREIGN KEY (`id_pasante`) REFERENCES `pasantes` (`id_pasante`),
  ADD CONSTRAINT `usuarios_ibfk_4` FOREIGN KEY (`id_participante`) REFERENCES `participantes` (`id_participante`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
