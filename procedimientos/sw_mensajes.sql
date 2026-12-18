-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost
-- Tiempo de generación: 22-11-2026 a las 10:43:03
-- Versión del servidor: 11.4.13-MariaDB-cll-lve
-- Versión de PHP: 8.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `colegion_1`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sw_mensajes`
--

CREATE TABLE `sw_mensajes` (
  `id` int(11) NOT NULL,
  `mensaje_id` int(11) DEFAULT NULL,
  `emisor_id` int(11) NOT NULL,
  `receptor_id` int(11) NOT NULL,
  `nombre_usuario` varchar(50) DEFAULT NULL,
  `perfil_emisor` varchar(64) NOT NULL,
  `mensaje` text DEFAULT NULL,
  `leido` tinyint(1) DEFAULT 0,
  `fecha` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `sw_mensajes`
--

INSERT INTO `sw_mensajes` (`id`, `mensaje_id`, `emisor_id`, `receptor_id`, `nombre_usuario`, `perfil_emisor`, `mensaje`, `leido`, `fecha`) VALUES
(1, NULL, 1, 587, 'Peñaherrera Escobar Gonzalo Nicolás', 'Administrador', 'Primer mensaje de prueba para Gonzalo Nicolás (Docente)', 0, '2026-07-21 13:35:13'),
(2, NULL, 587, 1, 'Peñaherrera Escobar Gonzalo Nicolás', 'Docente', 'Primer mensaje de respuesta para Gonzalo Nicolás (Administrador)', 0, '2026-07-21 13:35:47'),
(3, NULL, 1, 587, 'Peñaherrera Escobar Gonzalo Nicolás', 'Administrador', 'Segundo mensaje de prueba para Gonzalo Nicolás (Docente)', 0, '2026-07-21 15:31:30'),
(4, NULL, 587, 1, 'Peñaherrera Escobar Gonzalo Nicolás', 'Docente', 'Segundo mensaje de respuesta para Gonzalo Nicolás (Administrador)', 0, '2026-07-21 15:40:56');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `sw_mensajes`
--
ALTER TABLE `sw_mensajes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `mensaje_id` (`mensaje_id`),
  ADD KEY `emisor_id` (`emisor_id`),
  ADD KEY `receptor_id` (`receptor_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `sw_mensajes`
--
ALTER TABLE `sw_mensajes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `sw_mensajes`
--
ALTER TABLE `sw_mensajes`
  ADD CONSTRAINT `sw_mensajes_ibfk_2` FOREIGN KEY (`emisor_id`) REFERENCES `sw_usuario` (`id_usuario`),
  ADD CONSTRAINT `sw_mensajes_ibfk_3` FOREIGN KEY (`receptor_id`) REFERENCES `sw_usuario` (`id_usuario`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
