-- STEP 1: CREATE DATABASE

-- 1.1 Create and use the database
CREATE DATABASE IF NOT EXISTS speedy_telepharmacy_db;
USE speedy_telepharmacy_db;

-- Clean up old versions if re-running
DROP TABLE IF EXISTS requests;
DROP TABLE IF EXISTS services;
DROP TABLE IF EXISTS customers;

-- 1.2 Create the CUSTOMERS table

/*
   Reflecting the speedy Telepharmacy website fields:
     - name (or userName)
     - minor_ailment (like "Cough")
     - has_prescription (boolean: 'Yes' or 'No')
     - phone_number
   I'll also store customer_id as PK, plus a uniqueness on phone or email.
   I enforce a CHECK constraint on has_prescription or loyalty_points if desired.
*/
CREATE TABLE customers (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_name VARCHAR(100) NOT NULL,
  minor_ailment VARCHAR(100),
  has_prescription VARCHAR(3) NOT NULL,  -- 'Yes' or 'No'
  phone_number VARCHAR(20) UNIQUE,       -- We'll enforce uniqueness on phone
  CHECK (has_prescription IN ('Yes','No'))
);

-- 1.3 Create the SERVICES table

/*
   This table stores telepharmacy services:
     - service_name (e.g., "Flu Shot", "Blood Pressure Check")
     - category (e.g., "Medication Delivery", "Consultation", "Vaccination")
     - price (DECIMAL, must be >= 0)
 
*/
CREATE TABLE services (
  service_id INT AUTO_INCREMENT PRIMARY KEY,
  service_name VARCHAR(100) NOT NULL,
  category VARCHAR(50),
  price DECIMAL(5,2) NOT NULL,
  CHECK (price >= 0)
);

-- 1.4 Create the REQUESTS table

/*
   Each request links a customer to one chosen service. 
   To keep it simple: 1 request = 1 service.
   addded a constraint to rename the foreigh key asin in line 69 and 70

   I'll store:
     - request_id: PK
     - customer_id FK -> customers
     - service_id FK -> services
     - request_date: DATETIME
     - total_cost: DECIMAL (quantity * price if relevant)
*/
CREATE TABLE requests (
  request_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT NOT NULL,
  service_id INT NOT NULL,
  request_date DATETIME NOT NULL,
  total_cost DECIMAL(6,2) NOT NULL,
  CONSTRAINT FK_customer_id FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  CONSTRAINT FK_service_id FOREIGN KEY (service_id) REFERENCES services(service_id)
);

-- STEP 2: CREATE MOCK DATA

-- 2.1 Insert into CUSTOMERS (8 Rows)

INSERT INTO customers (customer_name, minor_ailment, has_prescription, phone_number)
VALUES
  ('Alice Johnson',   'Cough',      'Yes', '555-1111'),
  ('Bob Smith',       'Flu',        'No',  '555-2222'),
  ('Carol Lee',       'Headache',   'No',  '555-3333'),
  ('David Park',      'Allergies',  'Yes', '555-4444'),
  ('Emily Stone',     'N/A',        'Yes', '555-5555'),
  ('Frank Woods',     'Fever',      'No',  '555-6666'),
  ('Grace Kim',       'Sore Throat','Yes', '555-7777'),
  ('Henry Tran',      'Migraines',  'No',  '555-8888');

-- 2.2 Insert into SERVICES (8 Rows)

INSERT INTO services (service_name, category, price)
VALUES
  ('Flu Shot',                 'Vaccination',          14.99),
  ('Blood Pressure Check',     'Consultation',          5.00),
  ('Vitamin Consultation',     'Consultation',         10.00),
  ('Allergy Relief Medication','Medication Delivery',   6.50),
  ('Cough Syrup Delivery',     'Medication Delivery',   4.75),
  ('Minor Ailment Check',      'Consultation',         12.50),
  ('Prescription Pickup',      'Medication Delivery',   2.00),
  ('Basic Health Screening',   'Consultation',         15.00);
  
  -- 2.3 Insert into REQUESTS (8 Rows)
/*
   Each row: link a customer_id to a service_id. total_cost = quantity * price 
   but we haven't stored quantity explicitly. We'll just treat the total as the 
   price for 1 instance of the service. Use NOW() for request_date.
*/
INSERT INTO requests (customer_id, service_id, request_date, total_cost)
VALUES
  (1, 1, NOW(), 14.99),   -- Alice requests Flu Shot
  (2, 2, NOW(),  5.00 ),  -- Bob requests Blood Pressure Check
  (3, 4, NOW(),  6.50 ),  -- Carol requests Allergy Relief Medication
  (4, 6, NOW(), 12.50 ),  -- David requests Minor Ailment Check
  (5, 7, NOW(),  2.00 ),  -- Emily requests Prescription Pickup
  (6, 5, NOW(),  4.75 ),  -- Frank requests Cough Syrup Delivery
  (7, 3, NOW(), 10.00 ),  -- Grace requests Vitamin Consultation
  (8, 8, NOW(), 15.00 );  -- Henry requests Basic Health Screening
  