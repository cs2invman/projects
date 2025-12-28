-- Initial MySQL setup for Application

-- Create database if it doesn't exist
CREATE DATABASE IF NOT EXISTS scout CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Use the database
USE scout;

-- Grant privileges to the application user
GRANT ALL PRIVILEGES ON scout.* TO 'scout'@'%';
FLUSH PRIVILEGES;

-- Set timezone to UTC
SET time_zone = '+00:00';
