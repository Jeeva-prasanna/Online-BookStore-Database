# Online Bookstore Database

## Project Overview

The **Online Bookstore Database** project is a relational database system designed to manage information about books, authors, customers, orders, and sales transactions.

The project demonstrates database design concepts including schema creation, primary keys, foreign keys, relationships, data insertion, SQL queries, views, indexing, and query optimization.

## Objectives

- Design a structured database schema for an online bookstore.
- Store and manage book, author, customer, and order information.
- Establish relationships between multiple tables using primary and foreign keys.
- Perform data retrieval using SQL queries.
- Improve query performance using indexes.
- Create views for frequently used reports.

## Database Schema

The database contains the following tables:

### 1. Books Table

Stores details about available books.

| Column | Description |
|--------|-------------|
| book_id | Unique ID of the book (Primary Key) |
| title | Name of the book |
| author_id | Reference to author |
| price | Price of the book |
| publication_date | Date of publication |
| genre_id | Reference to genre |

### 2. Authors Table

Stores information about book authors.

| Column | Description |
|--------|-------------|
| author_id | Unique ID of author (Primary Key) |
| name | Author name |
| bio | Author biography |

### 3. Customers Table

Stores customer information.

| Column | Description |
|--------|-------------|
| customer_id | Unique customer ID (Primary Key) |
| name | Customer name |
| email | Customer email |
| phone | Customer contact number |

### 4. Orders Table

Stores customer order details.

| Column | Description |
|--------|-------------|
| order_id | Unique order ID (Primary Key) |
| customer_id | Reference to customer |
| order_date | Date of order |
| total | Total order amount |

### 5. Order_Details Table

Stores individual book details inside each order.

| Column | Description |
|--------|-------------|
| order_id | Reference to order |
| book_id | Reference to book |
| quantity | Number of books purchased |

### 6. Genres Table

Stores book category information.

| Column | Description |
|--------|-------------|
| genre_id | Unique genre ID (Primary Key) |
| name | Genre name |

---

## Entity Relationship

Relationships created between tables:

- One author can write multiple books.
- One genre can contain multiple books.
- One customer can place multiple orders.
- One order can contain multiple books.
- Books and orders have a many-to-many relationship using Order_Details table.

## Features Implemented

### Database Creation
- Created tables with proper constraints.
- Defined primary keys and foreign keys.
- Maintained data integrity.

### Sample Data
- Inserted sample records into all tables.
- Added minimum 5 records per table for testing.

### Views Created

#### 1. Books by Author
Retrieves all books written by a specific author.

#### 2. Total Sales per Book
Displays the total quantity sold for each book.

#### 3. Customer Order History
Shows customer details along with their order information.

## SQL Queries Implemented

### Retrieve Books with Authors and Genres

Fetches complete book information along with author and genre details.

### Top 5 Best-Selling Books

Identifies the highest-selling books based on order quantity.

### Order Details Report

Displays:
- Customer information
- Order details
- Purchased books
- Quantity and total amount

---

## Indexing and Query Optimization

Indexes are created on frequently searched columns:

- Foreign key columns
- Columns used in JOIN operations
- Columns used in WHERE conditions

Benefits:
- Faster data retrieval
- Improved JOIN performance
- Reduced query execution time

---

## Technologies Used

- Database: Oracle Database
- Language: SQL
- Tool: Oracle SQL Developer

---
## Future Enhancements

- Develop a full-stack web application by integrating the database with a frontend and backend system.

- Create a user-friendly interface where customers can:
  - Browse available books
  - Search books by title, author, and genre
  - View detailed book information
  - Add books to cart
  - Place and track orders

- Implement user authentication and authorization:
  - Customer registration and login
  - Admin login panel
  - Role-based access control

- Build an admin dashboard to:
  - Manage books, authors, genres, and customers
  - Add, update, and delete book records
  - Monitor orders and sales reports

- Integrate online payment gateways for secure transactions.

- Add shopping cart and wishlist functionality.

- Implement book recommendation features using user purchase history and machine learning algorithms.

- Add customer review and rating systems for books.

- Implement real-time order tracking and notifications.

- Create sales analytics dashboards to visualize:
  - Revenue trends
  - Best-selling books
  - Customer purchase behavior

- Optimize database performance using:
  - Advanced indexing
  - Query optimization
  - Database caching

- Deploy the complete application using cloud platforms for scalability and availability.
