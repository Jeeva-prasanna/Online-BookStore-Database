CREATE INDEX idx_books_author
ON Books(author_id);

CREATE INDEX idx_books_genre
ON Books(genre_id);

CREATE INDEX idx_orders_customer
ON Orders(customer_id);

CREATE INDEX idx_orderdetails_order
ON Order_Details(order_id);

CREATE INDEX idx_orderdetails_book
ON Order_Details(book_id);