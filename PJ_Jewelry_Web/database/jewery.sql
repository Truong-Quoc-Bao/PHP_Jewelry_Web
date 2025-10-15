-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: localhost
-- Thời gian đã tạo: Th5 07, 2024 lúc 05:53 AM
-- Phiên bản máy phục vụ: 10.4.28-MariaDB
-- Phiên bản PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `ban_trang_suc`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `admin_name` varchar(100) DEFAULT NULL,
  `birthday` date DEFAULT NULL,
  `picture` varchar(250) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(100) DEFAULT NULL,
  `mssv` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `admin`
--

INSERT INTO `admin` (`id`, `admin_name`, `birthday`, `picture`, `email`, `password`, `phone`, `address`, `mssv`) VALUES
(1, 'Lê Tấn Đạt', '2004-07-16', '/Web_Jewlry_Project_GIT/Jewelry_Web/MANAGE/modules/admin/dat.jpg', 'dat16072004@gmail.com', 'datle16072004', '0906910936', '70 Nguyễn Sỹ Sách, p15, Tân Bình, TPHCM', '3122411038'),
(2, 'Trần Thiện Tâm', '2004-04-22', '/Web_Jewlry_Project_GIT/Jewelry_Web/MANAGE/modules/admin/tam.jpg', 'tranthientam220404@gmail.com', 'Ttam0105', '0898437317', 'Long An', '31224111179'),
(3, 'Trương Quốc Bảo', '2004-04-19', '/Web_Jewlry_Project_GIT/Jewelry_Web/MANAGE/modules/admin/bao.jpg', 'baodeptrai1904@gmail.com', 'quocbao1904', '0399503025', '915 Phước Kiển, Nhà Bè, TPHCM', '3122411016'),
(4, 'Trần Gia Phúc', '2004-12-03', '/Web_Jewlry_Project_GIT/Jewelry_Web/MANAGE/modules/admin/phuc.jpg', 'sibachao003@gmail.com', 'tiennhieudabuoidenxi', '0938456402', '766 Cách Mạng Tháng 8, p5, Tân Bình, TPHCM', '3122411158'),
(5, 'bảo đạt', NULL, NULL, 'datle123@gmail.com', '11111111', '0906910936', 'dsasdas', '3122411039');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `only_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `user_id` int(11) NOT NULL,
  `customer_phone` int(10) NOT NULL,
  `gender` varchar(5) NOT NULL,
  `province` varchar(50) NOT NULL,
  `district` varchar(50) NOT NULL,
  `ward` varchar(50) NOT NULL,
  `customer_address` varchar(255) NOT NULL,
  `ship` varchar(20) NOT NULL,
  `payment_methods` varchar(100) NOT NULL,
  `total_price` int(20) NOT NULL,
  `status` varchar(255) NOT NULL,
  `orders_date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `orders`
--

INSERT INTO `orders` (`id`, `only_id`, `user_id`, `customer_phone`, `gender`, `province`, `district`, `ward`, `customer_address`, `ship`, `payment_methods`, `total_price`, `status`, `orders_date`) VALUES
(697, 'LGY7NMKE', 116, 978564534, 'Anh', 'Hồ Chí Minh', 'Tân Bình', '15', '70/26', 'Nhận tại cửa hàng', 'Momo', 575, 'Đã xác nhận', '2024-05-07 04:48:11'),
(698, 'VRFO0U35', 116, 978564534, 'Anh', 'Hồ Chí Minh', 'Tân Bình', '15', '70/26', 'Nhận tại cửa hàng', 'Chuyển khoản', 475, 'Đã xác nhận', '2024-05-07 04:59:51'),
(699, '7ZYGLM0A', 116, 978564534, 'Anh', 'Hồ Chí Minh', 'Tân Bình', '15', '70/26', 'Giao hàng qua đêm', 'Momo', 475, 'Đã xác nhận', '2024-05-07 05:34:55'),
(700, '8WE0E5ZA', 116, 978675643, 'Chị', 'áDSADADASDASD', 'Á', 'DA', 'SD\r\nÁD\r\nÁD', 'Giao hàng tiêu chuẩn', 'Thanh toán khi nhận hàng', 435, 'Đã xác nhận', '2024-05-07 06:30:17'),
(701, 'FCI9NSNF', 116, 989787867, 'Anh', 'sadasd', 'ád', 'ád', 'ád', 'Giao hàng tiêu chuẩn', 'Thanh toán khi nhận hàng', 845, 'Đã xác nhận', '2024-05-07 09:29:22'),
(702, '36S2YCGG', 116, 987787867, 'Anh', 'dấ', 'ád', 'á', 'da\r\nsd', 'Nhận tại cửa hàng', 'Thanh toán khi nhận hàng', 475, 'Đã xác nhận', '2024-05-07 09:32:30'),
(703, 'JJBLY3UI', 117, 989675645, 'Chị', 'bán', 'sdasd', 'ád', 'ád\r\nád', 'Giao hàng tiêu chuẩn', 'Thanh toán khi nhận hàng', 1335, 'Đã xác nhận', '2024-05-07 09:53:41'),
(704, 'L3OMNCZ7', 117, 989675645, 'Chị', 'bán', 'sdasd', 'ád', 'ád\r\nád', 'Giao hàng tiêu chuẩn', 'Thanh toán khi nhận hàng', 475, 'Đã xác nhận', '2024-05-07 10:47:23');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `ten_san_pham` varchar(100) NOT NULL,
  `mo_ta` varchar(10000) NOT NULL,
  `gia_tien` decimal(10,3) NOT NULL,
  `anh_san_pham` varchar(255) NOT NULL,
  `phan_loai` varchar(20) NOT NULL,
  `tinh_trang` varchar(100) NOT NULL,
  `so_luong` int(11) NOT NULL,
  `all_items` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`id`, `ten_san_pham`, `mo_ta`, `gia_tien`, `anh_san_pham`, `phan_loai`, `tinh_trang`, `so_luong`, `all_items`) VALUES
(1, 'E STUD HEART LINE GEM', '', 290.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-7-053-1-3.jpg?v=1704957881057', 'bong tai', '', 19, 'all items'),
(9, 'BRA 4 BUBBLE FLOWER GEM', 'Thông tin sản phẩm đang được cập nhật.', 490.000, 'https://bizweb.dktcdn.net/thumb/1024x1024/100/302/551/products/compressed-editted-cropbi-2311-1-114-1.jpg?v=1703585173333', 'lac tay bac', 'tốt', 12, 'all items'),
(11, 'BRA MULTI BIG HEART TAG', 'Thông tin sản phẩm đang được cập nhật.', 370.000, 'https://bizweb.dktcdn.net/thumb/1024x1024/100/302/551/products/compressed-editted-cropbi-2311-1-007-1.jpg?v=1703585048970', 'lac tay bac', 'tốt', 100, 'all items'),
(13, 'BRA BIG CZ CLOVER GEM STONE AND BALL', 'Thông tin sản phẩm đang được cập nhật.', 330.000, 'https://bizweb.dktcdn.net/thumb/1024x1024/100/302/551/products/compressed-cropped-resized-hda0004-21303-1.jpg?v=1695288791743', 'lac tay bac', 'tốt', 8, 'all items'),
(16, 'BRA 5 HEART GEM', 'Thông tin sản phẩm đang được cập nhật.\r\n', 490.000, 'https://bizweb.dktcdn.net/thumb/1024x1024/100/302/551/products/compressed-cropbi-2307-1-130-1.jpg?v=1695287429550', 'lac tay bac', '', 22, 'all items'),
(17, 'BRA BIG STAR AND TINY STAR GEM', 'Thông tin sản phẩm đang được cập nhật.', 390.000, 'https://bizweb.dktcdn.net/thumb/1024x1024/100/302/551/products/compressed-cropbi-2307-1-131.jpg?v=1695287131797', 'lac tay bac', '', 11, 'all items'),
(18, 'BRA CLOUD TRIPLE STAR', 'Thông tin sản phẩm đang được cập nhật.', 370.000, 'https://bizweb.dktcdn.net/thumb/1024x1024/100/302/551/products/compressed-cropna-2307-1-018-1.jpg?v=1695286754607', 'lac tay bac', '', 12, 'all items'),
(21, 'BRA STAR GEM', 'Thông tin sản phẩm đang được cập nhật.', 450.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropna-2307-1-012.jpg?v=1694602240730', 'lac tay bac', '', 11, 'all items'),
(22, 'BRA OPAL STONE', 'Thông tin sản phẩm đang được cập nhật.', 490.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropna-2307-1-008.jpg?v=1695286928170', 'lac tay bac', '', 11, 'all items'),
(23, 'BRA CIRCLE TAG STAR', 'Thông tin sản phẩm đang được cập nhật.', 370.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropna-2307-1-003.jpg?v=1695287081863', 'lac tay bac', '', 12, 'all items'),
(47, 'BRA CRESCENT MOON TINY GEM AND DOUBLE STAR', '', 490.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropbi-2306-1-031.jpg?v=1695287507977', 'lac tay bac', '', 23, 'all items'),
(48, 'BRA UNIVERSE SUN CRESCENT MOON AND STAR GEM', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropbi-2306-1-019-1.jpg?v=1695287560343', 'lac tay bac', '', 34, 'all items'),
(49, 'BRA LONG INFINITY DOUBLE LINE HEART', '', 370.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropbi-2207-1-050.jpg?v=1691647362130', 'lac tay bac', '', 32, 'all items'),
(50, 'BRA CONNECTED CIRCLE TAG', '', 370.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropbi-2207-1-48.jpg?v=1686814957893', 'lac tay bac', '', 12, 'all items'),
(51, 'BRA BIG HEART GEM', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropbi-2207-1-47.jpg?v=1686814988353', 'lac tay bac', '', 12, 'all items'),
(52, 'BRA BOW MULTI TINY BALL SMALL CHAIN', '', 370.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropbi-2204-1-002.jpg?v=1686815038107', 'lac tay bac', '', 23, 'all items'),
(53, 'BRA MULTI TRIANGLE TINY GEM', '', 350.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropped-resized-bi-2110-1-049-21345-1.jpg?v=1641924113433', 'lac tay bac', '', 12, 'all items'),
(54, 'BRA HALF GEM HALF CHAIN SINGLE GEM', '', 590.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropped-resized-bi-2110-1-065-21275-1.jpg?v=1641925201840', 'lac tay bac', '', 21, 'all items'),
(55, 'BRA MULTI BUBBLE HEART OVAL CHAIN', '', 450.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropped-resized-bi-2110-1-086-21312-1.jpg?v=1641926846690', 'lac tay bac', '', 12, 'all items'),
(56, 'BRA TWIST FLOWER GEM AND DOUBLE GEM', '', 350.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropped-resized-bi-2110-1-062-21309-1.jpg?v=1641925066303', 'lac tay bac', '', 222, 'all items'),
(57, 'BRA UNISEX KNOT AND OVAL CHAIN', '', 790.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropped-resized-bi-2110-1-078-21260-1.jpg?v=1641925568337', 'lac tay bac', '', 12, 'all items'),
(58, 'BRA DOUBLE GEM AND CROWN GEM', '', 370.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropped-resized-bi-2110-1-091-21316-1.jpg?v=1641926892777', 'lac tay bac', '', 22, 'all items'),
(59, 'BRA UNISEX MIX CIRCLE AND OVAL CHAIN', '', 590.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropped-resized-bi-2110-1-076-21270-1.jpg?v=1641925376397', 'lac tay bac', '', 22, 'all items'),
(60, 'BRA DOUBLE DAISY FLOWER OXIDIZE', '', 550.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropped-resized-hd-2110-1-095-21258-1.jpg?v=1641928360657', 'lac tay bac', '', 32, 'all items'),
(61, 'BRA UNISEX TWIST OVAL CHAIN', '', 590.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropped-resized-bi-2110-1-075-21277-1.jpg?v=1641925330493', 'lac tay bac', '', 13, 'all items'),
(62, 'BRA THICK OVAL CHAIN POLE AND CIRCLE LOCK', '', 890.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropped-resized-bi-2110-1-057-21266-1.jpg?v=1641924582737', 'lac tay bac', '', 14, 'all items'),
(63, 'BRA GRABBING HAND', '', 590.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropped-resized-bi-2110-1-080-21288-1.jpg?v=1641926604427', 'lac tay bac', '', 15, 'all items'),
(64, 'BRA UNISEX OVAL WIRE CHAIN', '', 490.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropped-resized-bi-2110-1-074-21293-1.jpg?v=1641925292453', 'lac tay bac', '', 16, 'all items'),
(65, 'BRA KNOT INFINITY LINE CHAIN', '', 690.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropped-resized-bi-2110-2-090-21286-1.jpg?v=1641929059100', 'lac tay bac', '', 17, 'all items'),
(66, 'BRA DOUBLE BIG HEART SMALL HEART', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropped-resized-bi-2110-1-083-21318-1.jpg?v=1641926786890', 'lac tay bac', '', 18, 'all items'),
(67, 'BRA UNISEX BIG OVAL WIRE CHAIN POLE AND CIRCLE LOCK', '', 690.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropped-resized-bi-2110-1-073-21256-1.jpg?v=1641926562750', 'lac tay bac', '', 20, 'all items'),
(68, 'E STUD TWIST DOUBLE CIRCLE GEM', 'sản phẩm này là bông tai', 450.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropna-2311-7-104-1-1.jpg?v=1704956478230', 'bong tai', 'tốt', 12, 'all items'),
(69, 'E STUD BRAND ROSE OXIDIZE', 'này là bông tai', 450.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropna-2311-7-100-1-1.jpg?v=1704956075710', 'bong tai', '', 12, 'all items'),
(70, 'E STUD CZGEM DROP TINY CHAIN', 'bông tai', 350.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-7-050-1-1.jpg?v=1704957804010', 'bong tai', '', 10, 'all items'),
(71, 'E STUD DOUBLE STAR GEM', 'này là bông tai của nhóm tui', 450.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropna-2311-7-106-1-3.jpg?v=1704957031347', 'bong tai', '', 20, 'all items'),
(72, 'E STUD HEART LINE AND TINY GEM', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropna-2311-7-086-1-1.jpg?v=1704955900320', 'bong tai', '', 20, 'all items'),
(73, 'E STUD TWIST DOUBLE HEART', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropna-2311-7-102-1-1.jpg?v=1704956264013', 'bong tai', '', 20, 'all items'),
(74, 'E STUD TWIST DOUBLE BUTTERFLY', 'này là cái bông tai đẹp nhất thế giới', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropna-2311-7-103-1-1.jpg?v=1704956310840', 'bong tai', '', 10, 'all items'),
(75, 'E STUD DEVIL PINK GEM', '', 490.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropna-2311-7-091-1-1.jpg?v=1704955946047', 'bong tai', '', 23, 'all items'),
(76, 'E STUD STAR OXIDIZED', '', 250.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-7-060-1-1.jpg?v=1704957909683', 'bong tai', '', 12, 'all items'),
(77, 'E STUD HEART FIRE SNOW STONE AND GEM', '', 490.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropna-2311-7-096-1-1.jpg?v=1704955985740', 'bong tai', '', 20, 'all items'),
(78, 'E STUD CRESCENT MOON AND HEART GEM', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropna-2311-7-084-1-1.jpg?v=1704955849340', 'bong tai', '', 20, 'all items'),
(79, 'E STUD TWIST DOUBLE BLUE STONE', '', 450.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropna-2311-7-105-1-1.jpg?v=1704956987197', 'bong tai', '', 10, 'all items'),
(80, 'E STUD SUN GEM IN HEART', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropna-2311-7-097-1-1.jpg?v=1704956021433', 'bong tai', '', 12, 'all items'),
(81, 'E STUD CRESCENT MOON DROP SUN GEM', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropna-2311-7-018-1-1.jpg?v=1704955796213', 'bong tai', '', 10, 'all items'),
(82, 'E STUD STAR MULTI GEM AROUND', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropbi-2307-7-143.jpg?v=1695372047227', 'bong tai', '', 16, 'all items'),
(83, 'E STUD PLANET AND CRESCENT MOON GEM', '', 350.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropbi-2307-7-141.jpg?v=1695372082643', 'bong tai', '', 23, 'all items'),
(84, 'E STUD CURVE LINE BUTTERFLY GEM', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-crop0547-1.jpg?v=1695373809653', 'bong tai', '', 23, 'all items'),
(85, 'E STUD UNIVERSE SHOOTING STAR MULTI TAIL SQUARE', '', 350.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropbi-2306-7-043-1.jpg?v=1695372231987', 'bong tai', '', 19, 'all items'),
(86, 'E STUD SHOOTING STAR MULTI SQUARE GEM CURVE', '', 350.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropbi-2306-7-033.jpg?v=1695372361007', 'bong tai', '', 19, 'all items'),
(88, 'R MIDI HEART GEM PASSION LOVE', '', 550.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-042-1-1.jpg?v=1703586482763', 'nhan', '', 20, 'all items'),
(89, 'R MIDI BUBBLE HEART', '', 490.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-033-1.jpg?v=1703586087400', 'nhan', '', 12, 'all items'),
(90, 'R MIDI BIG CIRCLE GEM', '', 550.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-054-1-1.jpg?v=1703586736417', 'nhan', '', 20, 'all items'),
(91, 'R MIDI DOUBLE LINE MOON AND STAR', '', 650.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-034-1-1.jpg?v=1703586154697', 'nhan', '', 12, 'all items'),
(92, 'R MIDI TRIPLE RECTANGLE GEM', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-044-1-1.jpg?v=1703586529867', 'nhan', '', 19, 'all items'),
(93, 'R MIDI TWIST DOUBLE STAR GEM', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-046-1-1.jpg?v=1703586675967', 'nhan', '', 23, 'all items'),
(94, 'R MIDI BALL LINE TRIPLE GEM', '', 450.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-035-1-1.jpg?v=1703586202923', 'nhan', '', 12, 'all items'),
(95, 'R SIMPLE CROW MULTI GEM', '', 490.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-036-1-1.jpg?v=1703586263037', 'nhan', '', 10, 'all items'),
(96, 'R MIDI BRANCH WAVE TRIPLE GEM', '', 550.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-056-1.jpg?v=1703586791583', 'nhan', '', 19, 'all items'),
(97, 'R MIDI V CHAIN DROP HEART GEM', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-037-1-1.jpg?v=1703586308680', 'nhan', '', 23, 'all items'),
(98, 'R MIDI BLINK NAIL GEM', '', 690.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-039-1-1.jpg?v=1703586407983', 'nhan', '', 10, 'all items'),
(99, 'R MIDI 5 HEART LINE', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropna-2311-4-093-1-1.jpg?v=1703586058223', 'nhan', '', 23, 'all items'),
(100, 'R MIDI SKULL AND MULTI BONE', '', 450.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropna-2311-4-088-1-1.jpg?v=1703585953770', 'nhan', '', 12, 'all items'),
(101, 'R MIDI HAMMER 3MM', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-croptd-2307-4-066.jpg?v=1695117336340', 'nhan', '', 23, 'all items'),
(102, 'R MIDI HAMMER 5MM', '', 490.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-croptd-2307-4-087.jpg?v=1695117368517', 'nhan', '', 23, 'all items'),
(103, 'R MIDI CRESCENT MOON FULL GEM AND STAR', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropvi-2307-4-069-a81b5350-f62f-4c08-8a4d-3399c76594fb.jpg?v=1695117540240', 'nhan', '', 23, 'all items'),
(104, 'R MIDI BUTTERFLY MULTI GEM LINE', '', 450.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropvi-2307-4-072.jpg?v=1695117789330', 'nhan', '', 19, 'all items'),
(105, 'R MIDI DOUBLE BRANCH ROSE RED STONE OXIDIZE', '', 450.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropvi-2307-4-063.jpg?v=1695117243847', 'nhan', '', 20, 'all items'),
(106, 'R MIDI SHOOTING STAR GEM AND MULTI GEM', '', 550.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropvi-2307-4-069-xuo-i.jpg?v=1695121321887', 'nhan', '', 23, 'all items'),
(107, 'R MIDI MULTI TINY FLOWER GEM', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropna-2307-4-062.jpg?v=1695117026923', 'nhan', '', 23, 'all items'),
(108, 'R MIDI HEART GEM PASSION LOVE', '', 550.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-042-1-1.jpg?v=1703586482763', 'nhan', '', 20, 'all items'),
(109, 'R MIDI BUBBLE HEART', '', 490.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-033-1.jpg?v=1703586087400', 'nhan', '', 12, 'all items'),
(110, 'R MIDI BIG CIRCLE GEM', '', 550.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-054-1-1.jpg?v=1703586736417', 'nhan', '', 20, 'all items'),
(111, 'R MIDI DOUBLE LINE MOON AND STAR', '', 650.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-034-1-1.jpg?v=1703586154697', 'nhan', '', 12, 'all items'),
(112, 'R MIDI TRIPLE RECTANGLE GEM', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-044-1-1.jpg?v=1703586529867', 'nhan', '', 19, 'all items'),
(113, 'R MIDI TWIST DOUBLE STAR GEM', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-046-1-1.jpg?v=1703586675967', 'nhan', '', 23, 'all items'),
(114, 'R MIDI BALL LINE TRIPLE GEM', '', 450.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-035-1-1.jpg?v=1703586202923', 'nhan', '', 12, 'all items'),
(115, 'R SIMPLE CROW MULTI GEM', '', 490.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-036-1-1.jpg?v=1703586263037', 'nhan', '', 10, 'all items'),
(116, 'R MIDI BRANCH WAVE TRIPLE GEM', '', 550.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-056-1.jpg?v=1703586791583', 'nhan', '', 19, 'all items'),
(117, 'R MIDI V CHAIN DROP HEART GEM', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-037-1-1.jpg?v=1703586308680', 'nhan', '', 23, 'all items'),
(118, 'R MIDI BLINK NAIL GEM', '', 690.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropvi-2311-4-039-1-1.jpg?v=1703586407983', 'nhan', '', 10, 'all items'),
(119, 'R MIDI 5 HEART LINE', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropna-2311-4-093-1-1.jpg?v=1703586058223', 'nhan', '', 23, 'all items'),
(120, 'R MIDI SKULL AND MULTI BONE', '', 450.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropna-2311-4-088-1-1.jpg?v=1703585953770', 'nhan', '', 12, 'all items'),
(121, 'R MIDI HAMMER 3MM', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-croptd-2307-4-066.jpg?v=1695117336340', 'nhan', '', 23, 'all items'),
(122, 'R MIDI HAMMER 5MM', '', 490.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-croptd-2307-4-087.jpg?v=1695117368517', 'nhan', '', 23, 'all items'),
(123, 'R MIDI CRESCENT MOON FULL GEM AND STAR', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropvi-2307-4-069-a81b5350-f62f-4c08-8a4d-3399c76594fb.jpg?v=1695117540240', 'nhan', '', 23, 'all items'),
(124, 'R MIDI BUTTERFLY MULTI GEM LINE', '', 450.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropvi-2307-4-072.jpg?v=1695117789330', 'nhan', '', 19, 'all items'),
(125, 'R MIDI DOUBLE BRANCH ROSE RED STONE OXIDIZE', '', 450.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropvi-2307-4-063.jpg?v=1695117243847', 'nhan', '', 20, 'all items'),
(126, 'R MIDI SHOOTING STAR GEM AND MULTI GEM', '', 550.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropvi-2307-4-069-xuo-i.jpg?v=1695121321887', 'nhan', '', 23, 'all items'),
(127, 'R MIDI MULTI TINY FLOWER GEM', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropna-2307-4-062.jpg?v=1695117026923', 'nhan', '', 23, 'all items'),
(128, 'BRA UNIVERSE BIG PLANET CROSS GEM', '', 450.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-donehd-2401-1-048-1-1.jpg?v=1713414329593', 'lac tay bac', '', 12, 'all items'),
(129, 'BRA DRAGON FACE', '', 450.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-donehd-2401-1-041-1-1.jpg?v=1713414208067', 'lac tay bac', '', 12, 'all items'),
(130, 'BRA MIDI HAND CALCULATOR AND COIN', '', 590.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-donehd-2401-1-012-1-1.jpg?v=1713414353777', 'lac tay bac', '', 20, 'all items'),
(131, 'BRA MULTI CUTIES HEART', '', 750.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-donehd-2401-1-010-1-1.jpg?v=1713414388680', 'lac tay bac', '', 10, 'all items'),
(250, 'BRA CRESCENT STONE STAR GEM AND MULTI STAR', '', 490.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-editted-cropbi-2311-1-008-1-1.jpg?v=1703585093287', 'lac tay bac', '', 20, 'all items'),
(251, 'BRA PURPLE RABBIT MID-AUTUMN', '', 650.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-crop53bc7216-26c7-4733-83d7-43fa16cf954f-1-1.jpg?v=1695288390777', 'lac tay bac', '', 20, 'all items'),
(252, 'BRA UNISEX WIRE ART KNIT KNOT DOUBLE LINE', '', 690.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-crop0201-1.jpg?v=1695288111510', 'lac tay bac', '', 20, 'all items'),
(253, 'BRA AZURE BLUE STONE', '', 490.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropna-2307-1-009.jpg?v=1695286883857', 'lac tay bac', '', 23, 'all items'),
(254, 'BRA CRESCENT MOON GEM', '', 450.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropna-2307-1-017-1.jpg?v=1695286794020', 'lac tay bac', '', 23, 'all items'),
(255, 'BRA STAR FISH GEM HALF OVAL CHAIN', '', 450.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropbi-2306-1-016-copy.jpg?v=1695287751967', 'lac tay bac', '', 19, 'all items'),
(256, 'BRA UNIVERSE CHAIN CRESCENT MOON AND PLANET GEM', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropbi-2306-1-018.jpg?v=1695287672930', 'lac tay bac', '', 19, 'all items'),
(257, 'BRA OPAL HEART DOT LINE', '', 390.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropbi-2303-1-061-1.jpg?v=1685434784117', 'lac tay bac', '', 23, 'all items'),
(258, 'BRA CHAIN DROP CROWN KEY AND HEART GEM', '', 370.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropbi-2302-1-017-1.jpg?v=1685434754487', 'lac tay bac ', '', 23, 'all items'),
(259, 'BRA UNISEX BIG ADN OVAL THICK CHAIN', '', 1110.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropbi-2302-1-016-1-1.jpg?v=1685434722090', 'lac tay bac', '', 23, 'all items'),
(260, 'BRA OVAL CHAIN BIG HEART GEM', '', 890.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropbi-2302-1-006-1-1.jpg?v=1685434681667', 'lac tay bac', '', 19, 'all items'),
(261, 'BRA MULTI BUBBLE HEART CHAIN', '', 370.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropbi-2302-1-002-1-1.jpg?v=1685954760543', 'lac tay bac', '', 20, 'all items'),
(262, 'BRA PLANET MULTI GEM STAR AND CRESCENT MULTI GEM', '', 490.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropbi-2302-1-001-1-1.jpg?v=1685434614703', 'lac tay bac', '', 23, 'all items'),
(263, 'BRA UNISEX OVAL THICK CHAIN', '', 850.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/compressed-cropbi-2301-1-013.jpg?v=1695287826607', 'lac tay bac', '', 23, 'all items'),
(264, 'BRA CONNECTED HEART LINE', '', 490.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/danen-cropvi-2212-1-218-1-1.jpg?v=1684659296963', 'lac tay bac', '', 23, 'all items'),
(265, 'BRA DOUBLE LINE BALL CUTE REINDEER 3D', '', 490.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/danen-cropbi-2211-7-026-1-1.jpg?v=1684659400503', 'lac tay bac ', '', 19, 'all items'),
(266, 'BRA MULTI SNOWFLAKE GEM DOUBLE OVAL CHAIN BLUE STONE', '', 590.000, 'https://bizweb.dktcdn.net/thumb/large/100/302/551/products/danen-cropbi-2211-1-022-1.jpg?v=1684659563237', 'lac tay bac', '', 19, 'all items');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product_cart`
--

CREATE TABLE `product_cart` (
  `id` int(11) NOT NULL,
  `only_id` varchar(255) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_order` int(11) NOT NULL,
  `id_product` int(11) NOT NULL,
  `so_luong` int(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `product_cart`
--

INSERT INTO `product_cart` (`id`, `only_id`, `id_user`, `id_order`, `id_product`, `so_luong`) VALUES
(536, 'YN6Y9F6J', 116, 697, 266, 1),
(537, 'D52V5P00', 116, 697, 89, 1),
(538, '9RT8IWAK', 116, 697, 9, 1),
(539, 'D0Q9614J', 116, 700, 68, 1),
(540, 'BJUX8E4T', 116, 701, 9, 1),
(541, 'BJUX8E4T', 116, 701, 11, 1),
(542, '4YUWU45V', 116, 702, 9, 1),
(543, 'L9OYM7TQ', 117, 703, 9, 2),
(544, 'L9OYM7TQ', 117, 703, 11, 1),
(545, 'G537IDCQ', 117, 703, 9, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tokenloginadmin`
--

CREATE TABLE `tokenloginadmin` (
  `id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `token` varchar(100) NOT NULL,
  `reg_date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `first_name` varchar(225) NOT NULL,
  `last_name` varchar(225) NOT NULL,
  `email` varchar(225) NOT NULL,
  `phone_number` int(10) NOT NULL,
  `password` char(255) NOT NULL,
  `reg_date` datetime NOT NULL DEFAULT current_timestamp(),
  `update_date` datetime DEFAULT current_timestamp(),
  `status` int(11) DEFAULT NULL COMMENT '\r\n0',
  `ativeToken` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `email`, `phone_number`, `password`, `reg_date`, `update_date`, `status`, `ativeToken`) VALUES
(116, 'Đạt ', 'Lê', 'datle123@gmail.com', 987656748, '$2y$10$Bih5hW9jjcZCfkEQnpsRWexr82FpGDTEnFxOGzXcZ663VmaScQW8K', '2024-05-07 02:08:51', '2024-05-07 09:43:02', 0, ''),
(117, 'vshgasdsfsdfsdfsfd', 'dsvasdhgasz', 'fas123@gmail.com', 987654321, '$2y$10$jvekCCxeEWhwDiPcaCXMR.uQ89ojM3Jciy.QMdkq7UbubCq/PY8Fu', '2024-05-07 09:52:48', '2024-05-07 09:52:48', NULL, NULL);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `only_id` (`only_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `product_cart`
--
ALTER TABLE `product_cart`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_order` (`id_order`),
  ADD KEY `id_product` (`id_product`),
  ADD KEY `id_user` (`id_user`);

--
-- Chỉ mục cho bảng `tokenloginadmin`
--
ALTER TABLE `tokenloginadmin`
  ADD PRIMARY KEY (`id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=705;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=267;

--
-- AUTO_INCREMENT cho bảng `product_cart`
--
ALTER TABLE `product_cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=546;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=118;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `product_cart`
--
ALTER TABLE `product_cart`
  ADD CONSTRAINT `product_cart_ibfk_1` FOREIGN KEY (`id_order`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `product_cart_ibfk_2` FOREIGN KEY (`id_product`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `product_cart_ibfk_3` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`);

--
-- Các ràng buộc cho bảng `tokenloginadmin`
--
ALTER TABLE `tokenloginadmin`
  ADD CONSTRAINT `tokenloginadmin_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `admin` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
