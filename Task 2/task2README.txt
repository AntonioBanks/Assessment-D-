1. Create an Entity-Relationship Diagram (ERD) showing entities, attributes, and relationships.

You may:
Hand-draw the ERD and take a clear photo.
OR use a digital tool (e.g., Figma, Canva, draw.io) and take a screenshot.

2. Save the image and place it in your “Task2” folder.

3. SQL Schema (reference Northwind Database; same database used in Geek Week)

Write CREATE TABLE statements for at least three entities, including:
Primary keys (PK)
Foreign keys (FK)
Appropriate data types and NOT NULL constraints.

Please add your SQL query below AND add an explanation: 

// CREATE TABLE Customers (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  company_name VARCHAR(100) NOT NULL,
  contact_name VARCHAR(100),
  contact_title VARCHAR(50),
  address VARCHAR(200),
  city VARCHAR(100),
  region VARCHAR(50),
  postal_code VARCHAR(20),
  country VARCHAR(100)
); this creates the Customer table structure so that I can start inputting data
 

// CREATE TABLE Products (
  product_id INT AUTO_INCREMENT PRIMARY KEY,
  product_name VARCHAR(100) NOT NULL,
  unit_price DECIMAL(10, 2),
  units_in_stock INT
);

// CREATE TABLE Orders (
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  order_date DATE,
  customer_id INT,
  ship_country VARCHAR(100),

  CONSTRAINT fk_orders_customers
    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);

// CREATE TABLE OrderDetails (
  order_id INT,
  product_id INT,
  quantity INT NOT NULL,

  PRIMARY KEY (order_id, product_id),

  CONSTRAINT fk_orderdetails_orders
    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),

  CONSTRAINT fk_orderdetails_products
    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
); This table forms the junction between the Orders and Details table






