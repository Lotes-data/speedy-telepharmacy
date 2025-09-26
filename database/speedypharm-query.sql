-- 3. REQUIRED QUERIES
-- 3.1 At Least 5 Retrieval (SELECT) Queries

-- Query 1: Show All Customers Sorted by Name
SELECT
  customer_id,
  customer_name,
  minor_ailment,
  has_prescription,
  phone_number
FROM customers
ORDER BY customer_name ASC;

-- Query 2: Join #1 – requests + customers + services
/*
   Show request info:
     - who made the request (customer_name)
     - which service (service_name)
     - total_cost
     - request_date
   Sorted by request_date descending
*/
SELECT
  r.request_id,
  c.customer_name,
  s.service_name,
  r.total_cost,
  r.request_date
FROM requests r
JOIN customers c ON r.customer_id = c.customer_id
JOIN services s ON r.service_id = s.service_id
ORDER BY r.request_date DESC;

-- Query 3: Join #2 – customers + requests, Built-In Function #1 (UPPER)
-- Show customer_name in uppercase, plus request_id & total_cost
SELECT
  r.request_id,
  UPPER(c.customer_name) AS customer_name_upcase,
  r.total_cost
FROM requests r
JOIN customers c ON r.customer_id = c.customer_id
ORDER BY c.customer_name ASC;
-- (Here, UPPER() is MY first built-in function, along with ORDER BY for sorting.)

-- Query 4: Built-In Function #2 (LOWER) – Display Services
-- Show services with lowercased category, sorted by price descending
SELECT
  service_id,
  service_name,
  LOWER(category) AS category_lower,
  price
FROM services
ORDER BY price DESC;
-- (LOWER() is my second built-in function.)

-- Query 5: Filter on Customers Who Have Prescriptions
-- Show only customers who have_prescription = 'Yes', sorted by customer_id ascending
SELECT
  customer_id,
  customer_name,
  minor_ailment,
  has_prescription
FROM customers
WHERE has_prescription = 'Yes'
ORDER BY customer_id ASC;

-- 3.2  Insert Queries (At Least 3)
-- We have 8 inserts each for the three tables (a total of 24 inserts). 

-- 3.3 Delete Query (At Least 1)
-- Suppose we need to remove a mistaken request:
DELETE FROM requests
WHERE request_id = 8;  -- Removing Henry's request

-- 3.4 Aggregate Functions (At Least 2)
-- Aggregate 1: SUM
 -- Total revenue (sum of total_cost in requests)
SELECT
  SUM(total_cost) AS total_revenue
FROM requests;
-- Aggregate 2: COUNT
-- Count how many customers have minor ailments recorded
SELECT
  COUNT(*) AS total_customers_with_ailments
FROM customers
WHERE minor_ailment <> 'N/A';

-- 4. STORED PROCEDURE OR FUNCION
-- Below is a stored procedure for checking which services are above a certain price threshold. 
-- It’s useful if we want to see “premium” or more expensive telepharmacy services that might need extra approval, for instance.
DELIMITER $$
CREATE PROCEDURE check_expensive_services(IN min_price DECIMAL(5,2))
BEGIN
    SELECT
      service_id,
      service_name,
      category,
      price
    FROM services
    WHERE price >= min_price
    ORDER BY price DESC;
END $$
DELIMITER ;

-- Usage
CALL check_expensive_services(10.00);
-- This will return any service costing $10 or more, sorted by descending price.

-- 5. Normalisation
-- 1. customers – stores all user info (no duplication in other tables).
-- 2. services – stores all telepharmacy services (no duplication in other tables).
-- 3. requests – a bridging table linking one customer to one service per row. 
-- This avoids repeating or embedding entire service or customer details in multiple places.

-- 6. Tying It to the Speedy Telepharmacy Website (HTML assignment)
-- The front-end (HTML/CSS/JS) collects:
-- Name, Minor Ailment, Prescription Check → goes into customers.
-- A chosen Service from a dropdown → references services.
-- Request is formed, linking customer_id and service_id → an entry in requests.
-- JavaScript then calls an API or server-side code that runs these SQL statements (in a real app, you’d have a backend in Node, Python, etc. to talk to the DB).
-- Hence, the database schema is neatly aligned with the Speedy Telepharmacy web app logic:

-- Customers = the user who fills out the form.
-- Services = what was selected from the dropdown.
-- Requests = the final record of that selection plus date, cost, etc.


-- Assignment Checklist
-- 3 tables: customers, services, requests
-- 20+ rows total: 8 each → 24 rows
-- Primary & foreign keys + extra constraints (CHECK, UNIQUE)
-- 3 data types: VARCHAR, DECIMAL, INT, plus DATETIME
-- Multiple inserts (we have 8 per table)
-- At least 5 SELECT queries
-- 1 DELETE query
-- 2 aggregate functions (SUM, COUNT)
-- 2 joins (orders + customers + services)
-- 2 built-in functions (UPPER, LOWER)
-- ORDER BY usage
-- Stored procedure (check_expensive_services())
-- Normalisation (no duplication across tables)
-- Creative telepharmacy scenario aligned with the Speedy Telepharmacy site
