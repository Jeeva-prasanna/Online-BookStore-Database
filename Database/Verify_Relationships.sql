SELECT b.title,
       a.name AS Author
FROM Books b
JOIN Authors a
ON b.author_id=a.author_id;

SELECT b.title,
       g.name AS Genre
FROM Books b
JOIN Genres g
ON b.genre_id=g.genre_id;

SELECT o.order_id,
       c.name,
       o.total
FROM Orders o
JOIN Customers c
ON o.customer_id=c.customer_id;

SELECT od.order_id,
       b.title,
       od.quantity
FROM Order_Details od
JOIN Books b
ON od.book_id=b.book_id;