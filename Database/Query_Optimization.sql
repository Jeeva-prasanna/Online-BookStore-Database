-- Query using indexed column

SELECT *
FROM Books
WHERE author_id=1;

SELECT *
FROM Orders
WHERE customer_id=201;

SELECT *
FROM Order_Details
WHERE order_id=301;

SELECT *
FROM Books
WHERE genre_id=1;