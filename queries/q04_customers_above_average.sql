-- Q4. How many customers beat the average customer?
SELECT o.customerID,
       ROUND(SUM(od.unitPrice * od.quantity
                 * (1 - od.discount)), 2) AS customerRevenue,
       ROUND(SUM(od.unitPrice * od.quantity
                 * (1 - od.discount)) * 100
             / (SELECT SUM(unitPrice * quantity * (1 - discount))
                FROM order_details), 2) AS sharePct,
       ROUND((SELECT SUM(od2.unitPrice * od2.quantity
                         * (1 - od2.discount))
                     / COUNT(DISTINCT o2.customerID)
              FROM orders o2 INNER JOIN order_details od2
              ON od2.orderID = o2.orderID), 2) AS avgPerCustomer
FROM orders o
INNER JOIN order_details od ON od.orderID = o.orderID
GROUP BY o.customerID
HAVING SUM(od.unitPrice * od.quantity * (1 - od.discount)) >
      (SELECT SUM(od3.unitPrice * od3.quantity * (1 - od3.discount))
              / COUNT(DISTINCT o3.customerID)
       FROM orders o3 INNER JOIN order_details od3
       ON od3.orderID = o3.orderID)
ORDER BY customerRevenue DESC;
