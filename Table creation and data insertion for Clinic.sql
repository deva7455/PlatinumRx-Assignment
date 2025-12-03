
DROP TABLE IF EXISTS expenses;
DROP TABLE IF EXISTS clinic_sales;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS clinics;

CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state VARCHAR(50) NOT NULL,
    country VARCHAR(50) NOT NULL
);


CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    mobile VARCHAR(15)
);


CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10, 2) NOT NULL,
    datetime DATETIME NOT NULL,
    sales_channel VARCHAR(50) NOT NULL,
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);


CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description TEXT,
    amount DECIMAL(10, 2) NOT NULL,
    datetime DATETIME NOT NULL,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);


INSERT INTO clinics (cid, clinic_name, city, state, country) VALUES
('cnc-0100001', 'City Central Clinic', 'lorem', 'ipsum', 'dolor'), 
('cnc-0100002', 'Lakeside Wellness', 'lorem', 'ipsum', 'dolor'), 
('cnc-0100003', 'North Star Health', 'zeta', 'theta', 'dolor'),
('cnc-0100004', 'Riverside Pharmacy', 'zeta', 'theta', 'dolor');


INSERT INTO customer (uid, name, mobile) VALUES
('bk-09f3e-95hj', 'Jon Doe', '9700000000'), 
('cust-201', 'Jane Smith', '9800000001'),
('cust-202', 'Mike Brown', '9900000002');


INSERT INTO clinic_sales (oid, uid, cid, amount, datetime, sales_channel) VALUES

('ord-00100-00100', 'bk-09f3e-95hj', 'cnc-0100001', 24999.00, '2022-09-01 12:00:00', 'Online'),
('ord-00100-00101', 'cust-201', 'cnc-0100001', 5000.00, '2022-09-05 13:00:00', 'Walk-in'),

('ord-00100-00102', 'cust-202', 'cnc-0100002', 1000.00, '2022-09-10 14:00:00', 'Online'),

('ord-00100-00103', 'bk-09f3e-95hj', 'cnc-0100003', 15000.00, '2022-10-15 15:00:00', 'Online'),

('ord-00100-00104', 'cust-201', 'cnc-0100004', 8000.00, '2022-10-20 16:00:00', 'Walk-in');


INSERT INTO expenses (eid, cid, description, amount, datetime) VALUES

('exp-0100-00100', 'cnc-0100001', 'first-aid supplies', 557.00, '2022-09-01 07:36:48'),

('exp-0100-00101', 'cnc-0100002', 'Rent', 8000.00, '2022-09-01 08:00:00'),
('exp-0100-00102', 'cnc-0100002', 'Utilities', 1500.00, '2022-09-15 09:00:00'),

('exp-0100-00103', 'cnc-0100003', 'Marketing', 3000.00, '2022-09-20 10:00:00'),

('exp-0100-00104', 'cnc-0100004', 'Staff Salaries', 4000.00, '2022-10-01 11:00:00');



