-- Q9. How much does each employee sell, and under which manager?
SELECT CONCAT(e.firstname, ' ', e.lastname) AS employee,
       e.title,
       CONCAT(m.firstname, ' ', m.lastname) AS reportsTo,
       COUNT(DISTINCT o.orderID) AS orders,
       ROUND(SUM(od.unitPrice * od.quantity
                 * (1 - od.discount)), 2) AS netRevenue
FROM employees e
LEFT JOIN employees m ON m.employeeID = e.reportsTo
INNER JOIN orders o ON o.employeeID = e.employeeID
INNER JOIN order_details od ON od.orderID = o.orderID
GROUP BY CONCAT(e.firstname, ' ', e.lastname),
         e.title,
         CONCAT(m.firstname, ' ', m.lastname)
ORDER BY netRevenue DESC;
