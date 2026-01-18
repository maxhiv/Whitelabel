-- White-Label Blog Platform Database Schema
-- All VeriSchema-specific content removed
-- Sample data included for demonstration purposes

SET NAMES utf8;
SET time_zone = '+00:00';
SET foreign_key_checks = 0;
SET sql_mode = 'NO_AUTO_VALUE_ON_ZERO';

SET NAMES utf8mb4;

-- ============================================================================
-- USERS TABLE
-- Stores blog authors
-- ============================================================================
DROP TABLE IF EXISTS `tbl_users`;
CREATE TABLE `tbl_users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `bio` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `avatar_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_email` (`email`),
  KEY `idx_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Sample author (update this with your client's author info)
INSERT INTO `tbl_users` (`user_id`, `first_name`, `last_name`, `email`, `bio`, `avatar_url`, `is_active`) VALUES
(1, 'Admin', 'User', 'admin@example.com', 'Company blog author and content manager.', NULL, 1);


-- ============================================================================
-- ARTICLES TABLE
-- Stores blog posts with metadata and SEO fields
-- ============================================================================
DROP TABLE IF EXISTS `tbl_articles`;
CREATE TABLE `tbl_articles` (
  `article_id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `intro_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `author_id` int NOT NULL,
  `status` enum('Draft','Published') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Draft',
  `meta_description` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_keywords` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`article_id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `idx_slug` (`slug`),
  KEY `idx_status` (`status`),
  KEY `idx_category` (`category`),
  KEY `idx_published` (`published_at`),
  KEY `idx_author` (`author_id`),
  FULLTEXT KEY `idx_search` (`title`,`intro_content`),
  CONSTRAINT `tbl_articles_ibfk_1` FOREIGN KEY (`author_id`) REFERENCES `tbl_users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Sample article (demonstrates the structure)
INSERT INTO `tbl_articles` (`article_id`, `title`, `slug`, `intro_content`, `author_id`, `status`, `meta_description`, `meta_keywords`, `image`, `category`, `published_at`) VALUES
(1, 'Welcome to Our Blog', 'welcome-to-our-blog', 'This is a sample blog post to demonstrate the blog system. Replace this with your actual content.', 1, 'Published', 'Welcome to our company blog - insights, news, and updates.', 'blog, company news, updates', NULL, 'Company News', NOW());


-- ============================================================================
-- ARTICLE SECTIONS TABLE
-- Stores individual sections/blocks within each article
-- Each article can have multiple ordered sections
-- ============================================================================
DROP TABLE IF EXISTS `tbl_article_sections`;
CREATE TABLE `tbl_article_sections` (
  `section_id` int NOT NULL AUTO_INCREMENT,
  `article_id` int NOT NULL,
  `section_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `section_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `section_order` int NOT NULL DEFAULT '1',
  `image_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`section_id`),
  KEY `idx_article` (`article_id`),
  KEY `idx_order` (`section_order`),
  CONSTRAINT `tbl_article_sections_ibfk_1` FOREIGN KEY (`article_id`) REFERENCES `tbl_articles` (`article_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Sample article section
INSERT INTO `tbl_article_sections` (`article_id`, `section_title`, `section_content`, `section_order`) VALUES
(1, 'Getting Started', '<p>This is the first section of the sample article. You can use HTML formatting for rich content including <strong>bold text</strong>, <em>italics</em>, lists, and more.</p><ul><li>Feature one</li><li>Feature two</li><li>Feature three</li></ul>', 1),
(1, 'Next Steps', '<p>This is the second section. Sections are ordered and displayed sequentially on the article page.</p>', 2);


-- ============================================================================
-- MARKETING BLOCKS TABLE
-- Stores reusable marketing content blocks (CTAs, promos, etc.)
-- Can be displayed within or between blog articles
-- ============================================================================
DROP TABLE IF EXISTS `tbl_marketing_blocks`;
CREATE TABLE `tbl_marketing_blocks` (
  `block_id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cta_text` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cta_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`block_id`),
  KEY `idx_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Sample marketing block
INSERT INTO `tbl_marketing_blocks` (`title`, `content`, `cta_text`, `cta_url`, `is_active`) VALUES
('Ready to Get Started?', 'Learn more about our services and how we can help your business grow.', 'Contact Us', '/contact', 1);


-- ============================================================================
-- CONTACT SUBMISSIONS TABLE
-- Stores form submissions from the contact form
-- ============================================================================
DROP TABLE IF EXISTS `contact_submissions`;
CREATE TABLE `contact_submissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `company` varchar(255) NOT NULL,
  `company_size` varchar(50) DEFAULT NULL,
  `industry` varchar(100) DEFAULT NULL,
  `challenges` text NOT NULL,
  `data_systems` text,
  `timeline` varchar(50) DEFAULT NULL,
  `submitted_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_email` (`email`),
  KEY `idx_submitted` (`submitted_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================================
-- OPTIONAL: AUDIT TABLES
-- These tables were in your export but may not be necessary for all clients
-- Uncomment if you need entity resolution audit functionality
-- ============================================================================

/*
DROP TABLE IF EXISTS `audit_attr_candidate`;
CREATE TABLE `audit_attr_candidate` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `entity_id` bigint unsigned NOT NULL,
  `attr_name` varchar(100) NOT NULL,
  `attr_value` text,
  `confidence` decimal(6,4) NOT NULL DEFAULT '0.0000',
  `source_priority` int NOT NULL DEFAULT '0',
  `source_id` bigint unsigned DEFAULT NULL,
  `run_id` bigint unsigned DEFAULT NULL,
  `stg_record_id` bigint unsigned DEFAULT NULL,
  `chosen` tinyint(1) NOT NULL DEFAULT '0',
  `reason` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_entity` (`entity_id`),
  KEY `idx_run` (`run_id`),
  KEY `idx_chosen` (`chosen`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
*/
