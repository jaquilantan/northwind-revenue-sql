-- Q3. Who are our top 10 customers?
SELECT c.customerID, c.companyName, c.country,
       COUNT(DISTINCT o.orderID) AS orders,
       ROUND(SUM(od.unitPrice * od.quantity
                 * (1 - od.discount)), 2) AS netRevenue
FROM customers c
INNER JOIN orders o ON o.customerID = c.customerID
INNER JOIN order_details od ON od.orderID = o.orderID
GROUP BY c.customerID, c.companyName, c.country
ORDER BY netRevenue DESC
LIMIT 10;
