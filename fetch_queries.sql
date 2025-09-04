# task 1
SELECT prod.product_id, prod.product_name ,prod.category_id ,prod.supplier_id ,prod.price ,cate.category_name
FROM Products AS prod
JOIN Categories AS cate
ON prod.category_id =cate.category_id;


# task 2
SELECT prod.product_id, prod.product_name ,prod.category_id ,prod.supplier_id ,prod.price ,sup.supplier_name 
FROM Products AS prod
LEFT JOIN Suppliers AS sup
ON prod.supplier_id =sup.supplier_id;

#task 3
SELECT prod.product_id, prod.product_name ,prod.category_id ,prod.supplier_id ,prod.price ,sup.supplier_name 
FROM Products AS prod
RIGHT JOIN Suppliers AS sup
ON prod.supplier_id =sup.supplier_id;

# task 4
SELECT prod.product_id, prod.product_name, prod.category_id, 
       prod.supplier_id, sup.supplier_name
FROM Products AS prod
LEFT JOIN Suppliers AS sup ON prod.supplier_id = sup.supplier_id
UNION
SELECT prod.product_id, prod.product_name, prod.category_id, 
       prod.supplier_id, sup.supplier_name
FROM Products AS prod
RIGHT JOIN Suppliers AS sup ON prod.supplier_id = sup.supplier_id;


# task 5
SELECT prod.product_name , sup.supplier_name ,inv.quantity
FROM Products AS prod
JOIN Suppliers AS sup
ON prod.supplier_id =sup.supplier_id
JOIN Inventory AS inv
ON prod.product_id = inv.product_id;

# task 6
SELECT prod.product_name ,SUM( orders.quantity_ordered) , SUM(orders.total_price)
FROM Products AS prod
JOIN Orders
ON prod.product_id =orders.product_id
GROUP BY  prod.product_id
ORDER BY  SUM(orders.total_price) DESC;

# task 7
SELECT orders.order_id, orders.order_date,
       prod.product_name, cate.category_name, sup.supplier_name,
       orders.quantity_ordered, orders.total_price
FROM Orders
JOIN Products AS prod ON orders.product_id = prod.product_id
LEFT JOIN Categories AS cate ON prod.category_id = cate.category_id
LEFT JOIN Suppliers AS sup ON prod.supplier_id = sup.supplier_id;


# task 8
SELECT inv.inventory_id, prod.product_name, sup.supplier_name ,inv.quantity
FROM Inventory AS inv
JOIN Products AS prod 
ON prod.product_id =inv.product_id
JOIN Suppliers AS sup
ON prod.supplier_id =sup.supplier_id
WHERE quantity<10;

# task 9
SELECT sup.supplier_id, sup.supplier_name , COUNT(DISTINCT(prod.category_id))
FROM Suppliers AS sup
JOIN Products AS prod
GROUP BY sup.supplier_id
HAVING COUNT(DISTINCT(prod.category_id))>1;

SELECT prod.product_id, prod.product_name, prod.category_id, prod.supplier_id
FROM Products AS prod
LEFT JOIN Orders AS o
ON prod.product_id = o.product_id
WHERE o.product_id IS NULL;

SELECT cate.category_id, cate.category_name, SUM(orders.total_price) AS total_sales
FROM Categories cate
JOIN Products prod ON cate.category_id = prod.category_id
JOIN Orders
ON prod.product_id =orders.product_id
GROUP BY prod.category_id
ORDER BY total_sales DESC
LIMIT 1;

