-- Q10. Who closed our biggest orders (over $10,000)?
SELECT CONCAT(e.firstname, ' ', e.lastname) AS employee,
       COUNT(*) AS bigOrders
FROM orders o
INNER JOIN employees e ON e.employeeID = o.employeeID
WHERE (SELECT SUM(od.unitPrice * od.quantity
                  * (1 - od.discount))
       FROM order_details od
       WHERE od.orderID = o.orderID) > 10000
GROUP BY CONCAT(e.firstname, ' ', e.lastname)
ORDER BY bigOrders DESC, employee;
