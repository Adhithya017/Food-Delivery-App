-- ==========================================
-- Foodie Application Database Schema
-- Run this script in TiDB Cloud / MySQL
-- ==========================================

CREATE DATABASE IF NOT EXISTS tap_foods;
USE tap_foods;

-- 1. User Table
CREATE TABLE IF NOT EXISTS user (
    userId INT AUTO_INCREMENT PRIMARY KEY,
    userName VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    address TEXT,
    role VARCHAR(50) DEFAULT 'Customer',
    createdDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    lastLoginDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 2. Restaurant Table
CREATE TABLE IF NOT EXISTS restaurant (
    RestaurantID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    CuisineType VARCHAR(255),
    DeliveryTime INT DEFAULT 30,
    Address TEXT,
    Rating DOUBLE DEFAULT 4.0,
    IsActive BOOLEAN DEFAULT TRUE,
    ImagePath VARCHAR(500),
    OwnerUserID INT,
    FOREIGN KEY (OwnerUserID) REFERENCES user(userId) ON DELETE SET NULL
);

-- 3. Menu Table
CREATE TABLE IF NOT EXISTS menu (
    MenuID INT AUTO_INCREMENT PRIMARY KEY,
    RestaurantID INT NOT NULL,
    ItemName VARCHAR(255) NOT NULL,
    Description TEXT,
    Price DOUBLE NOT NULL,
    IsAvailable BOOLEAN DEFAULT TRUE,
    Ratings DOUBLE DEFAULT 4.5,
    ImagePath VARCHAR(500),
    FOREIGN KEY (RestaurantID) REFERENCES restaurant(RestaurantID) ON DELETE CASCADE
);

-- 4. Order Table
CREATE TABLE IF NOT EXISTS ordertable (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL,
    RestaurantID INT NOT NULL,
    OrderDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    TotalAmount DOUBLE NOT NULL,
    Status VARCHAR(50) DEFAULT 'Pending',
    PaymentMethod VARCHAR(50) DEFAULT 'COD',
    FOREIGN KEY (UserID) REFERENCES user(userId) ON DELETE CASCADE,
    FOREIGN KEY (RestaurantID) REFERENCES restaurant(RestaurantID) ON DELETE CASCADE
);

-- 5. Order Item Table
CREATE TABLE IF NOT EXISTS orderitem (
    OrderItemID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT NOT NULL,
    MenuID INT NOT NULL,
    Quantity INT NOT NULL,
    ItemTotal DOUBLE NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES ordertable(OrderID) ON DELETE CASCADE,
    FOREIGN KEY (MenuID) REFERENCES menu(MenuID) ON DELETE CASCADE
);

-- ==========================================
-- Sample Initial Data (Restaurants & Menus)
-- ==========================================

INSERT INTO restaurant (Name, CuisineType, DeliveryTime, Address, Rating, IsActive, ImagePath) VALUES
('Dominos Pizza', 'Italian, Fast Food', 30, 'Koramangala, Bangalore', 4.5, true, 'images/dominos.jpg'),
('Empire Restaurant', 'Biryani, North Indian', 35, 'Indiranagar, Bangalore', 4.2, true, 'images/empire.jpg'),
('Burger King', 'Burgers, Fast Food', 25, 'MG Road, Bangalore', 4.1, true, 'images/burgerking.jpg'),
('KFC', 'Fried Chicken, Fast Food', 25, 'Jayanagar, Bangalore', 4.3, true, 'images/kfc.jpg'),
('Meghana Foods', 'Biryani, Andhra', 40, 'Residency Road, Bangalore', 4.8, true, 'images/meghana.jpg');

INSERT INTO menu (RestaurantID, ItemName, Description, Price, IsAvailable, Ratings, ImagePath) VALUES
(1, 'Margherita Pizza', 'Classic cheese pizza with fresh basil', 249.00, true, 4.6, 'images/margherita.jpg'),
(1, 'Pepperoni Pizza', 'Loaded with pepperoni & mozzarella', 399.00, true, 4.7, 'images/pepperoni.jpg'),
(1, 'Garlic Breadstix', 'Crispy baked breadstix with garlic butter', 129.00, true, 4.4, 'images/garlic_bread.jpg'),
(2, 'Chicken Biryani', 'Authentic Hyderabadi chicken biryani', 299.00, true, 4.8, 'images/chickenbiryani.jpg'),
(2, 'Butter Chicken', 'Rich & creamy gravy with tender chicken', 349.00, true, 4.5, 'images/butter_chicken2.jpg'),
(3, 'Whopper Burger', 'Flame-grilled signature beef/veg burger', 199.00, true, 4.3, 'images/whopper.jpg'),
(3, 'French Fries', 'Crispy golden salted fries', 99.00, true, 4.2, 'images/fries.jpg'),
(4, 'Hot & Spicy Chicken', 'Crispy fried spicy chicken (4 pcs)', 399.00, true, 4.6, 'images/zinger.jpg'),
(5, 'Special Chicken Biryani', 'Signature Andhra style spicy biryani', 320.00, true, 4.9, 'images/chicken_biryani.jpg');
