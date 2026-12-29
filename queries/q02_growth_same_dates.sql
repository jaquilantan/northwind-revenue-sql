-- Q2. Are we really growing? Same dates in both years, because 1998 stops on May 6.
SELECT YEAR(o.orderDate) AS orderYear,
       COUNT(DISTINCT o.orderID) AS orders,
       ROUND(SUM(od.unitPrice * od.quantity
                 * (1 - od.discount)), 2) AS netRevenue
FROM orders o
INNER JOIN order_details od ON od.orderID = o.orderID
WHERE o.orderDate BETWEEN '1997-01-01' AND '1997-05-06'
   OR o.orderDate BETWEEN '1998-01-01' AND '1998-05-06'
GROUP BY YEAR(o.orderDate)
ORDER BY orderYear;
