-- Q6. Which customers have never ordered?
SELECT c.customerID, c.companyName, c.city, c.country
FROM customers c
LEFT JOIN orders o ON o.customerID = c.customerID
WHERE o.orderID IS NULL;
