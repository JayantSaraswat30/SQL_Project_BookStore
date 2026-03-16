-- 1) Retrieve all books in the "Fiction" genre:
Select * from books where genre = 'Fiction'


-- 2) Find books published after the year 1950:
Select * from books where published_year > 1960

-- 3) List all customers from the Canada:
Select * from customers where country = 'Canada'


-- 4) Show orders placed in November 2023:
Select * from orders where order_date between '2023-11-1' and '2023-11-30'


-- 5) Retrieve the total stock of books available:
Select sum(Stock) as Total_stock from books

-- 6) Find the details of the most expensive book:
Select * from books order by price desc limit 1

-- 7) Show all customers who ordered more than 1 quantity of a book:
Select Distinct c.name 
from customers as c
join orders as o
on c.customer_id = o.customer_id
where o.quantity > 1

-- 8) Retrieve all orders where the total amount exceeds $20:
Select * from orders where total_amount > 20

-- 9) List all genres available in the Books table:
Select Distinct Genre from books

-- 10) Find the book with the lowest stock:
Select * from books order by price limit 1

-- 11) Calculate the total revenue generated from all orders:
Select Sum(total_amount) as total_revenue from orders

-- Advance Questions : 

-- 1) Retrieve the total number of books sold for each genre:
Select sum(o.quantity) as total_number_sold , b.genre
from orders as o
join books as b
on o.Book_id = b.book_id
group by b.genre


-- 2) Find the average price of books in the "Fantasy" genre:
Select avg(price) as Average_price from books where genre = 'Fantasy'


-- 3) List customers who have placed at least 2 orders:
SELECT customer_id, COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) >= 2;

-- 4) Find the most frequently ordered book:
SELECT book_id, SUM(quantity) AS total_orders
FROM orders
GROUP BY book_id
ORDER BY total_orders DESC
LIMIT 1;
-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
Select title, price from books where genre = 'Fantasy' order by price desc limit 3


-- 6) Retrieve the total quantity of books sold by each author:
Select Sum(o.quantity) as total_quantity_sold , b.author 
from orders as o
join books as b
on o.book_id = b.book_id
group by b.author

-- 7) List the cities where customers who spent over $30 are located:
Select Distinct c.city , o.total_amount 
from customers as c
join orders as o
on c.customer_id = o.customer_id
where o.total_amount > 30

-- 8) Find the customer who spent the most on orders:
Select c.customer_id, c.name, Sum(o.total_amount) as total_spent
from customers as c
join orders as o
on c.customer_id = o.customer_id
group by c.customer_id, c.name
order by total_spent desc
limit 1

--9) Calculate the stock remaining after fulfilling all orders:
SELECT SUM(b.stock) - SUM(o.quantity) AS stock_remaining
FROM books b
JOIN orders o
ON b.book_id = o.book_id;
