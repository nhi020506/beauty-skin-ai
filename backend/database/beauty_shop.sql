-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 09, 2026 at 10:21 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `beauty_shop`
--

-- --------------------------------------------------------

--
-- Table structure for table `activitylogs`
--

CREATE TABLE `activitylogs` (
  `Id` int(11) NOT NULL,
  `StaffId` int(11) DEFAULT NULL,
  `Action` varchar(50) NOT NULL,
  `TargetType` varchar(50) DEFAULT NULL,
  `TargetId` int(11) DEFAULT NULL,
  `Detail` varchar(500) DEFAULT NULL,
  `CreatedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `Id` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `LogoUrl` varchar(500) DEFAULT NULL,
  `Country` varchar(100) DEFAULT NULL,
  `Description` varchar(500) DEFAULT NULL,
  `IsActive` bit(1) DEFAULT b'1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`Id`, `Name`, `LogoUrl`, `Country`, `Description`, `IsActive`) VALUES
(1, 'La Roche-Posay', NULL, 'Pháp', NULL, b'1'),
(2, 'The Ordinary', NULL, 'Canada', NULL, b'1'),
(3, 'Cocoon', NULL, 'Việt Nam', NULL, b'1');

-- --------------------------------------------------------

--
-- Table structure for table `cartitems`
--

CREATE TABLE `cartitems` (
  `Id` int(11) NOT NULL,
  `CartId` int(11) NOT NULL,
  `ProductVariantId` int(11) NOT NULL,
  `Quantity` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `Id` int(11) NOT NULL,
  `CustomerId` int(11) NOT NULL,
  `CreatedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `Id` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `IsActive` bit(1) DEFAULT b'1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`Id`, `Name`, `IsActive`) VALUES
(1, 'Chăm sóc da mặt', b'1'),
(2, 'Trang điểm', b'1');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `Id` int(11) NOT NULL,
  `FullName` varchar(100) NOT NULL,
  `PhoneNumber` varchar(15) NOT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `PasswordHash` varchar(255) DEFAULT NULL,
  `Address` varchar(300) DEFAULT NULL,
  `IsActive` bit(1) DEFAULT b'1',
  `CreatedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `detectedlesions`
--

CREATE TABLE `detectedlesions` (
  `Id` int(11) NOT NULL,
  `AnalysisId` int(11) NOT NULL,
  `ClassName` varchar(50) NOT NULL,
  `Confidence` decimal(5,4) NOT NULL,
  `BboxJson` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `inventorylogs`
--

CREATE TABLE `inventorylogs` (
  `Id` int(11) NOT NULL,
  `ProductVariantId` int(11) NOT NULL,
  `ChangeQuantity` int(11) NOT NULL,
  `Type` varchar(20) NOT NULL,
  `Note` varchar(300) DEFAULT NULL,
  `StaffId` int(11) DEFAULT NULL,
  `OrderId` int(11) DEFAULT NULL,
  `CreatedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `Id` int(11) NOT NULL,
  `StaffId` int(11) DEFAULT NULL,
  `Title` varchar(200) NOT NULL,
  `Message` varchar(500) NOT NULL,
  `Type` varchar(50) NOT NULL,
  `IsRead` bit(1) DEFAULT b'0',
  `CreatedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orderdetails`
--

CREATE TABLE `orderdetails` (
  `Id` int(11) NOT NULL,
  `OrderId` int(11) DEFAULT NULL,
  `ProductId` int(11) DEFAULT NULL,
  `ProductVariantId` int(11) DEFAULT NULL,
  `Snapshot_ProductName` varchar(200) NOT NULL,
  `Snapshot_Color` varchar(50) DEFAULT NULL,
  `Snapshot_Volume` varchar(50) DEFAULT NULL,
  `Quantity` int(11) NOT NULL,
  `UnitPrice` decimal(18,2) NOT NULL,
  `SubTotal` decimal(18,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `Id` int(11) NOT NULL,
  `OrderCode` varchar(20) NOT NULL,
  `CustomerId` int(11) DEFAULT NULL,
  `CustomerName` varchar(100) NOT NULL,
  `CustomerPhone` varchar(15) NOT NULL,
  `CustomerAddress` varchar(300) DEFAULT NULL,
  `OrderDate` datetime DEFAULT current_timestamp(),
  `TotalAmount` decimal(18,2) NOT NULL,
  `DiscountAmount` decimal(18,2) DEFAULT 0.00,
  `FinalAmount` decimal(18,2) NOT NULL,
  `PromotionId` int(11) DEFAULT NULL,
  `PaymentMethod` varchar(50) NOT NULL,
  `PaymentStatus` varchar(20) DEFAULT 'Unpaid',
  `Status` varchar(20) DEFAULT 'Pending',
  `CreatedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orderstatushistory`
--

CREATE TABLE `orderstatushistory` (
  `Id` int(11) NOT NULL,
  `OrderId` int(11) DEFAULT NULL,
  `NewStatus` varchar(20) NOT NULL,
  `UpdatedBy` int(11) DEFAULT NULL,
  `Timestamp` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `Id` int(11) NOT NULL,
  `Code` varchar(50) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Module` varchar(50) NOT NULL,
  `IsLocked` bit(1) DEFAULT b'0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`Id`, `Code`, `Name`, `Module`, `IsLocked`) VALUES
(1, 'dashboard.view', 'Xem tổng quan', 'Tổng quan', b'0'),
(2, 'dashboard.revenue', 'Xem doanh thu, lợi nhuận, giá nhập', 'Tổng quan', b'0'),
(3, 'product.view', 'Xem sản phẩm', 'Sản phẩm', b'0'),
(4, 'product.create', 'Thêm sản phẩm', 'Sản phẩm', b'0'),
(5, 'product.update', 'Sửa thông tin sản phẩm', 'Sản phẩm', b'0'),
(6, 'product.price', 'Sửa giá nhập, giá bán', 'Sản phẩm', b'0'),
(7, 'product.delete', 'Ẩn / xóa sản phẩm', 'Sản phẩm', b'0'),
(8, 'inventory.update', 'Nhập / xuất kho', 'Kho', b'0'),
(9, 'inventory.history', 'Xem lịch sử nhập / xuất kho', 'Kho', b'0'),
(10, 'catalog.manage', 'Quản lý danh mục, loại, thương hiệu', 'Sản phẩm', b'0'),
(11, 'order.view', 'Xem đơn hàng', 'Đơn hàng', b'0'),
(12, 'order.confirm', 'Xác nhận đơn', 'Đơn hàng', b'0'),
(13, 'order.ship', 'Giao cho vận chuyển', 'Đơn hàng', b'0'),
(14, 'order.complete', 'Xác nhận hoàn thành', 'Đơn hàng', b'0'),
(15, 'order.cancel', 'Hủy đơn', 'Đơn hàng', b'0'),
(16, 'customer.view', 'Xem khách hàng', 'Khách hàng', b'0'),
(17, 'customer.lock', 'Khóa / mở khóa khách hàng', 'Khách hàng', b'0'),
(18, 'review.view', 'Xem đánh giá', 'Đánh giá', b'0'),
(19, 'review.approve', 'Duyệt / ẩn đánh giá', 'Đánh giá', b'0'),
(20, 'review.reply', 'Trả lời đánh giá', 'Đánh giá', b'0'),
(21, 'promotion.view', 'Xem khuyến mãi', 'Khuyến mãi', b'0'),
(22, 'promotion.manage', 'Tạo, sửa khuyến mãi', 'Khuyến mãi', b'0'),
(23, 'staff.manage', 'Quản lý nhân viên', 'Hệ thống', b'1'),
(24, 'role.manage', 'Quản lý phân quyền', 'Hệ thống', b'1');

-- --------------------------------------------------------

--
-- Table structure for table `productingredients`
--

CREATE TABLE `productingredients` (
  `Id` int(11) NOT NULL,
  `ProductId` int(11) NOT NULL,
  `IngredientName` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `productingredients`
--

INSERT INTO `productingredients` (`Id`, `ProductId`, `IngredientName`) VALUES
(1, 1, 'Zinc PCA'),
(2, 2, 'Niacinamide'),
(3, 2, 'Zinc PCA'),
(4, 3, 'Niacinamide'),
(5, 3, 'Salicylic Acid');

-- --------------------------------------------------------

--
-- Table structure for table `productrecommendations`
--

CREATE TABLE `productrecommendations` (
  `Id` int(11) NOT NULL,
  `AnalysisId` int(11) NOT NULL,
  `ProductId` int(11) NOT NULL,
  `Reason` varchar(500) DEFAULT NULL,
  `Feedback` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `productreviews`
--

CREATE TABLE `productreviews` (
  `Id` int(11) NOT NULL,
  `ProductId` int(11) DEFAULT NULL,
  `CustomerId` int(11) DEFAULT NULL,
  `OrderId` int(11) DEFAULT NULL,
  `Rating` int(11) NOT NULL,
  `Comment` varchar(1000) DEFAULT NULL,
  `IsApproved` bit(1) DEFAULT b'0',
  `CreatedAt` datetime DEFAULT current_timestamp(),
  `Reply` varchar(1000) DEFAULT NULL,
  `RepliedBy` int(11) DEFAULT NULL,
  `RepliedAt` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `Id` int(11) NOT NULL,
  `Name` varchar(200) NOT NULL,
  `CategoryId` int(11) DEFAULT NULL,
  `TypeId` int(11) DEFAULT NULL,
  `BrandId` int(11) DEFAULT NULL,
  `Description` text DEFAULT NULL,
  `Usage` varchar(500) DEFAULT NULL,
  `Origin` varchar(100) DEFAULT NULL,
  `Thumbnail` varchar(500) DEFAULT NULL,
  `IsActive` bit(1) DEFAULT b'1',
  `CreatedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`Id`, `Name`, `CategoryId`, `TypeId`, `BrandId`, `Description`, `Usage`, `Origin`, `Thumbnail`, `IsActive`, `CreatedAt`) VALUES
(1, 'Sữa rửa mặt Effaclar', 1, 1, 1, 'Làm sạch dịu nhẹ cho da dầu mụn', NULL, 'Pháp', NULL, b'1', '2026-12-07 18:56:21'),
(2, 'Serum Niacinamide 10% + Zinc 1%', 1, 2, 2, 'Hỗ trợ giảm dầu thừa và vết thâm', NULL, 'Canada', NULL, b'1', '2026-12-07 18:56:21'),
(3, 'Kem dưỡng Effaclar Duo+', 1, 3, 1, 'Hỗ trợ cải thiện mụn', NULL, 'Pháp', NULL, b'1', '2026-12-07 18:56:21'),
(4, 'Son kem bí đao', 2, 4, 3, 'Son thuần chay', NULL, 'Việt Nam', NULL, b'1', '2026-12-07 18:56:21');

-- --------------------------------------------------------

--
-- Table structure for table `productvariants`
--

CREATE TABLE `productvariants` (
  `Id` int(11) NOT NULL,
  `ProductId` int(11) DEFAULT NULL,
  `Color` varchar(50) DEFAULT NULL,
  `Volume` varchar(50) DEFAULT NULL,
  `CostPrice` decimal(18,2) NOT NULL,
  `SellingPrice` decimal(18,2) NOT NULL,
  `StockQuantity` int(11) DEFAULT 0,
  `ImageUrl` varchar(500) DEFAULT NULL,
  `IsActive` bit(1) DEFAULT b'1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `productvariants`
--

INSERT INTO `productvariants` (`Id`, `ProductId`, `Color`, `Volume`, `CostPrice`, `SellingPrice`, `StockQuantity`, `ImageUrl`, `IsActive`) VALUES
(1, 1, NULL, '200ml', 250000.00, 350000.00, 50, NULL, b'1'),
(2, 1, NULL, '400ml', 400000.00, 550000.00, 20, NULL, b'1'),
(3, 2, NULL, '30ml', 200000.00, 320000.00, 40, NULL, b'1'),
(4, 3, NULL, '40ml', 300000.00, 420000.00, 30, NULL, b'1'),
(5, 4, 'Đỏ gạch', '5g', 90000.00, 165000.00, 60, NULL, b'1'),
(6, 4, 'Hồng đất', '5g', 90000.00, 165000.00, 45, NULL, b'1');

-- --------------------------------------------------------

--
-- Table structure for table `promotionproducts`
--

CREATE TABLE `promotionproducts` (
  `Id` int(11) NOT NULL,
  `PromotionId` int(11) DEFAULT NULL,
  `ProductId` int(11) DEFAULT NULL,
  `ProductVariantId` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `promotions`
--

CREATE TABLE `promotions` (
  `Id` int(11) NOT NULL,
  `Name` varchar(200) NOT NULL,
  `Value` decimal(18,2) NOT NULL,
  `UsageLimit` int(11) DEFAULT NULL,
  `UsedCount` int(11) DEFAULT 0,
  `StartDate` datetime NOT NULL,
  `EndDate` datetime NOT NULL,
  `IsActive` bit(1) DEFAULT b'1',
  `Description` varchar(500) DEFAULT NULL,
  `CreatedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rolepermissions`
--

CREATE TABLE `rolepermissions` (
  `RoleId` int(11) NOT NULL,
  `PermissionId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rolepermissions`
--

INSERT INTO `rolepermissions` (`RoleId`, `PermissionId`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 5),
(1, 6),
(1, 7),
(1, 8),
(1, 9),
(1, 10),
(1, 11),
(1, 12),
(1, 13),
(1, 14),
(1, 15),
(1, 16),
(1, 17),
(1, 18),
(1, 19),
(1, 20),
(1, 21),
(1, 22),
(1, 23),
(1, 24),
(2, 1),
(2, 3),
(2, 11),
(2, 12),
(2, 14),
(2, 15),
(2, 16),
(2, 21),
(3, 1),
(3, 3),
(3, 8),
(3, 9),
(3, 11),
(3, 13),
(4, 1),
(4, 3),
(4, 11),
(4, 16),
(4, 18),
(4, 19),
(4, 20),
(4, 21);

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `Id` int(11) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `Description` varchar(200) DEFAULT NULL,
  `IsActive` bit(1) DEFAULT b'1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`Id`, `Name`, `Description`, `IsActive`) VALUES
(1, 'Admin', 'Quản trị toàn bộ hệ thống', b'1'),
(2, 'Sales', 'Nhân viên bán hàng', b'1'),
(3, 'Warehouse', 'Nhân viên kho', b'1'),
(4, 'Consultant', 'Nhân viên tư vấn', b'1');

-- --------------------------------------------------------

--
-- Table structure for table `skinanalyses`
--

CREATE TABLE `skinanalyses` (
  `Id` int(11) NOT NULL,
  `CustomerId` int(11) NOT NULL,
  `ImagePath` varchar(500) NOT NULL,
  `Status` varchar(20) DEFAULT 'Pending',
  `ModelVersion` varchar(50) DEFAULT NULL,
  `ResultJson` text DEFAULT NULL,
  `CreatedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `skinprofiles`
--

CREATE TABLE `skinprofiles` (
  `Id` int(11) NOT NULL,
  `CustomerId` int(11) NOT NULL,
  `SkinType` varchar(50) DEFAULT NULL,
  `Concerns` varchar(500) DEFAULT NULL,
  `QuestionnaireJson` text DEFAULT NULL,
  `UpdatedAt` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `Id` int(11) NOT NULL,
  `FullName` varchar(100) NOT NULL,
  `Username` varchar(50) NOT NULL,
  `PasswordHash` varchar(255) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `RoleId` int(11) DEFAULT NULL,
  `IsActive` bit(1) DEFAULT b'1',
  `CreatedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `types`
--

CREATE TABLE `types` (
  `Id` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `CategoryId` int(11) DEFAULT NULL,
  `IsActive` bit(1) DEFAULT b'1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `types`
--

INSERT INTO `types` (`Id`, `Name`, `CategoryId`, `IsActive`) VALUES
(1, 'Sữa rửa mặt', 1, b'1'),
(2, 'Serum', 1, b'1'),
(3, 'Kem dưỡng', 1, b'1'),
(4, 'Son môi', 2, b'1');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activitylogs`
--
ALTER TABLE `activitylogs`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `StaffId` (`StaffId`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `Name` (`Name`);

--
-- Indexes for table `cartitems`
--
ALTER TABLE `cartitems`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `CartId` (`CartId`,`ProductVariantId`),
  ADD KEY `ProductVariantId` (`ProductVariantId`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `CustomerId` (`CustomerId`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `PhoneNumber` (`PhoneNumber`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- Indexes for table `detectedlesions`
--
ALTER TABLE `detectedlesions`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `AnalysisId` (`AnalysisId`);

--
-- Indexes for table `inventorylogs`
--
ALTER TABLE `inventorylogs`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `ProductVariantId` (`ProductVariantId`),
  ADD KEY `StaffId` (`StaffId`),
  ADD KEY `OrderId` (`OrderId`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `StaffId` (`StaffId`);

--
-- Indexes for table `orderdetails`
--
ALTER TABLE `orderdetails`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `OrderId` (`OrderId`),
  ADD KEY `ProductId` (`ProductId`),
  ADD KEY `ProductVariantId` (`ProductVariantId`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `OrderCode` (`OrderCode`),
  ADD KEY `CustomerId` (`CustomerId`),
  ADD KEY `PromotionId` (`PromotionId`);

--
-- Indexes for table `orderstatushistory`
--
ALTER TABLE `orderstatushistory`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `OrderId` (`OrderId`),
  ADD KEY `UpdatedBy` (`UpdatedBy`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `Code` (`Code`);

--
-- Indexes for table `productingredients`
--
ALTER TABLE `productingredients`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `ProductId` (`ProductId`);

--
-- Indexes for table `productrecommendations`
--
ALTER TABLE `productrecommendations`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `AnalysisId` (`AnalysisId`),
  ADD KEY `ProductId` (`ProductId`);

--
-- Indexes for table `productreviews`
--
ALTER TABLE `productreviews`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `ProductId` (`ProductId`),
  ADD KEY `CustomerId` (`CustomerId`),
  ADD KEY `OrderId` (`OrderId`),
  ADD KEY `RepliedBy` (`RepliedBy`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `CategoryId` (`CategoryId`),
  ADD KEY `TypeId` (`TypeId`),
  ADD KEY `BrandId` (`BrandId`);

--
-- Indexes for table `productvariants`
--
ALTER TABLE `productvariants`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `ProductId` (`ProductId`);

--
-- Indexes for table `promotionproducts`
--
ALTER TABLE `promotionproducts`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `PromotionId` (`PromotionId`),
  ADD KEY `ProductId` (`ProductId`),
  ADD KEY `ProductVariantId` (`ProductVariantId`);

--
-- Indexes for table `promotions`
--
ALTER TABLE `promotions`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `rolepermissions`
--
ALTER TABLE `rolepermissions`
  ADD PRIMARY KEY (`RoleId`,`PermissionId`),
  ADD KEY `PermissionId` (`PermissionId`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `Name` (`Name`);

--
-- Indexes for table `skinanalyses`
--
ALTER TABLE `skinanalyses`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `CustomerId` (`CustomerId`);

--
-- Indexes for table `skinprofiles`
--
ALTER TABLE `skinprofiles`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `CustomerId` (`CustomerId`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `Username` (`Username`),
  ADD UNIQUE KEY `Email` (`Email`),
  ADD KEY `RoleId` (`RoleId`);

--
-- Indexes for table `types`
--
ALTER TABLE `types`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `CategoryId` (`CategoryId`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activitylogs`
--
ALTER TABLE `activitylogs`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `cartitems`
--
ALTER TABLE `cartitems`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `detectedlesions`
--
ALTER TABLE `detectedlesions`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `inventorylogs`
--
ALTER TABLE `inventorylogs`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orderdetails`
--
ALTER TABLE `orderdetails`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orderstatushistory`
--
ALTER TABLE `orderstatushistory`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `productingredients`
--
ALTER TABLE `productingredients`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `productrecommendations`
--
ALTER TABLE `productrecommendations`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `productreviews`
--
ALTER TABLE `productreviews`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `productvariants`
--
ALTER TABLE `productvariants`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `promotionproducts`
--
ALTER TABLE `promotionproducts`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `promotions`
--
ALTER TABLE `promotions`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `skinanalyses`
--
ALTER TABLE `skinanalyses`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `skinprofiles`
--
ALTER TABLE `skinprofiles`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `types`
--
ALTER TABLE `types`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activitylogs`
--
ALTER TABLE `activitylogs`
  ADD CONSTRAINT `activitylogs_ibfk_1` FOREIGN KEY (`StaffId`) REFERENCES `staff` (`Id`);

--
-- Constraints for table `cartitems`
--
ALTER TABLE `cartitems`
  ADD CONSTRAINT `cartitems_ibfk_1` FOREIGN KEY (`CartId`) REFERENCES `carts` (`Id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cartitems_ibfk_2` FOREIGN KEY (`ProductVariantId`) REFERENCES `productvariants` (`Id`);

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_ibfk_1` FOREIGN KEY (`CustomerId`) REFERENCES `customers` (`Id`) ON DELETE CASCADE;

--
-- Constraints for table `detectedlesions`
--
ALTER TABLE `detectedlesions`
  ADD CONSTRAINT `detectedlesions_ibfk_1` FOREIGN KEY (`AnalysisId`) REFERENCES `skinanalyses` (`Id`) ON DELETE CASCADE;

--
-- Constraints for table `inventorylogs`
--
ALTER TABLE `inventorylogs`
  ADD CONSTRAINT `inventorylogs_ibfk_1` FOREIGN KEY (`ProductVariantId`) REFERENCES `productvariants` (`Id`),
  ADD CONSTRAINT `inventorylogs_ibfk_2` FOREIGN KEY (`StaffId`) REFERENCES `staff` (`Id`),
  ADD CONSTRAINT `inventorylogs_ibfk_3` FOREIGN KEY (`OrderId`) REFERENCES `orders` (`Id`);

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`StaffId`) REFERENCES `staff` (`Id`);

--
-- Constraints for table `orderdetails`
--
ALTER TABLE `orderdetails`
  ADD CONSTRAINT `orderdetails_ibfk_1` FOREIGN KEY (`OrderId`) REFERENCES `orders` (`Id`),
  ADD CONSTRAINT `orderdetails_ibfk_2` FOREIGN KEY (`ProductId`) REFERENCES `products` (`Id`),
  ADD CONSTRAINT `orderdetails_ibfk_3` FOREIGN KEY (`ProductVariantId`) REFERENCES `productvariants` (`Id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`CustomerId`) REFERENCES `customers` (`Id`),
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`PromotionId`) REFERENCES `promotions` (`Id`);

--
-- Constraints for table `orderstatushistory`
--
ALTER TABLE `orderstatushistory`
  ADD CONSTRAINT `orderstatushistory_ibfk_1` FOREIGN KEY (`OrderId`) REFERENCES `orders` (`Id`),
  ADD CONSTRAINT `orderstatushistory_ibfk_2` FOREIGN KEY (`UpdatedBy`) REFERENCES `staff` (`Id`);

--
-- Constraints for table `productingredients`
--
ALTER TABLE `productingredients`
  ADD CONSTRAINT `productingredients_ibfk_1` FOREIGN KEY (`ProductId`) REFERENCES `products` (`Id`) ON DELETE CASCADE;

--
-- Constraints for table `productrecommendations`
--
ALTER TABLE `productrecommendations`
  ADD CONSTRAINT `productrecommendations_ibfk_1` FOREIGN KEY (`AnalysisId`) REFERENCES `skinanalyses` (`Id`) ON DELETE CASCADE,
  ADD CONSTRAINT `productrecommendations_ibfk_2` FOREIGN KEY (`ProductId`) REFERENCES `products` (`Id`);

--
-- Constraints for table `productreviews`
--
ALTER TABLE `productreviews`
  ADD CONSTRAINT `productreviews_ibfk_1` FOREIGN KEY (`ProductId`) REFERENCES `products` (`Id`),
  ADD CONSTRAINT `productreviews_ibfk_2` FOREIGN KEY (`CustomerId`) REFERENCES `customers` (`Id`),
  ADD CONSTRAINT `productreviews_ibfk_3` FOREIGN KEY (`OrderId`) REFERENCES `orders` (`Id`),
  ADD CONSTRAINT `productreviews_ibfk_4` FOREIGN KEY (`RepliedBy`) REFERENCES `staff` (`Id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`CategoryId`) REFERENCES `categories` (`Id`),
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`TypeId`) REFERENCES `types` (`Id`),
  ADD CONSTRAINT `products_ibfk_3` FOREIGN KEY (`BrandId`) REFERENCES `brands` (`Id`);

--
-- Constraints for table `productvariants`
--
ALTER TABLE `productvariants`
  ADD CONSTRAINT `productvariants_ibfk_1` FOREIGN KEY (`ProductId`) REFERENCES `products` (`Id`);

--
-- Constraints for table `promotionproducts`
--
ALTER TABLE `promotionproducts`
  ADD CONSTRAINT `promotionproducts_ibfk_1` FOREIGN KEY (`PromotionId`) REFERENCES `promotions` (`Id`),
  ADD CONSTRAINT `promotionproducts_ibfk_2` FOREIGN KEY (`ProductId`) REFERENCES `products` (`Id`),
  ADD CONSTRAINT `promotionproducts_ibfk_3` FOREIGN KEY (`ProductVariantId`) REFERENCES `productvariants` (`Id`);

--
-- Constraints for table `rolepermissions`
--
ALTER TABLE `rolepermissions`
  ADD CONSTRAINT `rolepermissions_ibfk_1` FOREIGN KEY (`RoleId`) REFERENCES `roles` (`Id`) ON DELETE CASCADE,
  ADD CONSTRAINT `rolepermissions_ibfk_2` FOREIGN KEY (`PermissionId`) REFERENCES `permissions` (`Id`) ON DELETE CASCADE;

--
-- Constraints for table `skinanalyses`
--
ALTER TABLE `skinanalyses`
  ADD CONSTRAINT `skinanalyses_ibfk_1` FOREIGN KEY (`CustomerId`) REFERENCES `customers` (`Id`) ON DELETE CASCADE;

--
-- Constraints for table `skinprofiles`
--
ALTER TABLE `skinprofiles`
  ADD CONSTRAINT `skinprofiles_ibfk_1` FOREIGN KEY (`CustomerId`) REFERENCES `customers` (`Id`) ON DELETE CASCADE;

--
-- Constraints for table `staff`
--
ALTER TABLE `staff`
  ADD CONSTRAINT `staff_ibfk_1` FOREIGN KEY (`RoleId`) REFERENCES `roles` (`Id`);

--
-- Constraints for table `types`
--
ALTER TABLE `types`
  ADD CONSTRAINT `types_ibfk_1` FOREIGN KEY (`CategoryId`) REFERENCES `categories` (`Id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
