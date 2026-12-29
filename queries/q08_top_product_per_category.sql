-- Q8. Which product earns the most in each category?
SELECT cat.categoryName, p.productName,
       ROUND(SUM(od.unitPrice * od.quantity
                 * (1 - od.discount)), 2) AS netRevenue
FROM products p
INNER JOIN categories cat ON cat.categoryID = p.categoryID
INNER JOIN order_details od ON od.productID = p.productID
GROUP BY cat.categoryName, p.productName
HAVING SUM(od.unitPrice * od.quantity * (1 - od.discount))
  >= ALL (SELECT t.productRevenue
          FROM (SELECT cat2.categoryName, p2.productName,
                       SUM(od2.unitPrice * od2.quantity
                         * (1 - od2.discount)) AS productRevenue
                FROM products p2
                INNER JOIN categories cat2
                  ON cat2.categoryID = p2.categoryID
                INNER JOIN order_details od2
                  ON od2.productID = p2.productID
                GROUP BY cat2.categoryName,
                         p2.productName) AS t
          WHERE t.categoryName = cat.categoryName)
ORDER BY netRevenue DESC;
