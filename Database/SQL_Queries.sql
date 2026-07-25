-- Books with Authors and Genres

SELECT
b.book_id,
b.title,
a.name Author,
g.name Genre,
b.price
FROM Books b
JOIN Authors a
ON b.author_id=a.author_id
JOIN Genres g
ON b.genre_id=g.genre_id;


-- Top 5 Selling Books

SELECT
b.title,
SUM(od.quantity) Total_Sold
FROM Books b
JOIN Order_Details od
ON b.book_id=od.book_id
GROUP BY b.title
ORDER BY Total_Sold DESC
FETCH FIRST 5 ROWS ONLY;


-- Customer Orders

SELECT
o.order_id,
c.name,
b.title,
od.quantity,
o.order_date,
o.total
FROM Orders o
JOIN Customers c
ON o.customer_id=c.customer_id
JOIN Order_Details od
ON o.order_id=od.order_id
JOIN Books b
ON od.book_id=b.book_id;