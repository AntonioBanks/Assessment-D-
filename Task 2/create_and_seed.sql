-- Create database and seed with sample rows (MySQL / MariaDB)

CREATE DATABASE IF NOT EXISTS kc_shop;
USE kc_shop;

-- Customers table
CREATE TABLE IF NOT EXISTS Customers (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  company_name VARCHAR(100) NOT NULL,
  contact_name VARCHAR(100),
  country VARCHAR(100)
) ENGINE=InnoDB;

-- Products table
CREATE TABLE IF NOT EXISTS Products (
  product_id INT AUTO_INCREMENT PRIMARY KEY,
  product_name VARCHAR(150) NOT NULL,
  unit_price DECIMAL(10,2),
  units_in_stock INT
) ENGINE=InnoDB;

-- Orders table
CREATE TABLE IF NOT EXISTS Orders (
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT NOT NULL,
  order_date DATETIME,
  ship_country VARCHAR(100),
  CONSTRAINT fk_orders_customers FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
) ENGINE=InnoDB;

-- OrderDetails (junction table)
CREATE TABLE IF NOT EXISTS OrderDetails (
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  unit_price DECIMAL(10,2) NOT NULL,
  quantity INT NOT NULL,
  discount DECIMAL(4,2) DEFAULT 0,
  PRIMARY KEY (order_id, product_id),
  CONSTRAINT fk_od_orders FOREIGN KEY (order_id) REFERENCES Orders(order_id),
  CONSTRAINT fk_od_products FOREIGN KEY (product_id) REFERENCES Products(product_id)
) ENGINE=InnoDB;

-- Sample data
INSERT INTO Customers (company_name, contact_name, country)
VALUES
  ('Acme Corp', 'Alice Johnson', 'USA'),
  ('Global Traders', 'Raj Patel', 'Canada');

INSERT INTO Products (product_name, unit_price, units_in_stock)
VALUES
  ('Blue Widget', 9.99, 100),
  ('Red Widget', 12.50, 50);

-- One order for Acme Corp (customer_id = 1)
INSERT INTO Orders (customer_id, order_date, ship_country)
VALUES
  (1, NOW(), 'USA');

-- OrderDetails for the order created (order_id will be 1 if DB was empty)
INSERT INTO OrderDetails (order_id, product_id, unit_price, quantity, discount)
VALUES
  (1, 1, 9.99, 3, 0.00),
  (1, 2, 12.50, 1, 0.00);

-- Verify: select statements (optional)
-- SELECT * FROM Customers;
-- SELECT * FROM Products;
-- SELECT * FROM Orders;
-- SELECT * FROM OrderDetails;
