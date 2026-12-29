-- Northwind in MySQL: 8 tables, primary keys only.
-- Foreign keys come last (03_foreign_keys.sql) so the data can be checked for orphans first.
CREATE TABLE categories (
  categoryID INT NOT NULL PRIMARY KEY,
  categoryName VARCHAR(15) NOT NULL,
  description TEXT
);
CREATE TABLE suppliers (
  supplierID INT NOT NULL PRIMARY KEY,
  companyName VARCHAR(40) NOT NULL,
  contactName VARCHAR(30), contactTitle VARCHAR(30),
  address VARCHAR(60), city VARCHAR(15), region VARCHAR(15),
  postalCode VARCHAR(10), country VARCHAR(15), phone VARCHAR(24), fax VARCHAR(24)
);
CREATE TABLE products (
  productID INT NOT NULL PRIMARY KEY,
  productName VARCHAR(40) NOT NULL,
  supplierID INT, categoryID INT,
  quantityPerUnit VARCHAR(20), unitPrice DECIMAL(19,4),
  unitsInStock SMALLINT, unitsOnOrder SMALLINT, reorderLevel SMALLINT, discontinued TINYINT NOT NULL
);
CREATE TABLE customers (
  customerID CHAR(5) NOT NULL PRIMARY KEY,
  companyName VARCHAR(40) NOT NULL,
  contactName VARCHAR(30), contactTitle VARCHAR(30),
  address VARCHAR(60), city VARCHAR(15), region VARCHAR(15),
  postalCode VARCHAR(10), country VARCHAR(15), phone VARCHAR(24), fax VARCHAR(24)
);
CREATE TABLE employees (
  employeeID INT NOT NULL PRIMARY KEY,
  lastname VARCHAR(20) NOT NULL, firstname VARCHAR(10) NOT NULL,
  title VARCHAR(30), titleOfCourtesy VARCHAR(25), birthDate DATE, hireDate DATE,
  address VARCHAR(60), city VARCHAR(15), region VARCHAR(15), postalCode VARCHAR(10),
  country VARCHAR(15), homePhone VARCHAR(24), extension VARCHAR(4),
  reportsTo INT                       -- the manager, also an employee
);
CREATE TABLE shippers (
  shipperID INT NOT NULL PRIMARY KEY,
  companyName VARCHAR(40) NOT NULL, phone VARCHAR(24)
);
CREATE TABLE orders (
  orderID INT NOT NULL PRIMARY KEY,
  customerID CHAR(5), employeeID INT,
  orderDate DATE, requiredDate DATE, shippedDate DATE,
  shipVia INT, freight DECIMAL(19,4),
  shipName VARCHAR(40), shipAddress VARCHAR(60), shipCity VARCHAR(15),
  shipRegion VARCHAR(15), shipPostalCode VARCHAR(10), shipCountry VARCHAR(15)
);
CREATE TABLE order_details (
  orderID INT NOT NULL,
  productID INT NOT NULL,
  unitPrice DECIMAL(19,4) NOT NULL,   -- price at the time of sale, not today's list price
  quantity SMALLINT NOT NULL,
  discount FLOAT NOT NULL,
  PRIMARY KEY (orderID, productID)
);
