-- Hotel Reservation System
-- Author: Gquson Philiph
-- Description: Complete SQL-only project to manage rooms, customers, bookings, and payments.

-- Create Database
DROP DATABASE IF EXISTS hotel_reservation;
CREATE DATABASE hotel_reservation;
USE hotel_reservation;

-- Create Tables
CREATE TABLE Rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10) UNIQUE NOT NULL,
    room_type ENUM('Single', 'Double', 'Deluxe', 'Suite') NOT NULL,
    price_per_night DECIMAL(10,2) NOT NULL,
    status ENUM('Available', 'Booked') DEFAULT 'Available'
);

CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    address VARCHAR(150)
);

CREATE TABLE Booking (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    room_id INT NOT NULL,
    customer_id INT NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    total_amount DECIMAL(10,2),
    booking_status ENUM('Confirmed', 'Cancelled', 'Completed') DEFAULT 'Confirmed',
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT NOT NULL,
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(10,2),
    payment_method ENUM('Cash', 'Credit Card', 'Debit Card', 'UPI'),
    payment_status ENUM('Paid', 'Pending') DEFAULT 'Paid',
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id)
);

-- Insert Rooms (30)
INSERT INTO Rooms (room_number, room_type, price_per_night, status) VALUES
('101', 'Single', 1200.00, 'Available'),
('102', 'Single', 1200.00, 'Available'),
('103', 'Single', 1200.00, 'Available'),
('104', 'Double', 2000.00, 'Available'),
('105', 'Double', 2000.00, 'Available'),
('106', 'Deluxe', 3000.00, 'Available'),
('107', 'Deluxe', 3000.00, 'Available'),
('108', 'Suite', 4500.00, 'Available'),
('109', 'Suite', 4500.00, 'Available'),
('110', 'Single', 1300.00, 'Available'),
('111', 'Double', 2100.00, 'Available'),
('112', 'Deluxe', 3200.00, 'Available'),
('113', 'Suite', 4600.00, 'Available'),
('114', 'Single', 1250.00, 'Available'),
('115', 'Single', 1250.00, 'Available'),
('116', 'Double', 2050.00, 'Available'),
('117', 'Double', 2050.00, 'Available'),
('118', 'Deluxe', 3100.00, 'Available'),
('119', 'Deluxe', 3100.00, 'Available'),
('120', 'Suite', 4700.00, 'Available'),
('121', 'Suite', 4700.00, 'Available'),
('122', 'Single', 1350.00, 'Available'),
('123', 'Double', 2150.00, 'Available'),
('124', 'Deluxe', 3300.00, 'Available'),
('125', 'Suite', 4800.00, 'Available'),
('126', 'Single', 1400.00, 'Available'),
('127', 'Double', 2200.00, 'Available'),
('128', 'Deluxe', 3400.00, 'Available'),
('129', 'Suite', 4900.00, 'Available'),
('130', 'Deluxe', 3500.00, 'Available');

-- Insert Customers (40)
INSERT INTO Customers (full_name, email, phone, address) VALUES
('Gquson ', 'abc@gmail.com', '9876543210', 'Chennai, India'),
('Venky ', 'def@gmail.com', '9988776655', 'Madurai, India'),
('Ravi Kumar', 'ghi@gmail.com', '9845098450', 'Coimbatore, India'),
('Arjun Mehta', 'jkl@gmail.com', '9898989898', 'Delhi, India'),
('Priya Sharma', 'mno@gmail.com', '9700012345', 'Hyderabad, India'),
('Kiran Reddy', 'pqr@gmail.com', '9811111111', 'Bangalore, India'),
('Anjali Singh', 'stu@gmail.com', '9899999999', 'Mumbai, India'),
('Rahul Das', 'vwx@gmail.com', '9722222222', 'Kolkata, India'),
('Sneha Patel', 'yzz@gmail.com', '9733333333', 'Ahmedabad, India'),
('Vikram Rao', 'qwe@gmail.com', '9744444444', 'Pune, India'),
('Mohan Lal', 'rty@gmail.com', '9755555555', 'Jaipur, India'),
('Deepak Nair', 'uio@gmail.com', '9766666666', 'Trivandrum, India'),
('Pooja Bhat', 'pas@gmail.com', '9777777777', 'Mysore, India'),
('Harish Kumar', 'dfg@gmail.com', '9788888888', 'Chandigarh, India'),
('Suresh Iyer', 'hjk@gmail.com', '9799999999', 'Goa, India'),
('Lakshmi Devi', 'lzx@gmail.com', '9800000000', 'Chennai, India'),
('Manoj Pillai', 'cvb@gmail.com', '9812345678', 'Trichy, India'),
('Ramesh K', 'nmq@gmail.com', '9823456789', 'Madurai, India'),
('Sanjay Kapoor', 'wer@gmail.com', '9834567890', 'Delhi, India'),
('Divya Nair', 'tyu@gmail.com', '9845678901', 'Kerala, India'),
('Naveen Raj', 'iop@gmail.com', '9856789012', 'Coimbatore, India'),
('Ajay Kumar', 'asd@gmail.com', '9867890123', 'Bangalore, India'),
('Kavya Menon', 'fgh@gmail.com', '9878901234', 'Trivandrum, India'),
('Meera R', 'jlk@gmail.com', '9889012345', 'Chennai, India'),
('Ashok K', 'zxc@gmail.com', '9890123456', 'Pune, India'),
('Ritu Verma', 'vbn@gmail.com', '9709876543', 'Lucknow, India'),
('Neha Singh', 'mqw@gmail.com', '9712345678', 'Patna, India'),
('Gautam B', 'ert@gmail.com', '9723456789', 'Gurgaon, India'),
('Shreya D', 'yui@gmail.com', '9734567890', 'Bangalore, India'),
('Rohit S', 'opa@gmail.com', '9745678901', 'Chennai, India'),
('Tarun M', 'sdf@gmail.com', '9756789012', 'Kolkata, India'),
('Veena P', 'ghj@gmail.com', '9767890123', 'Mumbai, India'),
('Jai Prakash', 'klz@gmail.com', '9778901234', 'Hyderabad, India'),
('Sathish N', 'xcv@gmail.com', '9789012345', 'Delhi, India'),
('Riya P', 'bnm@gmail.com', '9790123456', 'Chennai, India'),
('Bhavya R', 'mnb@gmail.com', '9801234567', 'Bangalore, India'),
('Amit G', 'vcx@gmail.com', '9812345670', 'Surat, India'),
('Dev K', 'zlk@gmail.com', '9823456701', 'Pune, India'),
('Karthik S', 'jhg@gmail.com', '9834567012', 'Madurai, India'),
('Sonia P', 'fds@gmail.com', '9845670123', 'Chennai, India');

-- Insert Bookings (30)
INSERT INTO Booking (room_id, customer_id, check_in, check_out, total_amount, booking_status) VALUES
(2, 1, '2025-10-20', '2025-10-23', 3 * 1200, 'Confirmed'),
(4, 2, '2025-10-21', '2025-10-25', 4 * 2000, 'Confirmed'),
(6, 3, '2025-10-18', '2025-10-22', 4 * 3000, 'Completed'),
(8, 4, '2025-10-15', '2025-10-17', 2 * 4500, 'Completed'),
(10, 5, '2025-10-19', '2025-10-22', 3 * 1300, 'Confirmed'),
(12, 6, '2025-10-12', '2025-10-15', 3 * 3200, 'Completed'),
(14, 7, '2025-10-10', '2025-10-13', 3 * 1250, 'Cancelled'),
(16, 8, '2025-10-11', '2025-10-16', 5 * 2050, 'Confirmed'),
(18, 9, '2025-10-22', '2025-10-24', 2 * 3100, 'Confirmed'),
(20, 10, '2025-10-23', '2025-10-25', 2 * 4700, 'Confirmed'),
(22, 11, '2025-10-25', '2025-10-27', 2 * 1350, 'Confirmed'),
(24, 12, '2025-10-26', '2025-10-29', 3 * 3300, 'Confirmed'),
(26, 13, '2025-10-27', '2025-10-30', 3 * 1400, 'Confirmed'),
(28, 14, '2025-10-28', '2025-10-30', 2 * 3400, 'Completed'),
(30, 15, '2025-10-29', '2025-10-31', 2 * 3500, 'Confirmed'),
(5, 16, '2025-10-22', '2025-10-25', 3 * 2000, 'Confirmed'),
(7, 17, '2025-10-25', '2025-10-28', 3 * 3000, 'Confirmed'),
(9, 18, '2025-10-26', '2025-10-29', 3 * 4500, 'Confirmed'),
(11, 19, '2025-10-27', '2025-10-29', 2 * 2100, 'Completed'),
(13, 20, '2025-10-28', '2025-10-31', 3 * 4600, 'Confirmed'),
(15, 21, '2025-10-30', '2025-11-02', 3 * 1250, 'Confirmed'),
(17, 22, '2025-11-01', '2025-11-04', 3 * 2050, 'Confirmed'),
(19, 23, '2025-11-02', '2025-11-04', 2 * 3100, 'Completed'),
(21, 24, '2025-11-03', '2025-11-06', 3 * 4700, 'Confirmed'),
(23, 25, '2025-11-05', '2025-11-08', 3 * 2150, 'Confirmed'),
(25, 26, '2025-11-06', '2025-11-09', 3 * 4800, 'Confirmed'),
(27, 27, '2025-11-08', '2025-11-11', 3 * 2200, 'Confirmed'),
(29, 28, '2025-11-09', '2025-11-12', 3 * 4900, 'Confirmed'),
(1, 29, '2025-11-10', '2025-11-13', 3 * 1200, 'Completed'),
(3, 30, '2025-11-12', '2025-11-15', 3 * 1200, 'Confirmed');

--  Update Room Statuses
UPDATE Rooms r
JOIN Booking b ON r.room_id = b.room_id
SET r.status = 'Booked'
WHERE b.booking_status IN ('Confirmed', 'Completed');

-- Insert Payments
INSERT INTO Payments (booking_id, amount, payment_method, payment_status) 
SELECT booking_id, total_amount, 
CASE 
  WHEN MOD(booking_id,4)=0 THEN 'Credit Card'
  WHEN MOD(booking_id,4)=1 THEN 'UPI'
  WHEN MOD(booking_id,4)=2 THEN 'Cash'
  ELSE 'Debit Card'
END, 
'Paid'
FROM Booking 
WHERE booking_status IN ('Confirmed','Completed');

-- Show All Data and Reports

-- All Rooms
SELECT * FROM Rooms;

-- All Customers
SELECT * FROM Customers;

-- All Bookings
SELECT * FROM Booking;

-- All Payments
SELECT * FROM Payments;

-- Combined Booking Details
SELECT 
    b.booking_id,
    c.full_name AS customer_name,
    r.room_number,
    r.room_type,
    b.check_in,
    b.check_out,
    b.total_amount,
    b.booking_status,
    p.payment_status,
    p.payment_method
FROM Booking b
JOIN Customers c ON b.customer_id = c.customer_id
JOIN Rooms r ON b.room_id = r.room_id
LEFT JOIN Payments p ON b.booking_id = p.booking_id
ORDER BY b.booking_id;

-- Booked Rooms
SELECT room_number, room_type, status FROM Rooms WHERE status='Booked';

-- Available Rooms
SELECT room_number, room_type, status FROM Rooms WHERE status='Available';

-- Total Revenue
SELECT SUM(amount) AS total_revenue FROM Payments WHERE payment_status='Paid';
