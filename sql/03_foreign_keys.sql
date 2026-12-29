-- Eight foreign keys. All 8 relationships were checked for orphan rows first (03 fails if any exist).
ALTER TABLE orders
  ADD CONSTRAINT fk_orders_customers FOREIGN KEY (customerID)
      REFERENCES customers (customerID),
  ADD CONSTRAINT fk_orders_employees FOREIGN KEY (employeeID)
      REFERENCES employees (employeeID),
  ADD CONSTRAINT fk_orders_shippers FOREIGN KEY (shipVia)
      REFERENCES shippers (shipperID);
ALTER TABLE order_details
  ADD CONSTRAINT fk_details_orders FOREIGN KEY (orderID)
      REFERENCES orders (orderID),
  ADD CONSTRAINT fk_details_products FOREIGN KEY (productID)
      REFERENCES products (productID);
ALTER TABLE products
  ADD CONSTRAINT fk_products_suppliers FOREIGN KEY (supplierID)
      REFERENCES suppliers (supplierID),
  ADD CONSTRAINT fk_products_categories FOREIGN KEY (categoryID)
      REFERENCES categories (categoryID);
ALTER TABLE employees
  ADD CONSTRAINT fk_employees_manager FOREIGN KEY (reportsTo)
      REFERENCES employees (employeeID);
