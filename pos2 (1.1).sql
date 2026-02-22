-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 09-02-2026 a las 23:23:50
-- Versión del servidor: 10.4.28-MariaDB
-- Versión de PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `pos2`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `admins`
--

CREATE TABLE `admins` (
  `id_admin` int(11) NOT NULL,
  `email_admin` text DEFAULT NULL,
  `password_admin` text DEFAULT NULL,
  `rol_admin` text DEFAULT NULL,
  `permissions_admin` text DEFAULT '{}',
  `token_admin` text DEFAULT NULL,
  `token_exp_admin` text DEFAULT NULL,
  `status_admin` int(11) DEFAULT 1,
  `title_admin` text DEFAULT NULL,
  `symbol_admin` text DEFAULT NULL,
  `font_admin` text DEFAULT NULL,
  `color_admin` text DEFAULT NULL,
  `back_admin` text DEFAULT NULL,
  `scode_admin` text DEFAULT NULL,
  `name_admin` text DEFAULT NULL,
  `id_office_admin` int(11) DEFAULT 0,
  `chatgpt_admin` text DEFAULT NULL,
  `date_created_admin` date DEFAULT NULL,
  `date_updated_admin` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `admins`
--

INSERT INTO `admins` (`id_admin`, `email_admin`, `password_admin`, `rol_admin`, `permissions_admin`, `token_admin`, `token_exp_admin`, `status_admin`, `title_admin`, `symbol_admin`, `font_admin`, `color_admin`, `back_admin`, `scode_admin`, `name_admin`, `id_office_admin`, `chatgpt_admin`, `date_created_admin`, `date_updated_admin`) VALUES
(1, 'admin@gmail.com', '', 'superadmin', '{\"todo\":\"on\"}', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpYXQiOjE3NzA2NzMzNzIsImV4cCI6MTc3MDc1OTc3MiwiZGF0YSI6eyJpZCI6MSwiZW1haWwiOiJhZG1pbkBnbWFpbC5jb20ifX0.PmtTrtlFg4w_XJ5jFvBnwMtKPZ5h3KyOJTyu3yEjSxY', '1770759772', 1, 'POS SYSTEM', '<i class=\"bi bi-cart-check-fill\"></i>', '', '#000000', '', '', 'el programador', 0, NULL, '2026-01-25', '2026-02-09 21:42:52'),
(6, 'admin12345@gmail.com', '$2a$07$azybxcags23425sdg23sdeanQZqjaf6Birm2NvcYTNtJw24CsO5uq', 'admin', '%7B%22todo%22%3A%22on%22%7D', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpYXQiOjE3Njk4MTAyMTEsImV4cCI6MTc2OTg5NjYxMSwiZGF0YSI6eyJpZCI6NiwiZW1haWwiOiJhZG1pbjEyMzQ1QGdtYWlsLmNvbSJ9fQ.sAPVBeAPT-Ii8bmKWDr-5pbmfLjUKHsfN1ynGdf7UPU', '1769896611', 1, '', '%3Ci+class%3D%22bi+bi-cart-check-fill%22%3E%3C%2Fi%3E', '', '%23000000', '', '', 'mariano', 2, NULL, '2026-01-28', '2026-01-30 21:56:51'),
(7, 'admin123@gmail.com', '', 'admin', '{\"todo\":\"on\"}', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpYXQiOjE3Njk4MTAxNzgsImV4cCI6MTc2OTg5NjU3OCwiZGF0YSI6eyJpZCI6NywiZW1haWwiOiJhZG1pbjEyM0BnbWFpbC5jb20ifX0.UOUhlZaKL6qnZBClMnVaAys2QoJrNbJtzO1uxf_PoME', '1769896578', 1, '', '<i class=\"bi bi-cart-check-fill\"></i>', '', '', '', '', 'aldair', 1, NULL, '2026-01-29', '2026-01-30 21:56:18');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `bills`
--

CREATE TABLE `bills` (
  `id_bill` int(11) NOT NULL,
  `concept_bill` text DEFAULT NULL,
  `cost_bill` double DEFAULT 0,
  `date_bill` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `id_admin_bill` int(11) DEFAULT 0,
  `id_office_bill` int(11) DEFAULT 0,
  `date_created_bill` date DEFAULT NULL,
  `date_updated_bill` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `bills`
--

INSERT INTO `bills` (`id_bill`, `concept_bill`, `cost_bill`, `date_bill`, `id_admin_bill`, `id_office_bill`, `date_created_bill`, `date_updated_bill`) VALUES
(3, 'fotocopias', 100, '2026-01-30 00:03:00', 6, 2, '2026-01-29', '2026-01-30 00:49:02'),
(4, 'almuerzo', 500, '2026-01-30 00:03:00', 6, 2, '2026-01-29', '2026-01-30 00:49:29');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cashs`
--

CREATE TABLE `cashs` (
  `id_cash` int(11) NOT NULL,
  `start_cash` double DEFAULT 0,
  `bills_cash` double DEFAULT 0,
  `money_cash` double DEFAULT 0,
  `diff_cash` double DEFAULT 0,
  `end_cash` double DEFAULT 0,
  `gap_cash` double DEFAULT 0,
  `status_cash` int(11) DEFAULT 1,
  `date_start_cash` datetime DEFAULT NULL,
  `date_end_cash` datetime DEFAULT NULL,
  `id_admin_cash` int(11) DEFAULT 0,
  `id_office_cash` int(11) DEFAULT 0,
  `date_created_cash` date DEFAULT NULL,
  `date_updated_cash` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cashs`
--

INSERT INTO `cashs` (`id_cash`, `start_cash`, `bills_cash`, `money_cash`, `diff_cash`, `end_cash`, `gap_cash`, `status_cash`, `date_start_cash`, `date_end_cash`, `id_admin_cash`, `id_office_cash`, `date_created_cash`, `date_updated_cash`) VALUES
(11, 1000, 0, 0, 0, 0, 0, 1, '2026-01-30 08:03:00', '2026-01-30 18:03:00', 7, 1, '2026-01-30', '2026-01-30 15:42:02'),
(12, 1000, 0, 0, 0, 0, 0, 1, '2026-01-30 09:03:00', '2026-01-30 22:03:00', 6, 2, '2026-01-30', '2026-01-30 16:04:55');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categories`
--

CREATE TABLE `categories` (
  `id_category` int(11) NOT NULL,
  `title_category` text DEFAULT NULL,
  `img_category` text DEFAULT NULL,
  `order_category` int(11) DEFAULT 0,
  `status_category` int(11) DEFAULT 1,
  `date_created_category` date DEFAULT NULL,
  `date_updated_category` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categories`
--

INSERT INTO `categories` (`id_category`, `title_category`, `img_category`, `order_category`, `status_category`, `date_created_category`, `date_updated_category`) VALUES
(1, 'Tecnologia', 'http%3A%2F%2Fcms.pos2.com%2Fviews%2Fassets%2Ffiles%2F6976be9dbd1ca45.jpg', 0, 1, '2026-01-26', '2026-01-26 01:08:53'),
(2, 'papeleria', 'http%3A%2F%2Fcms.pos2.com%2Fviews%2Fassets%2Ffiles%2F6976beba8fc7914.jpg', 0, 1, '2026-01-26', '2026-01-26 01:09:19'),
(3, 'cocina', 'http%3A%2F%2Fcms.pos2.com%2Fviews%2Fassets%2Ffiles%2F6976bee05b38052.png', 0, 1, '2026-01-26', '2026-01-26 01:10:07');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clients`
--

CREATE TABLE `clients` (
  `id_client` int(11) NOT NULL,
  `dni_client` text DEFAULT NULL,
  `name_client` text DEFAULT NULL,
  `surname_client` text DEFAULT NULL,
  `email_client` text DEFAULT NULL,
  `address_client` text DEFAULT NULL,
  `phone_client` text DEFAULT NULL,
  `id_office_client` int(11) DEFAULT 0,
  `date_created_client` date DEFAULT NULL,
  `date_updated_client` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clients`
--

INSERT INTO `clients` (`id_client`, `dni_client`, `name_client`, `surname_client`, `email_client`, `address_client`, `phone_client`, `id_office_client`, `date_created_client`, `date_updated_client`) VALUES
(1, '1254568965', 'julian', 'alvares', 'julian25@gmail.com', 'carrera+6+n+25+san+marcos', '311258454656', 1, '2026-01-26', '2026-01-26 00:39:13'),
(2, '258665656464', 'james', 'rodriguez', 'jama25@gmail.com', 'carrera+6+n+25+san+marcos', '08356522315', 1, '2026-01-26', '2026-01-26 00:39:55');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `columns`
--

CREATE TABLE `columns` (
  `id_column` int(11) NOT NULL,
  `id_module_column` int(11) DEFAULT 0,
  `title_column` text DEFAULT NULL,
  `alias_column` text DEFAULT NULL,
  `type_column` text DEFAULT NULL,
  `matrix_column` text DEFAULT NULL,
  `visible_column` int(11) DEFAULT 1,
  `date_created_column` date DEFAULT NULL,
  `date_updated_column` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `columns`
--

INSERT INTO `columns` (`id_column`, `id_module_column`, `title_column`, `alias_column`, `type_column`, `matrix_column`, `visible_column`, `date_created_column`, `date_updated_column`) VALUES
(1, 2, 'rol_admin', 'rol', 'select', 'superadmin,admin,editor', 1, '2026-01-25', '2026-01-25 21:27:09'),
(2, 2, 'permissions_admin', 'permisos', 'object', '', 1, '2026-01-25', '2026-01-25 21:27:09'),
(3, 2, 'email_admin', 'email', 'email', '', 1, '2026-01-25', '2026-01-25 21:27:09'),
(4, 2, 'password_admin', 'pass', 'password', '', 0, '2026-01-25', '2026-01-25 21:27:09'),
(5, 2, 'token_admin', 'token', 'text', '', 0, '2026-01-25', '2026-01-25 21:27:09'),
(6, 2, 'token_exp_admin', 'expiración', 'text', '', 0, '2026-01-25', '2026-01-25 21:27:09'),
(7, 2, 'status_admin', 'estado', 'boolean', '', 1, '2026-01-25', '2026-01-25 21:27:09'),
(8, 2, 'title_admin', 'título', 'text', '', 0, '2026-01-25', '2026-01-25 21:27:09'),
(9, 2, 'symbol_admin', 'simbolo', 'text', '', 0, '2026-01-25', '2026-01-25 21:27:09'),
(10, 2, 'font_admin', 'tipografía', 'text', '', 0, '2026-01-25', '2026-01-25 21:27:09'),
(11, 2, 'color_admin', 'color', 'text', '', 0, '2026-01-25', '2026-01-25 21:27:10'),
(12, 2, 'back_admin', 'fondo', 'text', '', 0, '2026-01-25', '2026-01-25 21:27:10'),
(13, 2, 'scode_admin', 'seguridad', 'text', '', 0, '2026-01-25', '2026-01-25 21:27:10'),
(14, 3, 'title_office', 'Sucursales', 'text', NULL, 1, '2026-01-25', '2026-01-27 20:28:20'),
(15, 3, 'address_ofiice', 'Dirección', 'text', NULL, 1, '2026-01-25', '2026-01-25 22:28:44'),
(16, 3, 'phone_office', 'Telefono', 'text', NULL, 1, '2026-01-25', '2026-01-25 22:28:45'),
(17, 2, 'name_admin', 'Nombre', 'text', NULL, 1, '2026-01-26', '2026-01-26 00:18:45'),
(18, 2, 'id_office_admin', 'Sucursal', 'relations', 'offices', 1, '2026-01-26', '2026-01-26 00:31:59'),
(19, 4, 'dni_client', 'Documento', 'text', NULL, 1, '2026-01-26', '2026-01-26 00:38:23'),
(20, 4, 'name_client', 'Nombre', 'text', NULL, 1, '2026-01-26', '2026-01-26 00:38:24'),
(21, 4, 'surname_client', 'Apellido', 'text', NULL, 1, '2026-01-26', '2026-01-26 00:38:24'),
(22, 4, 'email_client', 'Email', 'email', NULL, 1, '2026-01-26', '2026-01-26 00:38:24'),
(23, 4, 'address_client', 'Dirección', 'text', NULL, 1, '2026-01-26', '2026-01-26 00:38:24'),
(24, 4, 'phone_client', 'Telefono', 'text', NULL, 1, '2026-01-26', '2026-01-26 00:38:24'),
(25, 4, 'id_office_client', 'Sucursal', 'relations', 'offices', 1, '2026-01-26', '2026-01-26 00:39:10'),
(26, 5, 'title_category', 'Categoria', 'text', NULL, 1, '2026-01-26', '2026-01-26 01:07:40'),
(27, 5, 'img_category', 'Imagen', 'image', NULL, 1, '2026-01-26', '2026-01-26 01:07:40'),
(28, 5, 'order_category', 'Ordenar', 'order', NULL, 1, '2026-01-26', '2026-01-26 01:07:40'),
(29, 5, 'status_category', 'Estado', 'boolean', NULL, 1, '2026-01-26', '2026-01-26 01:07:40'),
(30, 6, 'title_product', 'Producto', 'text', NULL, 1, '2026-01-26', '2026-01-26 02:03:10'),
(31, 6, 'img_product', 'Imagen', 'image', NULL, 1, '2026-01-26', '2026-01-26 02:03:10'),
(32, 6, 'id_category_product', 'Categoria', 'relations', 'categories', 1, '2026-01-26', '2026-01-26 02:03:41'),
(33, 6, 'sku_product', 'SKU', 'text', NULL, 1, '2026-01-26', '2026-01-26 02:03:11'),
(34, 6, 'unit_product', 'Unidad', 'select', 'unidad,libra,tonelada', 1, '2026-01-26', '2026-01-26 02:05:49'),
(35, 6, 'tax_product', 'Impuesto', 'select', 'IVA_19,INC_4', 1, '2026-01-26', '2026-01-26 02:06:46'),
(36, 6, 'rte_product', 'Retención', 'select', 'RETF_11,NULL', 1, '2026-01-26', '2026-01-26 02:07:57'),
(37, 6, 'stock_product', 'Stock', 'stock', NULL, 1, '2026-01-26', '2026-01-30 02:56:54'),
(38, 6, 'discount_product', 'Descuento', 'double', NULL, 1, '2026-01-26', '2026-01-26 02:03:11'),
(39, 6, 'status_product', 'Estado', 'boolean', NULL, 1, '2026-01-26', '2026-01-26 02:03:11'),
(40, 6, 'id_office_product', 'Sucursal', 'relations', 'offices', 1, '2026-01-26', '2026-01-26 02:08:36'),
(41, 7, 'supplier_purchase', 'Proveedor', 'text', NULL, 1, '2026-01-27', '2026-01-27 16:55:20'),
(42, 7, 'id_product_purchase', 'Producto', 'relations', 'products', 1, '2026-01-27', '2026-01-27 16:56:08'),
(43, 7, 'cost_purchase', 'Costo', 'money', NULL, 1, '2026-01-27', '2026-01-27 16:55:20'),
(44, 7, 'utility_purchase', 'Utilidad', 'select', '10,20,30,40,50', 1, '2026-01-27', '2026-01-27 16:56:33'),
(45, 7, 'price_purchase', 'Precio', 'money', NULL, 1, '2026-01-27', '2026-01-27 16:55:20'),
(46, 7, 'qty_purchase', 'Cantidad', 'int', NULL, 1, '2026-01-27', '2026-01-27 16:55:21'),
(47, 7, 'invest_purchase', 'Inversión', 'money', NULL, 1, '2026-01-27', '2026-01-27 16:55:21'),
(48, 7, 'contact_purchase', 'Contacto', 'text', NULL, 1, '2026-01-27', '2026-01-27 16:55:21'),
(49, 7, 'id_office_purchase', 'Sucursal', 'relations', 'offices', 1, '2026-01-27', '2026-01-27 17:02:24'),
(50, 9, 'transaction_order', 'Transacción', 'text', NULL, 1, '2026-01-27', '2026-01-30 03:17:17'),
(51, 9, 'id_admin_order', 'Vendedor', 'relations', 'admins', 1, '2026-01-27', '2026-01-27 18:39:15'),
(52, 9, 'id_client_order', 'Cliente', 'relations', 'clients', 1, '2026-01-27', '2026-01-27 18:40:05'),
(53, 9, 'subtotal_order', 'Subtotal', 'money', NULL, 1, '2026-01-27', '2026-01-27 17:58:49'),
(54, 9, 'discount_order', 'Descuento', 'money', NULL, 1, '2026-01-27', '2026-01-27 17:58:49'),
(55, 9, 'tax_order', 'Impuesto', 'money', NULL, 1, '2026-01-27', '2026-01-30 03:17:18'),
(56, 9, 'total_order', 'Total', 'money', NULL, 1, '2026-01-27', '2026-01-30 03:17:18'),
(57, 9, 'method_order', 'Metodo', 'select', 'efectivo,trasferencia,tarjeta', 1, '2026-01-27', '2026-01-27 18:43:01'),
(58, 9, 'transfer_order', 'Trasferencia', 'text', NULL, 1, '2026-01-27', '2026-01-27 17:58:49'),
(59, 9, 'status_order', 'Estado', 'select', 'Completada,Pendiente', 1, '2026-01-27', '2026-01-27 18:43:45'),
(60, 9, 'date_order', 'Fecha', 'timestamp', NULL, 1, '2026-01-27', '2026-01-27 17:58:50'),
(61, 9, 'id_office_order', 'Sucursal', 'relations', NULL, 1, '2026-01-27', '2026-01-27 17:58:50'),
(62, 10, 'id_order_sale', 'Orden', 'relations', 'orders', 1, '2026-01-27', '2026-01-27 19:04:19'),
(63, 10, 'id_product_sale', 'Producto', 'relations', 'products', 1, '2026-01-27', '2026-01-27 19:04:30'),
(64, 10, 'tax_type_sale', 'Tipo Impuesto', 'text', NULL, 1, '2026-01-27', '2026-01-27 19:00:07'),
(65, 10, 'tax_sale', 'Impuesto', 'money', NULL, 1, '2026-01-27', '2026-01-27 19:00:07'),
(66, 10, 'discount_sale', 'Descuento', 'money', NULL, 1, '2026-01-27', '2026-01-27 19:00:07'),
(67, 10, 'qty_sale', 'Cantidad', 'int', NULL, 1, '2026-01-27', '2026-01-27 19:00:08'),
(68, 10, 'subtotal_sale', 'Subtotal', 'money', NULL, 1, '2026-01-27', '2026-01-27 19:00:08'),
(69, 10, 'status_sale', 'Estado', 'select', 'Completada,Pendiente', 1, '2026-01-27', '2026-01-27 19:05:17'),
(70, 10, 'id_admin_sale', 'Vendedor', 'relations', 'admins', 1, '2026-01-27', '2026-01-27 19:05:25'),
(71, 10, 'id_client_sale', 'Cliente', 'relations', 'clients', 1, '2026-01-27', '2026-01-27 19:05:30'),
(72, 10, 'id_office_sale', 'Sucursal', 'relations', 'offices', 1, '2026-01-27', '2026-01-27 19:05:39'),
(73, 11, 'start_cash', 'Dinero Inicial', 'money', NULL, 1, '2026-01-27', '2026-01-27 19:17:40'),
(74, 11, 'bills_cash', 'Gastos', 'money', NULL, 1, '2026-01-27', '2026-01-27 19:17:40'),
(75, 11, 'money_cash', 'Ingresos', 'money', NULL, 1, '2026-01-27', '2026-01-27 19:17:41'),
(76, 11, 'diff_cash', 'Diferencia', 'money', NULL, 1, '2026-01-27', '2026-01-27 19:17:41'),
(77, 11, 'end_cash', 'Dinero Final', 'money', NULL, 1, '2026-01-27', '2026-01-27 19:17:41'),
(78, 11, 'gap_cash', 'Brecha', 'money', NULL, 1, '2026-01-27', '2026-01-27 19:17:41'),
(79, 11, 'status_cash', 'Estado', 'boolean', NULL, 1, '2026-01-27', '2026-01-27 19:17:41'),
(80, 11, 'date_start_cash', 'Fecha Inicial', 'datetime', NULL, 1, '2026-01-27', '2026-01-27 19:17:41'),
(81, 11, 'date_end_cash', 'Fecha Final', 'datetime', NULL, 1, '2026-01-27', '2026-01-27 19:17:41'),
(82, 11, 'id_admin_cash', 'Administrador', 'relations', 'admins', 1, '2026-01-27', '2026-01-27 19:17:56'),
(83, 11, 'id_office_cash', 'Sucursal', 'relations', 'offices', 1, '2026-01-27', '2026-01-27 19:18:05'),
(84, 12, 'concept_bill', 'Concepto', 'text', NULL, 1, '2026-01-27', '2026-01-27 19:22:28'),
(85, 12, 'cost_bill', 'Costo', 'money', NULL, 1, '2026-01-27', '2026-01-27 19:22:28'),
(86, 12, 'date_bill', 'Fecha', 'timestamp', NULL, 1, '2026-01-27', '2026-01-27 19:22:28'),
(87, 12, 'id_admin_bill', 'Administrador', 'relations', 'admins', 1, '2026-01-27', '2026-01-27 19:23:02'),
(88, 12, 'id_office_bill', 'Sucursal', 'relations', 'offices', 1, '2026-01-27', '2026-01-27 19:23:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `files`
--

CREATE TABLE `files` (
  `id_file` int(11) NOT NULL,
  `id_folder_file` int(11) DEFAULT 0,
  `name_file` text DEFAULT NULL,
  `extension_file` text DEFAULT NULL,
  `type_file` text DEFAULT NULL,
  `size_file` double DEFAULT 0,
  `link_file` text DEFAULT NULL,
  `thumbnail_vimeo_file` text DEFAULT NULL,
  `id_mailchimp_file` text DEFAULT NULL,
  `date_created_file` date DEFAULT NULL,
  `date_updated_file` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `files`
--

INSERT INTO `files` (`id_file`, `id_folder_file`, `name_file`, `extension_file`, `type_file`, `size_file`, `link_file`, `thumbnail_vimeo_file`, `id_mailchimp_file`, `date_created_file`, `date_updated_file`) VALUES
(1, 1, '7bba5b57-inteligencia-artificial-en-las-empresas', 'jpg', 'image/jpeg', 26950, 'http://cms.pos2.com/views/assets/files/6976be9dbd1ca45.jpg', NULL, NULL, '2026-01-26', '2026-01-26 01:08:45'),
(2, 1, '3', 'jpg', 'image/jpeg', 18029, 'http://cms.pos2.com/views/assets/files/6976beba8fc7914.jpg', NULL, NULL, '2026-01-26', '2026-01-26 01:09:14'),
(3, 1, 'arroz', 'png', 'image/png', 40354, 'http://cms.pos2.com/views/assets/files/6976bee05b38052.png', NULL, NULL, '2026-01-26', '2026-01-26 01:09:52'),
(4, 1, '2', 'jpg', 'image/jpeg', 10187, 'http://cms.pos2.com/views/assets/files/6976cb734932e31.jpg', NULL, NULL, '2026-01-26', '2026-01-26 02:03:31');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `folders`
--

CREATE TABLE `folders` (
  `id_folder` int(11) NOT NULL,
  `name_folder` text DEFAULT NULL,
  `size_folder` text DEFAULT NULL,
  `total_folder` double DEFAULT 0,
  `max_upload_folder` text DEFAULT NULL,
  `url_folder` text DEFAULT NULL,
  `keys_folder` text DEFAULT NULL,
  `date_created_folder` date DEFAULT NULL,
  `date_updated_folder` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `folders`
--

INSERT INTO `folders` (`id_folder`, `name_folder`, `size_folder`, `total_folder`, `max_upload_folder`, `url_folder`, `keys_folder`, `date_created_folder`, `date_updated_folder`) VALUES
(1, 'Server', '200000000000', 95520, '500000000', 'http://cms.pos2.com', NULL, '2026-01-25', '2026-01-26 02:03:31');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `modules`
--

CREATE TABLE `modules` (
  `id_module` int(11) NOT NULL,
  `id_page_module` int(11) DEFAULT 0,
  `type_module` text DEFAULT NULL,
  `title_module` text DEFAULT NULL,
  `suffix_module` text DEFAULT NULL,
  `content_module` text DEFAULT NULL,
  `width_module` int(11) DEFAULT 100,
  `editable_module` int(11) DEFAULT 1,
  `date_created_module` date DEFAULT NULL,
  `date_updated_module` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `modules`
--

INSERT INTO `modules` (`id_module`, `id_page_module`, `type_module`, `title_module`, `suffix_module`, `content_module`, `width_module`, `editable_module`, `date_created_module`, `date_updated_module`) VALUES
(1, 2, 'breadcrumbs', 'Administradores', NULL, NULL, 100, 1, '2026-01-25', '2026-01-25 21:27:09'),
(2, 2, 'tables', 'admins', 'admin', '', 100, 0, '2026-01-25', '2026-01-26 00:18:44'),
(3, 4, 'tables', 'offices', 'office', '', 100, 1, '2026-01-25', '2026-01-25 22:28:44'),
(4, 5, 'tables', 'clients', 'client', '', 100, 1, '2026-01-26', '2026-01-26 00:38:23'),
(5, 6, 'tables', 'categories', 'category', '', 100, 1, '2026-01-26', '2026-01-26 01:07:40'),
(6, 7, 'tables', 'products', 'product', '', 100, 1, '2026-01-26', '2026-01-26 02:03:10'),
(7, 8, 'tables', 'purchases', 'purchase', '', 100, 1, '2026-01-27', '2026-01-27 16:55:20'),
(9, 9, 'tables', 'orders', 'order', '', 100, 1, '2026-01-27', '2026-01-27 17:58:49'),
(10, 10, 'tables', 'sales', 'sale', '', 100, 1, '2026-01-27', '2026-01-27 19:00:07'),
(11, 11, 'tables', 'cashs', 'cash', '', 100, 1, '2026-01-27', '2026-01-27 19:17:40'),
(12, 12, 'tables', 'bills', 'bill', '', 100, 1, '2026-01-27', '2026-01-27 19:22:28'),
(13, 1, 'custom', 'orders', '', '', 100, 1, '2026-01-27', '2026-01-27 20:12:01'),
(14, 1, 'custom', 'products', '', '', 50, 1, '2026-01-27', '2026-01-27 20:16:29'),
(15, 1, 'custom', 'panel', '', '', 50, 1, '2026-01-27', '2026-01-27 20:18:52'),
(16, 13, 'metrics', 'ventas', '', '{\"type\":\"add\",\"table\":\"orders\", \"column\":\"total_order\",\"config\":\"price\",\"icon\":\"fas fa-cart-arrow-down\",\"color\":\"28, 175, 159\"  }', 25, 1, '2026-01-30', '2026-01-30 22:07:28'),
(17, 13, 'metrics', 'compras', '', '{\"type\":\"add\",\"table\":\"purchases\", \"column\":\"invest_purchases\",\"config\":\"price\",\"icon\":\"fas fa-shopping-basket\",\"color\":\"128, 0, 0\"  }', 25, 1, '2026-01-30', '2026-01-30 22:10:12'),
(18, 13, 'metrics', 'productos', '', '{\"type\":\"add\",\"table\":\"products\", \"column\":\"stock_product\",\"config\":\"unit\",\"icon\":\"fas fa-box\",\"color\":\"77, 93, 219\"  }', 25, 1, '2026-01-30', '2026-01-30 22:12:46'),
(19, 13, 'metrics', 'clientes', '', '{\"type\":\"total\",\"table\":\"clients\", \"column\":\"id_client\",\"config\":\"unit\",\"icon\":\"fas fa-users\",\"color\":\"43, 62, 101\"  }', 25, 1, '2026-01-30', '2026-01-30 22:14:52'),
(20, 13, 'graphics', 'grafico de ventas diarias', '', '{\"type\":\"bar\",\"table\":\"orders\",\"xAxis\":\"date_created_order\",\"yAxis\":\"total_order\",\"color\":\"134, 153, 163\"}', 100, 1, '2026-01-30', '2026-01-30 22:25:56'),
(21, 13, 'graphics', 'grafico de ventas mensuales', '', '{\"type\":\"line\",\"table\":\"orders\",\"xAxis\":\"date_created_order\",\"yAxis\":\"total_order\",\"color\":\"252, 115, 3\"}', 100, 1, '2026-02-02', '2026-02-03 00:30:11'),
(22, 13, 'graphics', 'ventas por sucursal', '', '{\"type\":\"bar\",\"table\":\"orders\",\"xAxis\":\"id_office_order\",\"yAxis\":\"total_order\",\"color\":\"28, 175, 159\"}', 50, 1, '2026-02-03', '2026-02-03 22:28:43'),
(23, 13, 'graphics', 'compras por sucursal', '', '{\"type\":\"bar\",\"table\":\"purchases\",\"xAxis\":\"id_office_purchase\",\"yAxis\":\"invest_purchase\",\"color\":\"137, 39, 236\"}', 50, 1, '2026-02-04', '2026-02-04 17:21:19'),
(24, 13, 'custom', 'productos mas vendidos', '', '', 50, 1, '2026-02-04', '2026-02-04 17:32:14'),
(25, 13, 'custom', 'clientes mas activos', '', '', 50, 1, '2026-02-04', '2026-02-04 21:02:05');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `offices`
--

CREATE TABLE `offices` (
  `id_office` int(11) NOT NULL,
  `title_office` text DEFAULT NULL,
  `address_ofiice` text DEFAULT NULL,
  `phone_office` text DEFAULT NULL,
  `date_created_office` date DEFAULT NULL,
  `date_updated_office` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `offices`
--

INSERT INTO `offices` (`id_office`, `title_office`, `address_ofiice`, `phone_office`, `date_created_office`, `date_updated_office`) VALUES
(1, 'Sucursal+san+marcos', 'vereda+san+marcos', '5656213132', '2026-01-25', '2026-01-25 22:30:59'),
(2, 'Sucursal+acevedo', 'acevedo+huila', '5656213331', '2026-01-25', '2026-01-25 22:31:35');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orders`
--

CREATE TABLE `orders` (
  `id_order` int(11) NOT NULL,
  `transaction_order` text DEFAULT NULL,
  `id_admin_order` int(11) DEFAULT 0,
  `id_client_order` int(11) DEFAULT 0,
  `subtotal_order` double DEFAULT 0,
  `discount_order` double DEFAULT 0,
  `tax_order` double DEFAULT 0,
  `total_order` double DEFAULT 0,
  `method_order` text DEFAULT NULL,
  `transfer_order` text DEFAULT NULL,
  `status_order` text DEFAULT NULL,
  `date_order` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `id_office_order` int(11) DEFAULT 0,
  `date_created_order` date DEFAULT NULL,
  `date_updated_order` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `orders`
--

INSERT INTO `orders` (`id_order`, `transaction_order`, `id_admin_order`, `id_client_order`, `subtotal_order`, `discount_order`, `tax_order`, `total_order`, `method_order`, `transfer_order`, `status_order`, `date_order`, `id_office_order`, `date_created_order`, `date_updated_order`) VALUES
(24, '842917186895', 6, 1, 5250, 0, 997.5, 6247.5, 'efectivo', '', 'Completada', '2026-02-03 03:19:55', 2, '2026-01-29', '2026-02-03 21:27:40'),
(35, '252144429775', 7, 1, 206, 0, 39.14, 245.14, 'efectivo', '', 'Completada', '2026-02-02 15:55:46', 1, '2026-01-30', '2026-02-03 21:32:11'),
(37, '689761752368', 7, 2, 412, 0, 78.28, 490.28, 'efectivo', '', 'Completada', '2026-01-30 15:56:53', 1, '2026-01-30', '2026-01-30 15:56:53'),
(39, '231189654187', 7, 1, 1030, 0, 195.7, 1225.7, 'transferencia', '1545621', 'Completada', '2026-04-08 15:58:03', 1, '2026-01-30', '2026-02-03 21:39:22'),
(41, '449562846238', 6, 1, 1050, 0, 199.5, 1249.5, 'efectivo', '', 'Completada', '2026-02-03 22:20:25', 2, '2025-12-02', '2026-02-03 22:20:25'),
(42, '155844713628', 6, 2, 10.2, 0, 1.94, 12.14, 'transferencia', '2656454', 'Completada', '2026-01-30 16:05:33', 2, '2026-01-30', '2026-01-30 16:05:33'),
(44, '212714624978', 6, 1, 101, 0, 19.19, 120.19, 'efectivo', '', 'Completada', '2026-02-03 22:21:24', 2, '2026-02-04', '2026-02-03 22:21:24'),
(45, '598363531712', 7, 1, 0, 0, 0, 10000, 'efectivo', NULL, 'Completada', '2025-10-02 00:27:08', 1, '2026-01-28', '2026-02-03 21:48:27'),
(46, '271866642954', 6, 1, 0, 0, 0, 0, NULL, NULL, 'Pendiente', '2026-01-30 21:58:44', 2, '2026-01-30', '2026-01-30 21:58:44');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pages`
--

CREATE TABLE `pages` (
  `id_page` int(11) NOT NULL,
  `title_page` text DEFAULT NULL,
  `url_page` text DEFAULT NULL,
  `icon_page` text DEFAULT NULL,
  `type_page` text DEFAULT NULL,
  `order_page` int(11) DEFAULT 1,
  `date_created_page` date DEFAULT NULL,
  `date_updated_page` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pages`
--

INSERT INTO `pages` (`id_page`, `title_page`, `url_page`, `icon_page`, `type_page`, `order_page`, `date_created_page`, `date_updated_page`) VALUES
(1, 'POS', 'pos', 'bi bi-house-door-fill', 'modules', 1, '2026-01-25', '2026-01-25 21:27:09'),
(2, 'Admins', 'admins', 'bi bi-person-fill-gear', 'modules', 2, '2026-01-25', '2026-01-25 21:27:09'),
(3, 'Archivos', 'archivos', 'bi bi-file-earmark-image', 'custom', 3, '2026-01-25', '2026-01-25 21:27:09'),
(4, 'Sucursales', 'sucursales', 'bi bi-shop', 'modules', 1000, '2026-01-25', '2026-01-25 22:12:09'),
(5, 'Clientes', 'clientes', 'fas fa-user-friends', 'modules', 1000, '2026-01-26', '2026-01-26 00:03:28'),
(6, 'Categorias', 'categorias', 'bi bi-card-list', 'modules', 1000, '2026-01-26', '2026-01-26 01:02:17'),
(7, 'Productos', 'productos', 'bi bi-box', 'modules', 1000, '2026-01-26', '2026-01-26 01:13:41'),
(8, 'Compras', 'compras', 'bi bi-basket-fill', 'modules', 1000, '2026-01-26', '2026-01-26 02:18:53'),
(9, 'Órdenes', 'ordenes', 'bi bi-ticket-perforated', 'modules', 1000, '2026-01-27', '2026-01-27 17:32:00'),
(10, 'Ventas', 'ventas', 'bi bi-cash-coin', 'modules', 1000, '2026-01-27', '2026-01-27 18:47:21'),
(11, 'Caja', 'caja', 'fas fa-cash-register', 'modules', 1000, '2026-01-27', '2026-01-27 19:10:29'),
(12, 'Gastos', 'gastos', 'fas fa-money-bill-wave', 'modules', 1000, '2026-01-27', '2026-01-27 19:19:34'),
(13, 'Informes', 'informes', 'bi bi-file-earmark-bar-graph', 'modules', 1000, '2026-01-30', '2026-01-30 22:02:38');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `products`
--

CREATE TABLE `products` (
  `id_product` int(11) NOT NULL,
  `title_product` text DEFAULT NULL,
  `img_product` text DEFAULT NULL,
  `id_category_product` int(11) DEFAULT 0,
  `sku_product` text DEFAULT NULL,
  `unit_product` text DEFAULT NULL,
  `tax_product` text DEFAULT NULL,
  `rte_product` text DEFAULT NULL,
  `stock_product` int(11) DEFAULT 0,
  `discount_product` double DEFAULT 0,
  `status_product` int(11) DEFAULT 1,
  `id_office_product` int(11) DEFAULT 0,
  `date_created_product` date DEFAULT NULL,
  `date_updated_product` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `products`
--

INSERT INTO `products` (`id_product`, `title_product`, `img_product`, `id_category_product`, `sku_product`, `unit_product`, `tax_product`, `rte_product`, `stock_product`, `discount_product`, `status_product`, `id_office_product`, `date_created_product`, `date_updated_product`) VALUES
(1, 'aurcular+Nia', 'http%3A%2F%2Fcms.pos2.com%2Fviews%2Fassets%2Ffiles%2F6976cb734932e31.jpg', 1, 'PT001', 'unidad', 'IVA_19', 'NULL', 99, 0, 1, 1, '2026-01-26', '2026-01-30 15:58:02'),
(2, 'arroz', 'http%3A%2F%2Fcms.pos2.com%2Fviews%2Fassets%2Ffiles%2F6976cb734932e31.jpg', 3, 'PT002', 'libra', 'IVA_19', 'NULL', 9, 0, 1, 2, '2026-01-26', '2026-01-30 20:07:08'),
(3, 'aurcular+nia+10', 'http%3A%2F%2Fcms.pos2.com%2Fviews%2Fassets%2Ffiles%2F6976cb734932e31.jpg', 1, 'PT003', 'unidad', 'IVA_19', 'NULL', 17, 0, 1, 1, '2026-01-26', '2026-01-30 15:56:52'),
(4, 'air+pod+2', 'http%3A%2F%2Fcms.pos2.com%2Fviews%2Fassets%2Ffiles%2F6976cb734932e31.jpg', 1, 'PT005', 'unidad', 'IVA_19', 'NULL', 15, 0, 1, 1, '2026-01-27', '2026-01-30 15:51:10'),
(5, 'creal', 'http%3A%2F%2Fcms.pos2.com%2Fviews%2Fassets%2Ffiles%2F6976cb734932e31.jpg', 3, 'PT0002', 'libra', 'IVA_19', 'NULL', 0, 0, 1, 1, '2026-01-27', '2026-01-27 20:35:41'),
(6, 'maiz', 'http%3A%2F%2Fcms.pos2.com%2Fviews%2Fassets%2Ffiles%2F6976cb734932e31.jpg', 3, 'PT00005', 'libra', 'IVA_19', 'NULL', 0, 0, 1, 1, '2026-01-27', '2026-01-27 20:36:13'),
(7, 'arroz', 'http%3A%2F%2Fcms.pos2.com%2Fviews%2Fassets%2Ffiles%2F6976cb734932e31.jpg', 3, 'PT00009', 'libra', 'IVA_19', 'NULL', 0, 0, 1, 1, '2026-01-27', '2026-01-27 20:36:39'),
(8, 'cartulina', 'http%3A%2F%2Fcms.pos2.com%2Fviews%2Fassets%2Ffiles%2F6976cb734932e31.jpg', 2, 'PT001', 'unidad', 'IVA_19', 'NULL', 0, 0, 1, 1, '2026-01-27', '2026-01-27 20:37:54'),
(9, 'iphone+13', 'http%3A%2F%2Fcms.pos2.com%2Fviews%2Fassets%2Ffiles%2F691290191246637.jpg', 1, 'PT00008', 'unidad', 'IVA_19', 'RETF_11', 94, 0, 1, 2, '2026-01-29', '2026-01-30 20:54:23'),
(10, 'iphone+15', 'http%3A%2F%2Fcms.pos2.com%2Fviews%2Fassets%2Ffiles%2F691290191246637.jpg', 1, 'PT00009', 'unidad', 'IVA_19', 'RETF_11', 0, 0, 1, 2, '2026-01-29', '2026-01-30 21:58:28');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `purchases`
--

CREATE TABLE `purchases` (
  `id_purchase` int(11) NOT NULL,
  `supplier_purchase` text DEFAULT NULL,
  `id_product_purchase` int(11) DEFAULT 0,
  `cost_purchase` double DEFAULT 0,
  `utility_purchase` text DEFAULT NULL,
  `price_purchase` double DEFAULT 0,
  `qty_purchase` int(11) DEFAULT 0,
  `invest_purchase` double DEFAULT 0,
  `contact_purchase` text DEFAULT NULL,
  `id_office_purchase` int(11) DEFAULT 0,
  `date_created_purchase` date DEFAULT NULL,
  `date_updated_purchase` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `purchases`
--

INSERT INTO `purchases` (`id_purchase`, `supplier_purchase`, `id_product_purchase`, `cost_purchase`, `utility_purchase`, `price_purchase`, `qty_purchase`, `invest_purchase`, `contact_purchase`, `id_office_purchase`, `date_created_purchase`, `date_updated_purchase`) VALUES
(1, 'iphone', 1, 1000, '30', 1030, 100, 100000, '31545654646', 1, '2026-01-27', '2026-01-27 17:02:30'),
(2, 'iphone', 9, 1000, '50', 1050, 100, 100000, '31125585642', 2, '2026-01-29', '2026-01-30 03:03:27'),
(3, 'jbl', 3, 200, '30', 206, 20, 4000, '32025585642', 2, '2026-01-29', '2026-01-30 03:22:39'),
(4, 'la+jarra', 2, 10, '20', 10.2, 10, 100, '8654545', 1, '2026-01-30', '2026-01-30 15:50:25'),
(5, 'jbl', 4, 15, '50', 15.75, 15, 225, '8999554', 1, '2026-01-30', '2026-01-30 15:51:02'),
(6, 'jbl', 10, 100, '10', 101, 1, 100, '', 1, '2026-01-30', '2026-01-30 21:58:09');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sales`
--

CREATE TABLE `sales` (
  `id_sale` int(11) NOT NULL,
  `id_order_sale` int(11) DEFAULT 0,
  `id_product_sale` int(11) DEFAULT 0,
  `tax_type_sale` text DEFAULT NULL,
  `tax_sale` double DEFAULT 0,
  `discount_sale` double DEFAULT 0,
  `qty_sale` int(11) DEFAULT 0,
  `subtotal_sale` double DEFAULT 0,
  `status_sale` text DEFAULT NULL,
  `id_admin_sale` int(11) DEFAULT 0,
  `id_client_sale` int(11) DEFAULT 0,
  `id_office_sale` int(11) DEFAULT 0,
  `date_created_sale` date DEFAULT NULL,
  `date_updated_sale` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `sales`
--

INSERT INTO `sales` (`id_sale`, `id_order_sale`, `id_product_sale`, `tax_type_sale`, `tax_sale`, `discount_sale`, `qty_sale`, `subtotal_sale`, `status_sale`, `id_admin_sale`, `id_client_sale`, `id_office_sale`, `date_created_sale`, `date_updated_sale`) VALUES
(3, 24, 9, 'IVA', 19, 0, 5, 5250, 'Completada', 6, 1, 2, '2026-01-29', '2026-01-30 03:19:56'),
(14, 35, 3, 'IVA', 19, 0, 1, 206, 'Completada', 7, 1, 1, '2026-01-30', '2026-01-30 15:55:46'),
(15, 37, 3, 'IVA', 19, 0, 2, 412, 'Completada', 7, 2, 1, '2026-01-30', '2026-01-30 15:56:53'),
(16, 39, 1, 'IVA', 19, 0, 1, 1030, 'Completada', 7, 1, 1, '2026-01-30', '2026-01-30 15:58:03'),
(17, 42, 2, 'IVA', 19, 0, 1, 10.2, 'Completada', 6, 1, 2, '2026-01-30', '2026-01-30 16:05:33'),
(18, 41, 9, 'IVA', 19, 0, 1, 1050, 'Completada', 6, 1, 2, '2026-01-30', '2026-01-30 16:07:02'),
(29, 44, 10, 'IVA', 19, 0, 1, 101, 'Completada', 6, 1, 2, '2026-01-30', '2026-01-30 21:58:29');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id_admin`);

--
-- Indices de la tabla `bills`
--
ALTER TABLE `bills`
  ADD PRIMARY KEY (`id_bill`);

--
-- Indices de la tabla `cashs`
--
ALTER TABLE `cashs`
  ADD PRIMARY KEY (`id_cash`);

--
-- Indices de la tabla `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id_category`);

--
-- Indices de la tabla `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id_client`);

--
-- Indices de la tabla `columns`
--
ALTER TABLE `columns`
  ADD PRIMARY KEY (`id_column`);

--
-- Indices de la tabla `files`
--
ALTER TABLE `files`
  ADD PRIMARY KEY (`id_file`);

--
-- Indices de la tabla `folders`
--
ALTER TABLE `folders`
  ADD PRIMARY KEY (`id_folder`);

--
-- Indices de la tabla `modules`
--
ALTER TABLE `modules`
  ADD PRIMARY KEY (`id_module`);

--
-- Indices de la tabla `offices`
--
ALTER TABLE `offices`
  ADD PRIMARY KEY (`id_office`);

--
-- Indices de la tabla `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id_order`);

--
-- Indices de la tabla `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id_page`);

--
-- Indices de la tabla `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id_product`);

--
-- Indices de la tabla `purchases`
--
ALTER TABLE `purchases`
  ADD PRIMARY KEY (`id_purchase`);

--
-- Indices de la tabla `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`id_sale`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `admins`
--
ALTER TABLE `admins`
  MODIFY `id_admin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `bills`
--
ALTER TABLE `bills`
  MODIFY `id_bill` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `cashs`
--
ALTER TABLE `cashs`
  MODIFY `id_cash` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `categories`
--
ALTER TABLE `categories`
  MODIFY `id_category` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `clients`
--
ALTER TABLE `clients`
  MODIFY `id_client` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `columns`
--
ALTER TABLE `columns`
  MODIFY `id_column` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=89;

--
-- AUTO_INCREMENT de la tabla `files`
--
ALTER TABLE `files`
  MODIFY `id_file` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `folders`
--
ALTER TABLE `folders`
  MODIFY `id_folder` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `modules`
--
ALTER TABLE `modules`
  MODIFY `id_module` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `offices`
--
ALTER TABLE `offices`
  MODIFY `id_office` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `orders`
--
ALTER TABLE `orders`
  MODIFY `id_order` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT de la tabla `pages`
--
ALTER TABLE `pages`
  MODIFY `id_page` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `products`
--
ALTER TABLE `products`
  MODIFY `id_product` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `purchases`
--
ALTER TABLE `purchases`
  MODIFY `id_purchase` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `sales`
--
ALTER TABLE `sales`
  MODIFY `id_sale` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
