-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Tempo de geração: 20-Nov-2025 às 19:01
-- Versão do servidor: 9.1.0
-- versão do PHP: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `db_sales`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `reservations`
--

DROP TABLE IF EXISTS `reservations`;
CREATE TABLE IF NOT EXISTS `reservations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(90) DEFAULT NULL,
  `email` varchar(90) NOT NULL,
  `seats_id` int DEFAULT NULL,
  `package` varchar(50) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `payment_url` text,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `fk_seats` (`seats_id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Extraindo dados da tabela `reservations`
--

INSERT INTO `reservations` (`id`, `name`, `email`, `seats_id`, `package`, `price`, `payment_url`, `created_at`) VALUES
(7, 'Teste', 'teste@teste.com', 3, 'Teste', 1000.00, 'teste', '2025-11-20 20:01:02');

-- --------------------------------------------------------

--
-- Estrutura da tabela `seats`
--

DROP TABLE IF EXISTS `seats`;
CREATE TABLE IF NOT EXISTS `seats` (
  `id` int NOT NULL AUTO_INCREMENT,
  `status` enum('available','unvailable') DEFAULT 'available',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Extraindo dados da tabela `seats`
--

INSERT INTO `seats` (`id`, `status`) VALUES
(1, 'unvailable'),
(2, 'unvailable'),
(3, 'unvailable'),
(4, 'available'),
(5, 'available'),
(6, 'unvailable'),
(7, 'available'),
(8, 'available'),
(9, 'available'),
(10, 'available'),
(11, 'available'),
(12, 'available'),
(13, 'available'),
(14, 'available'),
(15, 'available'),
(16, 'available'),
(17, 'available'),
(18, 'available'),
(19, 'available'),
(20, 'available'),
(21, 'available'),
(22, 'available'),
(23, 'available'),
(24, 'available'),
(25, 'available'),
(26, 'available'),
(27, 'available'),
(28, 'available'),
(29, 'available'),
(30, 'available'),
(31, 'available'),
(32, 'available'),
(33, 'available'),
(34, 'available'),
(35, 'available'),
(36, 'available'),
(37, 'available'),
(38, 'available'),
(39, 'available'),
(40, 'available'),
(41, 'available'),
(42, 'available'),
(43, 'available'),
(44, 'available'),
(45, 'available'),
(46, 'available'),
(47, 'available'),
(48, 'available'),
(49, 'available'),
(50, 'available'),
(51, 'available'),
(52, 'available'),
(53, 'available'),
(54, 'available'),
(55, 'available'),
(56, 'available'),
(57, 'available'),
(58, 'available'),
(59, 'available'),
(60, 'available'),
(61, 'available'),
(62, 'available'),
(63, 'available'),
(64, 'available'),
(65, 'available'),
(66, 'available'),
(67, 'available'),
(68, 'available'),
(69, 'available'),
(70, 'available'),
(71, 'available'),
(72, 'available'),
(73, 'available'),
(74, 'available'),
(75, 'available'),
(76, 'available'),
(77, 'available'),
(78, 'available'),
(79, 'available'),
(80, 'available'),
(81, 'available'),
(82, 'available'),
(83, 'available'),
(84, 'available'),
(85, 'available'),
(86, 'available'),
(87, 'available'),
(88, 'available'),
(89, 'available'),
(90, 'available'),
(91, 'available'),
(92, 'available'),
(93, 'available'),
(94, 'available'),
(95, 'available'),
(96, 'available'),
(97, 'available'),
(98, 'available'),
(99, 'available'),
(100, 'available'),
(101, 'available'),
(102, 'available'),
(103, 'available'),
(104, 'available'),
(105, 'available'),
(106, 'available'),
(107, 'available'),
(108, 'available'),
(109, 'available'),
(110, 'available'),
(111, 'available'),
(112, 'available'),
(113, 'available'),
(114, 'available'),
(115, 'available'),
(116, 'available'),
(117, 'available'),
(118, 'available'),
(119, 'available'),
(120, 'available'),
(121, 'available'),
(122, 'available'),
(123, 'available'),
(124, 'available'),
(125, 'available'),
(126, 'available'),
(127, 'available'),
(128, 'available'),
(129, 'available'),
(130, 'available'),
(131, 'available'),
(132, 'available'),
(133, 'available'),
(134, 'available'),
(135, 'available'),
(136, 'available'),
(137, 'available'),
(138, 'available'),
(139, 'available'),
(140, 'available'),
(141, 'available'),
(142, 'available'),
(143, 'available'),
(144, 'available'),
(145, 'available'),
(146, 'available'),
(147, 'available'),
(148, 'available'),
(149, 'available'),
(150, 'available'),
(151, 'available'),
(152, 'available'),
(153, 'available'),
(154, 'available'),
(155, 'available'),
(156, 'available'),
(157, 'available'),
(158, 'available'),
(159, 'available'),
(160, 'available'),
(161, 'available'),
(162, 'available'),
(163, 'available'),
(164, 'available'),
(165, 'available'),
(166, 'available'),
(167, 'available'),
(168, 'available'),
(169, 'available'),
(170, 'available'),
(171, 'available'),
(172, 'available'),
(173, 'available'),
(174, 'available'),
(175, 'available'),
(176, 'available'),
(177, 'available'),
(178, 'available'),
(179, 'available'),
(180, 'available'),
(181, 'available'),
(182, 'available'),
(183, 'available'),
(184, 'available'),
(185, 'available'),
(186, 'available'),
(187, 'available'),
(188, 'available'),
(189, 'available'),
(190, 'available'),
(191, 'available'),
(192, 'available'),
(193, 'available'),
(194, 'available'),
(195, 'available'),
(196, 'available'),
(197, 'available'),
(198, 'available'),
(199, 'available'),
(200, 'available');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
