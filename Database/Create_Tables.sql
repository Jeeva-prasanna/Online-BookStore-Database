-- Online Bookstore Database
-- File: 01_Create_Tables.sql

CREATE TABLE Authors (
    author_id NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL,
    bio VARCHAR2(500)
);

CREATE TABLE Genres (
    genre_id NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL
);

CREATE TABLE Books (
    book_id NUMBER PRIMARY KEY,
    title VARCHAR2(200) NOT NULL,
    author_id NUMBER,
    price NUMBER(8,2),
    publication_date DATE,
    genre_id NUMBER,

    CONSTRAINT fk_book_author
        FOREIGN KEY(author_id)
        REFERENCES Authors(author_id),

    CONSTRAINT fk_book_genre
        FOREIGN KEY(genre_id)
        REFERENCES Genres(genre_id)
);

CREATE TABLE Customers (
    customer_id NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL,
    email VARCHAR2(100) UNIQUE,
    phone VARCHAR2(15)
);

CREATE TABLE Orders (
    order_id NUMBER PRIMARY KEY,
    customer_id NUMBER,
    order_date DATE,
    total NUMBER(10,2),

    CONSTRAINT fk_order_customer
        FOREIGN KEY(customer_id)
        REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Details (
    order_id NUMBER,
    book_id NUMBER,
    quantity NUMBER,

    CONSTRAINT pk_orderdetails
        PRIMARY KEY(order_id, book_id),

    CONSTRAINT fk_od_order
        FOREIGN KEY(order_id)
        REFERENCES Orders(order_id),

    CONSTRAINT fk_od_book
        FOREIGN KEY(book_id)
        REFERENCES Books(book_id)
);