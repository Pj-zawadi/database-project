-- Create the database
CREATE DATABASE IF NOT EXISTS travel_booking;
USE travel_booking;

-- Users table (customers)
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- Destinations table
CREATE TABLE destinations (
    destination_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    country VARCHAR(100),
    description TEXT
);

-- Packages table (specials/packages)
CREATE TABLE packages (
    package_id INT AUTO_INCREMENT PRIMARY KEY,
    package_name VARCHAR(100) NOT NULL,
    details TEXT,
    price DECIMAL(10,2) NOT NULL
);

-- Bookings table
CREATE TABLE bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    destination_id INT NOT NULL,
    travel_date DATE NOT NULL,
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (destination_id) REFERENCES destinations(destination_id)
);

-- Many-to-Many: Bookings and Packages
CREATE TABLE booking_packages (
    booking_id INT NOT NULL,
    package_id INT NOT NULL,
    PRIMARY KEY (booking_id, package_id),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (package_id) REFERENCES packages(package_id)
);

-- Example: Insert some destinations
INSERT INTO destinations (name, country, description) VALUES
('Paris', 'France', 'The city of lights and love.'),
('New York', 'USA', 'The city that never sleeps.'),
('Bali', 'Indonesia', 'A tropical paradise.'),
('Egypt', 'Egypt', 'Land of the Pharaohs.'),
('Italy', 'Italy', 'Home of art, culture, and cuisine.'),
('Japan', 'Japan', 'Land of the rising sun.'),
('Greece', 'Greece', 'Birthplace of democracy.');

-- Example: Insert some packages
INSERT INTO packages (package_name, details, price) VALUES
('Romantic Getaway', 'Perfect for couples.', 1200.00),
('Solo Adventure', 'Explore on your own.', 900.00);

-- Example: Insert a user
INSERT INTO users (full_name, email) VALUES
('John Doe', 'john@example.com');

-- Example: Insert a booking
INSERT INTO bookings (user_id, destination_id, travel_date) VALUES
(1, 1, '2025-12-20');

-- Example: Link a package to a booking
INSERT INTO booking_packages (booking_id, package_id) VALUES
(1, 1);