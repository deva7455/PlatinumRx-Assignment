
DROP TABLE IF EXISTS booking_commercials;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS items;
DROP TABLE IF EXISTS users;


CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(15),
    mail_id VARCHAR(100),
    billing_address TEXT
);


CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    item_rate DECIMAL(10, 2) NOT NULL
);


CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date DATETIME NOT NULL,
    room_no VARCHAR(50) NOT NULL,
    user_id VARCHAR(50),
    
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50) NOT NULL,
    bill_date DATETIME NOT NULL,
    item_id VARCHAR(50),
    item_quantity DECIMAL(10, 2) NOT NULL,
    
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);



INSERT INTO users (user_id, name, phone_number, mail_id, billing_address) VALUES
('21wrcxuy-67erfn', 'John Doe', '9700000000', 'john.doe@example.com', 'XX, Street Y, ABC City'),
('user-2022-01', 'Jane Smith', '9800000001', 'jane.smith@example.com', '45 North St, City A'),
('user-2022-02', 'Mike Brown', '9900000002', 'mike.brown@example.com', '101 Pine Ln, City B'),
('user-2022-03', 'Alice Johnson', '9600000003', 'alice.johnson@example.com', '789 Oak Ave, City C'); 


INSERT INTO items (item_id, item_name, item_rate) VALUES
('itm-a9e8-q8fu', 'Tawa Paratha', 18.00),
('itm-a07vh-aer8', 'Mix Veg', 89.00),
('itm-w978-23u4', 'Coffee (Black)', 35.00),
('itm-snack-01', 'Mini Bar Snack', 150.00), 
('itm-laund-01', 'Laundry Service', 50.00);


INSERT INTO bookings (booking_id, booking_date, room_no, user_id) VALUES
('bk-09f3e-95hj', '2021-09-23 07:36:48', 'rm-bhf9-aerjn', '21wrcxuy-67erfn'), 
('bk-q034-q4o', '2021-10-01 10:00:00', 'rm-702-beta', 'user-2022-01'), 
('bk-7e8g-30d4', '2021-11-05 15:30:00', 'rm-201-alpha', 'user-2022-03'), 
('bk-0abc-xyz1', '2021-11-20 11:00:00', 'rm-505-delta', 'user-2022-02'), 
('bk-last-001', '2022-01-01 09:00:00', 'rm-101-gamma', '21wrcxuy-67erfn'); 


INSERT INTO booking_commercials (id, booking_id, bill_id, bill_date, item_id, item_quantity) VALUES

('q34r-3q4o8-q34u', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a9e8-q8fu', 3), 
('q3o4-ahf32-o2u4', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a07vh-aer8', 1), 


('134lr-oyfo8-3qk4', 'bk-q034-q4o', 'bl-34qhd-r7h8', '2021-10-05 12:05:37', 'itm-w978-23u4', 0.5), 
('34qj-k3q4h-q34k', 'bk-q034-q4o', 'bl-34qhd-r7h8', '2021-10-05 12:05:37', 'itm-snack-01', 8), 


('bill-h-1', 'bk-7e8g-30d4', 'bl-h-100', '2021-11-06 14:00:00', 'itm-snack-01', 2), 
('bill-h-2', 'bk-7e8g-30d4', 'bl-h-100', '2021-11-06 14:00:00', 'itm-laund-01', 3), 


('bill-s-1', 'bk-0abc-xyz1', 'bl-s-200', '2021-11-21 16:30:00', 'itm-laund-01', 5),
('bill-s-2', 'bk-0abc-xyz1', 'bl-s-200', '2021-11-21 16:30:00', 'itm-a9e8-q8fu', 1), 

('bill-j-1', 'bk-last-001', 'bl-j-300', '2022-01-02 08:00:00', 'itm-w978-23u4', 2), 

('order-oct-a', 'bk-q034-q4o', 'bl-oct-x', '2021-10-10 10:00:00', 'itm-a07vh-aer8', 10),
('order-oct-b', 'bk-q034-q4o', 'bl-oct-y', '2021-10-11 11:00:00', 'itm-a9e8-q8fu', 2); 