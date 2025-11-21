-- SQL schema for Task 2 (inspired by Northwind)

-- Customers table
CREATE TABLE Customers (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  company_name VARCHAR(100) NOT NULL,
  contact_name VARCHAR(100),
  contact_title VARCHAR(50),
  address VARCHAR(200),
  city VARCHAR(100),
  region VARCHAR(50),
  postal_code VARCHAR(20),
  country VARCHAR(100)
);

-- Products table
CREATE TABLE Products (
  product_id INT AUTO_INCREMENT PRIMARY KEY,
  product_name VARCHAR(150) NOT NULL,
  supplier_id INT,
  category_id INT,
  unit_price DECIMAL(10,2),
  units_in_stock INT
);

-- Orders table
CREATE TABLE Orders (
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT NOT NULL,
  order_date DATETIME,
  required_date DATETIME,
  shipped_date DATETIME,
  ship_country VARCHAR(100),
  CONSTRAINT fk_orders_customers FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- OrderDetails (junction table linking Orders and Products)
CREATE TABLE OrderDetails (
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  unit_price DECIMAL(10,2) NOT NULL,
  quantity INT NOT NULL,
  discount DECIMAL(4,2) DEFAULT 0,
  PRIMARY KEY (order_id, product_id),
  CONSTRAINT fk_od_orders FOREIGN KEY (order_id) REFERENCES Orders(order_id),
  CONSTRAINT fk_od_products FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
