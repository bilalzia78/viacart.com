 -- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 01, 2026 at 10:27 AM
-- Server version: 11.8.9-MariaDB-log
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `u344500041_viacart`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `password`, `created_at`) VALUES
(1, 'admin', '$2y$10$OfqgfY0t47OZc4kC7B197OCE61XE08wBbs9hkXNVS.6gKrH7fHUla', '2026-07-21 20:15:07');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `slug` varchar(150) NOT NULL,
  `image` varchar(500) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `image`, `description`, `meta_title`, `meta_description`, `created_at`) VALUES
(4, 'Women\'s Handbags', 'women-s-handbags', 'uploads/img_6a9283e111bbb2.53557495.png', '', '', '', '2026-07-21 20:24:36'),
(5, 'Toote bags', 'toote-bags', 'uploads/img_6a92840e51a345.13167611.png', '', '', '', '2026-07-21 20:25:00'),
(6, 'Office / Laptop Bags', 'office-laptop-bags', 'uploads/img_6a805afdba5e66.18952920.webp', '', '', '', '2026-07-21 21:17:47'),
(7, '2piece & 3piece Bags', '2piece-3piece-bags', 'uploads/img_6a805d1adf8e07.11797184.webp', '', '', '', '2026-07-21 21:18:10'),
(8, 'Travel & Duffle Bags', 'travel-duffle-bags', 'uploads/img_6a7f0bc9663648.77659006.png', '', '', '', '2026-07-21 21:18:32');

-- --------------------------------------------------------

--
-- Table structure for table `combos`
--

CREATE TABLE `combos` (
  `id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `slug` varchar(200) NOT NULL,
  `image` varchar(500) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `combo_price` decimal(10,2) NOT NULL,
  `deal_ends_at` datetime DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `combo_items`
--

CREATE TABLE `combo_items` (
  `id` int(11) NOT NULL,
  `combo_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `qty` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `discount_type` enum('percent','fixed') NOT NULL DEFAULT 'percent',
  `discount_value` decimal(10,2) NOT NULL,
  `min_order_amount` decimal(10,2) DEFAULT NULL,
  `max_uses` int(11) DEFAULT NULL,
  `used_count` int(11) NOT NULL DEFAULT 0,
  `starts_at` datetime DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `coupons`
--

INSERT INTO `coupons` (`id`, `code`, `description`, `discount_type`, `discount_value`, `min_order_amount`, `max_uses`, `used_count`, `starts_at`, `expires_at`, `is_active`, `created_at`) VALUES
(1, 'AZAADIMUBARAK', '14% Off on orders more than Rs. 1400', 'percent', 14.00, 1400.00, 100, 0, '2026-07-21 15:00:00', '2026-08-14 15:00:00', 1, '2026-07-22 10:01:08');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `order_code` varchar(50) NOT NULL,
  `tracking_code` varchar(100) NOT NULL,
  `customer_name` varchar(150) NOT NULL,
  `customer_email` varchar(150) NOT NULL,
  `customer_phone` varchar(50) NOT NULL,
  `customer_address` text NOT NULL,
  `payment_method` varchar(50) NOT NULL DEFAULT 'COD',
  `coupon_code` varchar(50) DEFAULT NULL,
  `discount_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` enum('Pending','Processing','Shipped','Delivered','Cancelled') NOT NULL DEFAULT 'Pending',
  `carrier_name` varchar(100) DEFAULT NULL,
  `status_notes` text DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `items_json` longtext NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_code`, `tracking_code`, `customer_name`, `customer_email`, `customer_phone`, `customer_address`, `payment_method`, `coupon_code`, `discount_amount`, `status`, `carrier_name`, `status_notes`, `total_amount`, `items_json`, `created_at`, `updated_at`) VALUES
(1, 'VC-99659', 'TRK-0488EDC2', 'Rana Umair Nawaz', 'ranaumairnawaz@gmail.com', '03164851631', 'House no 1, Street no 5, Namda road\r\nRachana town, Shahdara', 'COD', NULL, 0.00, 'Shipped', 'Express Logistics', '', 1740.00, '[{\"id\":7,\"name\":\"Test Product\",\"price\":1490,\"image\":\"uploads/img_6a5fd856124c79.81996204.jfif\",\"category\":\"\",\"qty\":1}]', '2026-07-21 21:25:57', '2026-07-21 21:38:43'),
(2, 'VC-94530', 'TRK-2FA3012F', 'Abbas', 'mujtabaabbas78655@gmail.com', '03198826393', 'Imamia colony hani street shahdara', 'COD', NULL, 0.00, 'Processing', 'Express Logistics', 'pljgyyjsjhvgehjds', 1950.00, '[{\"id\":71,\"name\":\"Vibrant Patchwork Tote Bag – Colorful Style for Every Day\",\"price\":1700,\"image\":\"uploads/img_6a7f0c751c23e0.64501236.webp\",\"category\":\"\",\"qty\":1}]', '2026-10-19 13:27:04', '2026-10-19 13:29:25');

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE `pages` (
  `page_key` varchar(50) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` longtext DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `meta_keywords` text DEFAULT NULL,
  `hero_title` varchar(255) DEFAULT NULL,
  `hero_subtitle` text DEFAULT NULL,
  `hero_cta_text` varchar(100) DEFAULT NULL,
  `hero_cta_url` varchar(255) DEFAULT NULL,
  `hero_image` varchar(500) DEFAULT NULL,
  `contact_email` varchar(100) DEFAULT NULL,
  `contact_phone` varchar(100) DEFAULT NULL,
  `contact_address` text DEFAULT NULL,
  `contact_hours` varchar(255) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pages`
--

INSERT INTO `pages` (`page_key`, `title`, `content`, `meta_title`, `meta_description`, `meta_keywords`, `hero_title`, `hero_subtitle`, `hero_cta_text`, `hero_cta_url`, `hero_image`, `contact_email`, `contact_phone`, `contact_address`, `contact_hours`, `updated_at`) VALUES
('checkout', 'Checkout', '', '', '', '', '', '', '', '', '', '', '', '', '', '2026-08-12 15:21:41'),
('contact', 'Contact Us', 'I need more  informationn about it', '', '', '', '', '', '', '', '', 'Viacart2@gmail.com', '+92 332 8011280', 'Shahdra Lahore', 'Mon - Sat: 9:00 AM - 8:00 PM', '2026-08-12 15:21:41'),
('home', 'Home', '', '', '', '', 'Real Leather, Real Craftsmanship — No Middleman.', 'ViaCart brings you genuine leather bags handcrafted by Sialkot\'s master artisans — the same craftsmen who supply premium brands across Europe and the Middle East. No imports, no compromises — just authentic leather, direct from the source.', 'Shop Now', 'https://shopviacart.com/checkout', 'uploads/img_6af46e78372fc0.06479429.png', '', '', '', '', '2026-11-11 13:32:40'),
('privacy', 'Privacy Policy', '<h2>Privacy Policy</h2><p>At ViaCart, we respect your privacy and are committed to protecting your personal data. This privacy notice explains how we collect, use, and process your information when you visit our website or make a purchase.</p><h3>1. Information We Collect</h3><p>We collect customer details including name, email address, phone number, shipping address, and order transaction details to process your purchases safely.</p><h3>2. How We Use Your Information</h3><p>Your data is strictly used for order processing, customer support, shipping tracking updates, and optional promotional announcements if subscribed.</p><h3>3. Data Protection & Security</h3><p>We implement robust physical and electronic security controls to prevent unauthorized access or disclosure of your personal data.</p>', '', '', '', '', '', '', '', '', '', '', '', '', '2026-08-12 15:21:41'),
('shop', 'Shop', '', '', '', '', '', '', '', '', '', '', '', '', '', '2026-08-12 15:21:41');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `category_id` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `old_price` decimal(10,2) DEFAULT NULL,
  `deal_ends_at` datetime DEFAULT NULL,
  `stock` int(11) NOT NULL DEFAULT 10,
  `description` text DEFAULT NULL,
  `colors` text DEFAULT NULL,
  `sizes` text DEFAULT NULL,
  `image` varchar(500) DEFAULT NULL,
  `gallery_images` text DEFAULT NULL,
  `is_featured` tinyint(1) DEFAULT 0,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `category_id`, `price`, `old_price`, `deal_ends_at`, `stock`, `description`, `colors`, `sizes`, `image`, `gallery_images`, `is_featured`, `meta_title`, `meta_description`, `created_at`) VALUES
(7, 'Test Product', 4, 1490.00, 1890.00, NULL, 0, 'Test bag', '', '', 'uploads/img_6a5fd856124c79.81996204.jfif', 'uploads/gimg_6a6a9304850e07.74311613.jfif,uploads/gimg_6a6a9304852e29.63845409.webp,uploads/gimg_6a6a9304854749.96467758.jpg,uploads/gimg_6a6a93048565b6.70975329.avif', 0, '', '', '2026-07-21 20:36:38'),
(8, 'leather hand bag', 4, 1650.00, 2000.00, NULL, 15, 'This elegant brown handbag combines timeless style with everyday practicality. Crafted with a smooth leather-like finish, it features a structured silhouette that maintains its shape while offering ample space for your daily essentials. The rich caramel-brown color pairs effortlessly with both casual and formal outfits.\r\n\r\nDesigned with sturdy dual top handles and a detachable, adjustable shoulder strap, it can be carried by hand or worn comfortably over the shoulder. Decorative V-shaped stitched panels and a polished metallic logo on the front add a sophisticated touch, while the clean stitching enhances its premium appearance.', '', '', 'uploads/img_6a748d86b18ce4.35085980.webp', NULL, 0, '', '', '2026-07-25 14:08:51'),
(9, 'Moon shape hand bag for girls', 4, 1500.00, 1800.00, NULL, 20, 'Add a touch of sophistication to your wardrobe with this elegant blush pink shoulder bag. Designed with a sleek crescent silhouette, this stylish handbag is perfect for everyday wear, casual outings, and special occasions. Its soft, premium leather-look finish is complemented by a polished gold-tone turn-lock closure, giving it a modern yet timeless appeal.\r\n\r\nThe spacious interior provides enough room for your daily essentials, including your phone, wallet, makeup, keys, and other small accessories. The comfortable shoulder strap ensures easy carrying, making it both fashionable and practical.', '', '', 'uploads/img_6a78936f701c75.36737184.jpeg', NULL, 0, '', '', '2026-07-25 14:19:03'),
(10, 'Luxury Quilted Shoulder Tote Bag', 5, 1800.00, 2200.00, NULL, 20, 'Upgrade your everyday style with this elegant forest green quilted tote bag, designed to combine fashion and functionality. Featuring a sophisticated geometric quilted pattern and a rich forest green finish, this tote is perfect for work, shopping, travel, or daily use. The spacious interior easily accommodates your essentials, while the matching zip pouch keeps small items organized and within easy reach.\r\n\r\nCrafted from premium PU leather, this tote offers a durable yet lightweight design for all-day comfort. The sturdy shoulder handles provide a comfortable carry, and the secure zip-top closure helps protect your belongings. Its timeless design pairs effortlessly with both casual and professional outfits, making it a versatile addition to any wardrobe.\r\n\r\nKey Features\r\nPremium PU leather with a soft, smooth finish\r\nElegant geometric quilted design\r\nSpacious main compartment for everyday essentials\r\nMatching zip pouch for added organization\r\nSecure zip-top closure\r\nComfortable shoulder handles\r\nLightweight, durable, and easy to carry\r\nIdeal for work, shopping, travel, college, and daily use\r\nProduct Details\r\nColor: Forest Green\r\nStyle: Tote Bag\r\nMaterial: Premium PU Leather\r\nClosure: Zipper\r\nIncluded: Matching Zip Pouch\r\nOccasion: Office, Casual, Travel, Shopping, Everyday Use\r\n\r\nCarry everything you need in style with this elegant quilted tote bag—a perfect blend of modern design, practicality, and everyday sophistication.', '', '', 'uploads/img_6a748d42411214.77266259.webp', NULL, 0, '', '', '2026-07-25 14:31:23'),
(56, 'Lv Royal check 2piece', 7, 2200.00, 2800.00, NULL, 54, 'Size (Approx):\r\n\r\nHeight: 11 inches\r\n\r\nWidth: 13 inches\r\n\r\nDepth: 5 inches\r\n\r\nHandle Drop: 6 inches\r\n\r\nStrap Length: Adjustable up to 45 inches \r\n\r\n🖤 LV Royal Check Tote 🖤\r\nElegance meets luxury ✨\r\nIconic LV check pattern 💼\r\nSpacious, classy & perfect for every look 👑\r\nCarry your style with confidence 💋', '', '', 'uploads/img_6a789352abe174.48654037.jpeg', NULL, 0, '', '', '2026-07-26 14:39:06'),
(57, '3 piece bag set', 7, 2400.00, 3200.00, NULL, 15, 'Yeh stylish black leather handbag set 3 pieces par مشتمل hai — ek spacious main handbag gold-tone buckle design ke sath, aur ek chhota handy pouch crossbody strap ke sath. Dono bags elegant, durable aur daily use ke liye perfect hain.\r\n\r\nApprox Size (Image ke mutabiq):\r\nMain Handbag:\r\n\r\nHeight: ~30 cm\r\n\r\nWidth: ~26–28 cm\r\n\r\nDepth: ~12 cm\r\n\r\nSmall Pouch:\r\n\r\nHeight: ~14 cm\r\n\r\nWidth: ~18–20 cm\r\n\r\nDepth: ~6 cm', '', '', 'uploads/img_6a789332cf6ed2.83484015.jpeg', NULL, 0, '', '', '2026-07-26 14:46:01'),
(58, '“𝙇𝙪𝙭𝙪𝙧𝙮 𝙇𝙤𝙘𝙠 𝙏𝙤𝙩𝙚 𝙃𝙖𝙣𝙙𝙗𝙖𝙜✨', 5, 2100.00, 3200.00, NULL, 33, 'This elegant Premium Women’s Luxury Tote Handbag Set is designed for everyday style, durability, and convenience. High-quality textured PU leather se bana hua hai jo soft touch ke sath long-lasting bhi hota hai. Golden hardware isko ek classy aur royal look deta hai.\r\n\r\nBag ke front par secure lock pocket hai jo small essentials jaise keys, cards, earphones ya cash rakhne ke liye perfect hai. Saath hi dual vertical zipper pockets diye gaye hain jo design ko more stylish banate hain.\r\n\r\nInside spacious main compartment me aap easily apna mobile, wallet, makeup items, sunglasses, small bottle, diary, charger aur daily essentials carry kar sakti hain.\r\nIske sath matching pouch aur adjustable long crossbody strap bhi milta hai, jise aap hand-carry ya shoulder-crossbody dono style me use kar sakti hain.\r\n\r\nPerfect for:\r\n✔️ Office\r\n✔️ University\r\n✔️ Daily use\r\n✔️ Shopping\r\n✔️ Travel\r\n✔️ Formal & casual outfits\r\n\r\nAvailable Colors: Black, Maroon, Cream, Brown & Red', 'Red,Black,Beige,Navy Blue,Burgundy,Camel', '', 'uploads/img_6a7467974da5b9.02674019.webp', NULL, 0, '', '', '2026-07-26 14:48:22'),
(59, 'ladies chque hand bag', 5, 2200.00, 2800.00, NULL, 62, 'Introducing our Luxury Checkered Tote Bag, designed for women who love style, space, and durability in one perfect bag.\r\nThis elegant tote is crafted from high-quality PU leather with a signature checkered pattern that gives it a classy and premium look. The smooth leather bottom and reinforced shoulder straps add extra strength for everyday use.\r\n\r\nThe bag comes with two comfortable long shoulder handles and an additional adjustable crossbody strap, so you can carry it your way—shoulder, hand, or crossbody.\r\nInside, the bag features a spacious main compartment, secure zip closure, and multiple pockets for your essentials like phone, wallet, cosmetics, keys, notebook, and more.\r\n\r\nPerfect for work, college, travel, shopping, or casual outings—this bag is stylish yet highly functional, making it a must-have for daily use.\r\n\r\n📏 Size Details (Approx.)\r\n\r\nHeight: 28–30 cm\r\n\r\nWidth: 38–40 cm\r\n\r\nDepth: 12–14 cm\r\n\r\nHandle Drop: 24–26 cm (shoulder straps)\r\n\r\nCrossbody Strap: Adjustable (up to 120 cm', 'Black,Brown,Camel', '', 'uploads/img_6a74672375aac9.08382175.webp', NULL, 0, '', '', '2026-07-27 12:38:49'),
(60, '𝘽𝙖𝙢𝙗𝙤𝙤 𝙇𝙪𝙭𝙚 𝙌𝙪𝙞𝙡𝙩𝙚𝙙 𝙏𝙤𝙩𝙚 𝘽𝙖𝙜✨', 4, 2200.00, 3000.00, NULL, 81, 'Long Description:\r\nElegant aur classy design wala Bamboo Luxe Quilted Tote Bag premium textured leather look ke sath available hai. Is ka unique square quilted pattern aur stylish bamboo handles is bag ko luxury touch dete hain. Spacious interior daily essentials, makeup, wallet, mobile aur documents carry karne ke liye perfect hai. Detachable long strap ki wajah se isay handbag aur shoulder bag dono styles mein use kiya ja sakta hai. Office, casual outings, university aur formal events ke liye ideal choice. Multiple trendy colors mein available.\r\n\r\nSize Details:\r\n\r\nWidth: 13 inches\r\n\r\nHeight: 11 inches\r\n\r\nDepth: 5 inches\r\n\r\nHandle Drop: 4 inches\r\n\r\nLong Strap: Adjustable & detachable\r\n\r\n\r\nAvailable Colors:\r\nBlack, Maroon, Coffee Brown, Beige, Emerald Green ✨', 'Black,Beige,Burgundy,Camel', '', 'uploads/img_6a789317b90251.88802933.jpeg', NULL, 0, '', '', '2026-07-27 12:40:47'),
(61, '𝘽𝙚𝙡𝙡𝙖 𝙘𝙝𝙚𝙘𝙠 𝙩𝙤𝙩𝙚 𝙗𝙖𝙜✨', 5, 2200.00, 3220.00, NULL, 84, 'A stylish and spacious checkered tote bag designed for everyday elegance. Featuring premium leather-look handles, a secure front lock detail, and a large interior, it\'s perfect for work, shopping, university, travel, and daily use. Available in multiple trendy colors to match every outfit.\r\n\r\nSize Details:\r\n\r\nWidth: 14 inches\r\n\r\nHeight: 11 inches\r\n\r\nDepth: 5 inches\r\n\r\nHandle Drop: 10 inches\r\n\r\nWeight: Approx. 700–800g\r\n\r\n\r\nFeatures:\r\n\r\nPremium checkered leather-look material\r\n\r\nStrong double shoulder handles\r\n\r\nElegant gold-tone front lock detail\r\n\r\nSpacious main compartment\r\n\r\nFits A4 documents, wallet, mobile, makeup pouch, water bottle, and other daily essentials\r\n\r\nComfortable to carry on the shoulder\r\n\r\nAvailable Colors: White, Navy Blue, Brown, Pink, Red, and Dark Brown.', 'Red,Pink,White,Brown,Navy Blue', '', 'uploads/img_6a7466db72ac22.30254691.webp', NULL, 0, '', '', '2026-07-27 12:51:34'),
(62, '𝘿𝙞𝙤𝙧 𝙄𝙣𝙨𝙥𝙞𝙧𝙚𝙙 𝙀𝙡𝙚𝙜𝙖𝙣𝙩 𝘽𝙖𝙜✨', 4, 2500.00, 3200.00, NULL, 87, 'Dior inspired Elegant Lady Tote ek classy aur sophisticated handbag hai jo modern aur luxury style ko perfectly reflect karta hai. Iska premium croc-texture design aur elegant gold-tone hardware isay bohat stylish banata hai. Structured shape ki wajah se bag apni form maintain karta hai aur daily use ya special occasions dono ke liye perfect choice hai. Iska smooth top handle aur detachable long strap aapko multiple carrying options deta hai — hand carry ya shoulder bag dono tarah use kiya ja sakta hai. Neutral cream color ki wajah se ye bag har outfit ke sath easily match ho jata hai aur aapke look ko instantly premium feel deta hai.\r\n\r\nSize Details:\r\n• Width: 11.5 inches\r\n• Height: 9 inches\r\n• Depth: 4.5 inches\r\n• Handle Drop: 4 inches\r\n• Strap: Adjustable & Detachable Shoulder Strap', 'Black,Brown,Beige,Olive Green', '', 'uploads/img_6a746685bf4ed5.42240957.jpeg', NULL, 0, '', '', '2026-07-27 12:53:36'),
(63, '𝙏𝙬𝙞𝙣 𝙕𝙞𝙥 𝙎𝙖𝙩𝙘𝙝𝙚𝙡✨', 4, 2000.00, 2500.00, NULL, 86, 'A premium structured satchel bag crafted with a luxurious pebbled leather-look finish and elegant gold-tone hardware. Designed with a secure flap lock, dual side zip pockets, top handle, and an adjustable shoulder strap, this bag is perfect for office, university, shopping, travel, and everyday use. Available in multiple sophisticated colors.\r\n\r\nSize Details:\r\n\r\nWidth: 11 inches\r\n\r\nHeight: 8 inches\r\n\r\nDepth: 5 inches\r\n\r\nHandle Drop: 3.5 inches\r\n\r\nShoulder Strap: Adjustable & Detachable (up to 48 inches)\r\n\r\nFeatures:\r\n\r\nPremium pebbled leather-look material\r\n\r\nElegant gold-tone front lock\r\n\r\nTop handle + detachable crossbody strap\r\n\r\nDual side zip pockets for extra storage\r\n\r\nSpacious main compartment\r\n\r\nFits a wallet, mobile phone, makeup pouch, keys, power bank, diary, and other daily essentials\r\n\r\nAvailable Colors: Black, Brown, Beige, Navy Blue, and Maroon.', 'Black,Brown,Beige,Navy Blue,Burgundy', '', 'uploads/img_6a7892f4b2b2f6.31825196.jpeg', NULL, 0, '', '', '2026-07-27 12:55:47'),
(64, '𝙅𝙞𝙢𝙢𝙮 𝙘𝙝𝙤𝙤 𝙏𝙤𝙥 𝙃𝙖𝙣𝙙𝙡𝙚✨', 4, 2100.00, 2800.00, NULL, 69, 'A premium glossy top-handle handbag featuring elegant gold-tone hardware, a secure twist-lock closure, and a detachable shoulder strap. Perfect for parties, office wear, casual outings, and formal occasions. Available in multiple stylish colors.\r\nSize Details:\r\nWidth: 10 inches\r\nHeight: 7.5 inches\r\nDepth: 3.5 inches\r\nHandle Drop: 4 inches\r\nShoulder Strap: Adjustable & Detachable (up to 48 inches)\r\nFeatures:\r\nPremium glossy leather-look finish\r\nGold-tone lock and hardware\r\nTop handle + crossbody strap\r\nSpacious main compartment\r\nMobile phone, wallet, keys, makeup, and other daily essentials fit easily\r\nAvailable Colors: Light Purple, Brown, Mint Green, Black, Red, and White.', 'Red,Black,White,Brown,Olive Green', '', 'uploads/img_6a7892d9215a80.30788127.jpeg', NULL, 0, '', '', '2026-07-27 12:58:55'),
(65, '𝙊𝙛𝙛𝙞𝙘𝙚 𝙥𝙧𝙤 𝙡𝙖𝙥𝙩𝙤𝙥 𝘽𝙖𝙜\'𝙨✨', 6, 2300.00, 3000.00, NULL, 87, 'A sophisticated and spacious tote bag with a premium leather-look finish, elegant front buckle lock, and sturdy double handles. Designed for work, university, business meetings, shopping, and everyday use, it combines style with practicality while offering plenty of space for your daily essentials.\r\n\r\nSize Details:\r\n\r\nWidth: 15 inches\r\n\r\nHeight: 11 inches\r\n\r\nDepth: 5 inches\r\n\r\nHandle Drop: 10 inches\r\n\r\nWeight: Approx. 800–900g\r\n\r\nFeatures:\r\n\r\nPremium textured leather-look material\r\n\r\nElegant front buckle lock design\r\n\r\nStrong double shoulder handles\r\n\r\nSpacious main compartment\r\n\r\nFits A4 documents, laptop/tablet, wallet, mobile phone, diary, makeup pouch, water bottle, and other daily essentials\r\n\r\nComfortable for office, travel, shopping, and everyday use\r\n\r\nAvailable Colors: Cream, Brown, Navy Blue, Black, and Maroon.', 'Black,Brown,Beige,Navy Blue,Burgundy', '', 'uploads/img_6a746403f38290.43435744.webp', NULL, 0, '', '', '2026-07-27 13:01:40'),
(66, 'Checkered Tote Bag 2  piece Set✨', 7, 2300.00, 3000.00, NULL, 97, 'A stylish and premium-quality checkered tote bag with a matching zip pouch. Made from durable PU leather, this spacious handbag is perfect for daily use, office, college, shopping, and travel. Its elegant design, sturdy shoulder straps, and lightweight feel make it both practical and fashionable.\r\n\r\nSize:\r\n\r\nTote Bag: 12 × 10 × 5 Inches\r\n\r\nMatching Pouch: 8 × 5 × 2 Inches\r\n\r\nHandle Drop: Approximately 10 Inches', 'Red,Pink,Black,White,Brown,Camel', '', 'uploads/img_6a7463c9eae888.20054108.webp', NULL, 0, '', '', '2026-07-27 13:04:45'),
(69, 'Elegant Mosaic Print Tote Bag – Style Meets Functionality', 5, 1700.00, 2200.00, NULL, 66, 'Upgrade your everyday style with this Elegant Mosaic Print Tote Bag, designed to combine fashion and practicality. Featuring a stunning blue mosaic-inspired pattern, durable handles, and a matching zip pouch, this tote is perfect for work, shopping, travel, or daily use. Spacious, lightweight, and stylish, it\'s the ideal companion for every occasion.\r\n\r\nKey Features\r\n👜 Spacious interior for all your essentials\r\n🎨 Unique blue mosaic print design\r\n💼 Includes a matching zip pouch\r\n✨ Durable and comfortable shoulder straps\r\n🌟 Lightweight and perfect for everyday use\r\n🎁 A stylish gift for friends and family', 'Navy Blue', 'L', 'uploads/img_6a6b276373a1b1.66116753.png', '', 0, '', '', '2026-07-30 10:28:51'),
(71, 'Vibrant Patchwork Tote Bag – Colorful Style for Every Day', 5, 1700.00, 2200.00, NULL, 15, '', '', 'L', 'uploads/img_6a7f0c751c23e0.64501236.webp', '', 0, '', '', '2026-08-14 12:39:17');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`setting_key`, `setting_value`) VALUES
('admin_email', 'admin@viacart.com'),
('background_color', '#f7f4ef'),
('favicon_url', 'uploads/img_6af46ba93701a4.62956341.jpeg'),
('logo_url', 'uploads/img_6af46bd2a42a15.63217573.jpeg'),
('primary_color', '#8a6a45'),
('secondary_color', '#30251f'),
('site_name', 'ViaCart'),
('tagline', ''),
('typography', 'Playfair Display'),
('whatsapp_api_key', ''),
('whatsapp_api_url', 'http://13.60.229.151:3000/api/messages/send'),
('whatsapp_notifications_enabled', '0'),
('whatsapp_number', '+92 332 8011280');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `combos`
--
ALTER TABLE `combos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `combo_items`
--
ALTER TABLE `combo_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `combo_id` (`combo_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_code` (`order_code`),
  ADD UNIQUE KEY `tracking_code` (`tracking_code`);

--
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`page_key`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`setting_key`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `combos`
--
ALTER TABLE `combos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `combo_items`
--
ALTER TABLE `combo_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `combo_items`
--
ALTER TABLE `combo_items`
  ADD CONSTRAINT `combo_items_ibfk_1` FOREIGN KEY (`combo_id`) REFERENCES `combos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `combo_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
