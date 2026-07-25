
-- Insert Authors


INSERT INTO Authors VALUES (1,'J.K. Rowling','Author of Harry Potter');
INSERT INTO Authors VALUES (2,'Dan Brown','Thriller novelist');
INSERT INTO Authors VALUES (3,'James Clear','Self-help author');
INSERT INTO Authors VALUES (4,'George Orwell','Classic novelist');
INSERT INTO Authors VALUES (5,'Chetan Bhagat','Indian fiction author');


-- Insert Genres


INSERT INTO Genres VALUES (1,'Fantasy');
INSERT INTO Genres VALUES (2,'Thriller');
INSERT INTO Genres VALUES (3,'Self Help');
INSERT INTO Genres VALUES (4,'Classic');
INSERT INTO Genres VALUES (5,'Fiction');

-- Insert Books

INSERT INTO Books VALUES
(101,'Harry Potter and the Sorcerer''s Stone',1,499.99,TO_DATE('1997-06-26','YYYY-MM-DD'),1);

INSERT INTO Books VALUES
(102,'The Da Vinci Code',2,399.99,TO_DATE('2003-03-18','YYYY-MM-DD'),2);

INSERT INTO Books VALUES
(103,'Atomic Habits',3,599.99,TO_DATE('2018-10-16','YYYY-MM-DD'),3);

INSERT INTO Books VALUES
(104,'1984',4,299.99,TO_DATE('1949-06-08','YYYY-MM-DD'),4);

INSERT INTO Books VALUES
(105,'2 States',5,350.00,TO_DATE('2009-10-08','YYYY-MM-DD'),5);

-- Customers

INSERT INTO Customers VALUES
(201,'Rahul Sharma','rahul@gmail.com','9876543210');

INSERT INTO Customers VALUES
(202,'Priya Nair','priya@gmail.com','9876543211');

INSERT INTO Customers VALUES
(203,'Arun Kumar','arun@gmail.com','9876543212');

INSERT INTO Customers VALUES
(204,'Sneha Patel','sneha@gmail.com','9876543213');

INSERT INTO Customers VALUES
(205,'Vikram Singh','vikram@gmail.com','9876543214');

-- Orders

INSERT INTO Orders VALUES
(301,201,TO_DATE('2026-07-01','YYYY-MM-DD'),999.98);

INSERT INTO Orders VALUES
(302,202,TO_DATE('2026-07-02','YYYY-MM-DD'),399.99);

INSERT INTO Orders VALUES
(303,203,TO_DATE('2026-07-03','YYYY-MM-DD'),599.99);

INSERT INTO Orders VALUES
(304,204,TO_DATE('2026-07-04','YYYY-MM-DD'),649.99);

INSERT INTO Orders VALUES
(305,205,TO_DATE('2026-07-05','YYYY-MM-DD'),299.99);

-- Order Details

INSERT INTO Order_Details VALUES(301,101,2);
INSERT INTO Order_Details VALUES(302,102,1);
INSERT INTO Order_Details VALUES(303,103,1);
INSERT INTO Order_Details VALUES(304,104,1);
INSERT INTO Order_Details VALUES(304,105,1);
INSERT INTO Order_Details VALUES(305,104,1);

COMMIT;