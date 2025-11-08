-- Create database
CREATE DATABASE IF NOT EXISTS user_registration;
USE user_registration;

-- Create countries table
CREATE TABLE IF NOT EXISTS countries (
    country_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    code VARCHAR(3)
);

-- Create provinces table
CREATE TABLE IF NOT EXISTS provinces (
    province_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country_id BIGINT NOT NULL,
    FOREIGN KEY (country_id) REFERENCES countries(country_id) ON DELETE CASCADE
);

-- Create users table
CREATE TABLE IF NOT EXISTS users (
    user_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    gender ENUM('MALE', 'FEMALE', 'OTHER'),
    country_id BIGINT,
    province_id BIGINT,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (country_id) REFERENCES countries(country_id) ON DELETE SET NULL,
    FOREIGN KEY (province_id) REFERENCES provinces(province_id) ON DELETE SET NULL
);

-- Insert sample countries and provinces
INSERT INTO countries (name, code) VALUES 
('Pakistan', 'PAK'),
('India', 'IND'),
('United States', 'USA'),
('United Kingdom', 'GBR'),
('Canada', 'CAN');

-- Insert provinces for Pakistan
INSERT INTO provinces (name, country_id) VALUES 
('Sindh', 1),
('Khyber Pakhtunkhwa (KPK)', 1),
('Punjab', 1),
('Balochistan', 1),
('Gilgit-Baltistan', 1),
('Azad Jammu and Kashmir', 1);

-- Insert provinces for India
INSERT INTO provinces (name, country_id) VALUES 
('Maharashtra', 2),
('Karnataka', 2),
('Tamil Nadu', 2),
('Gujarat', 2),
('Rajasthan', 2),
('Uttar Pradesh', 2);

-- Insert provinces for United States
INSERT INTO provinces (name, country_id) VALUES 
('California', 3),
('Texas', 3),
('Florida', 3),
('New York', 3),
('Illinois', 3),
('Pennsylvania', 3);

-- Insert provinces for United Kingdom
INSERT INTO provinces (name, country_id) VALUES 
('England', 4),
('Scotland', 4),
('Wales', 4),
('Northern Ireland', 4);

-- Insert provinces for Canada
INSERT INTO provinces (name, country_id) VALUES 
('Ontario', 5),
('Quebec', 5),
('British Columbia', 5),
('Alberta', 5),
('Manitoba', 5),
('Saskatchewan', 5);
