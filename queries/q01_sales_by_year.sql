-- Q1. How much did we sell each year?
SELECT YEAR(o.orderDate) AS orderYear,
       MIN(o.orderDate) AS firstOrder,
       MAX(o.orderDate) AS lastOrder,
       COUNT(DISTINCT o.orderID) AS orders,
       ROUND(SUM(od.unitPrice * od.quantity
                 * (1 - od.discount)), 2) AS netRevenue
FROM orders o
INNER JOIN order_details od ON od.orderID = o.orderID
GROUP BY YEAR(o.orderDate)
ORDER BY orderYear;
