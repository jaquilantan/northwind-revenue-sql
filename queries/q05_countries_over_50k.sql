-- Q5. Which countries bring in over $50,000?
SELECT c.country,
       COUNT(DISTINCT c.customerID) AS customers,
       COUNT(DISTINCT o.orderID) AS orders,
       ROUND(SUM(od.unitPrice * od.quantity
                 * (1 - od.discount)), 2) AS netRevenue
FROM customers c
INNER JOIN orders o ON o.customerID = c.customerID
INNER JOIN order_details od ON od.orderID = o.orderID
GROUP BY c.country
HAVING SUM(od.unitPrice * od.quantity
           * (1 - od.discount)) > 50000
ORDER BY netRevenue DESC;
