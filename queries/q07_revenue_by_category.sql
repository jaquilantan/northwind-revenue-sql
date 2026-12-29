-- Q7. How much does each category earn?
SELECT cat.categoryName,
       COUNT(DISTINCT p.productID) AS products,
       SUM(od.quantity) AS unitsSold,
       ROUND(SUM(od.unitPrice * od.quantity
                 * (1 - od.discount)), 2) AS netRevenue
FROM categories cat
INNER JOIN products p ON p.categoryID = cat.categoryID
INNER JOIN order_details od ON od.productID = p.productID
GROUP BY cat.categoryName
ORDER BY netRevenue DESC;
