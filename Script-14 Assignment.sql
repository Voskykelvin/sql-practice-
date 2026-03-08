show search_path;
set search_path to sales_inventory;
show search_path;
select *from sales_inventory.customers c ;
select *from sales_inventory.inventory i ;
select *from sales_inventory.products p ;
select *from sales_inventory.sales s  ;

-- 1. Write a query to select all data from the `Customers` table.

select*from customers c ;

-- 2. Write a query to select the total number of products from the `Products` table.

select distinct p.product_name  
from products p ;
--or 
select count(product_name) as total_products
from products p ;

-- 3. Write a query to select the product name and its price from the `Products` 
--table where the price is greater than 500.

select product_name,price 
from products p 
where price>500;

-- 4. Write a query to find the average price of all products from the `Products` table.
select AVG(price) as average_price
from products p ;

-- 5. Write a query to find the total sales amount from the `Sales` table.
select SUM(total_amount) as total_sales_amt
from sales s ;

-- 6. Write a query to select distinct membership statuses from the `Customers` table.

select *from customers c ;
select distinct membership_status as memebership_groups
from customers c ;

-- 7. Write a query to concatenate first and last names of all customers and show the result as `full_name`.

select concat(first_name, ' ', last_name) as full_name
from customers c ;

-- 8. Write a query to find all products in the `Products` table where the category is 'Electronics'.
select *from products p ;
select product_name,category,price
from products p 
where p.category ='Electronics';


-- 9. Write a query to find the highest price from the `Products` table.

select  MAX(price) as max_price
from products p ;
--product with the highest price 
select product_name,category,price
from products p 
where price= 1500;

-- 10. Write a query to count the number of sales for each product from the `Sales` table.
select *from sales;
select product_name,category,quantity_sold
from products p 
inner join sales s 
on p.product_id = s.product_id;



-- 11. Write a query to find the total quantity sold for each product from the `Sales` table.
select *from sales;
select p.product_name, s.quantity_sold 
from sales s
join products p 
on s.product_id = p.product_id;

-- 12. Write a query to find the lowest price of products in the `Products` table.
select*from products p ;
select MIN(price) as minimum_price
from products p ;
select product_name,category,price
from products p 
where price=25;

-- 13. Write a query to find customers who have purchased products with a price greater than 1000.
select*from customers c ;
select*from products p ;
select*from sales;

select first_name,last_name,phone_number,sale_id,total_amount
from customers c 
inner join sales s 
on c.customer_id = s.customer_id
where s.total_amount >1000;


-- 14. Write a query to join the `Sales` and `Products` tables on product_id,
-- and select the product name and total sales amount.

select  product_name,category,price,quantity_sold,total_amount
from products p 
inner join sales s 
on p.product_id = s.product_id;


-- 15. Write a query to join the `Customers` and `Sales` tables 
--and find the total amount spent by each customer.
select first_name,last_name,email,phone_number,quantity_sold,total_amount
from customers c 
right join sales s 
on c.customer_id = s.customer_id;


-- 16. Write a query to join the `Customers`, `Sales`, and `Products` tables, 
--and show each customer's first and last name, product name, and quantity sold.

select *from customers c ;
select*from products p ;
select *from sales s ;
select *from inventory i ;
select first_name,last_name,product_name,quantity_sold,total_amount
from customers c 
inner join sales s 
on c.customer_id = s.customer_id
inner join products p 
on s.product_id = p.product_id;

-- 17. Write a query to perform a self-join on the `Customers` 
--table and find all pairs of customers who have the same membership status.---not sure about the self join

SELECT 
    c1.customer_id AS customer1_id,
    c1.first_name AS customer1_first_name,
    c1.last_name AS customer1_last_name,
    c2.customer_id AS customer2_id,
    c2.first_name AS customer2_first_name,
    c2.last_name AS customer2_last_name,
    c1.membership_status
FROM customers c1
INNER JOIN customers c2 
ON  c1.membership_status = c2.membership_status
WHERE c1.customer_id < c2.customer_id     
ORDER BY c1.membership_status, c1.first_name, c1.last_name;

-- 18. Write a query to join the `Sales` and `Products` tables, and
-- calculate the total number of sales for each product.
select *from sales s ;
select*from products;
select product_name,category,price,quantity_sold,total_amount
from products p 
join sales s 
on p.product_id = s.product_id;

-- 19. Write a query to find the products in the `Products`
-- table where the stock quantity is less than 10.
select *from products;
select product_name,stock_quantity
from products p 
where p.stock_quantity <10;

-- 20. Write a query to join the `Sales` table and the `Products` table, 
--and find products with sales greater than 5.
select*from sales;
select product_name,category,price,quantity_sold,total_amount
from products p 
join sales s 
on p.product_id = s.product_id
where s.quantity_sold >5;


-- 21. Write a query to select customers who have purchased products
-- that are either in the 'Electronics' or 'Appliances' category.
select*from sales;
select *from products;
select *from customers c ;

select first_name, last_name,product_name,category,quantity_sold
from customers c
join sales
on c.customer_id = sales.customer_id
join products p 
on sales.product_id = p.product_id
where p.category ='Electronics' or p.category ='Appliances'
;


-- 22. Write a query to calculate the total sales amount per product and group the result by product name.
--total sales= sum(price*quantity)
--=sum(total_amount)
select product_name,(price*s.quantity_sold ) as total_sales_amount_pp
from sales s
join products p 
on s.product_id = p.product_id
group by p.product_name, (price*quantity_sold);

-- 23. Write a query to join the `Sales` table with the `Customers` table 
--and select customers who made a purchase in the year 2023.
select first_name,last_name,sale_date
from customers c 
join sales s 
on c.customer_id = s.customer_id
where sale_date <='2023-12-31'
;

-- 24. Write a query to find the customers with the highest total sales in 2023.
select MAX(total_amount) 
from customers c 
join sales s 
on c.customer_id = s.customer_id
where sale_date <='2023-12-31'
;

-- 25. Write a query to join the `Products` and `Sales` tables 
--and select the most expensive product sold.
select p.product_name,p.category ,p.price,s.quantity_sold,s.total_amount
from products p 
inner join sales s 
on p.product_id = s.product_id
group by p.product_name,p.category ,p.price ,s.quantity_sold,s.total_amount  
order by p.price desc
limit 1;


-- 26. Write a query to find the total number of customers who have purchased products worth more than 500.
select* from customers c ;
select* from products p  ;
select*from sales s ;
select count(total_amount) as customers_purchases_over_500
from sales s 
where s.total_amount >= 500;

-- 27. Write a query to join the `Products`, `Sales`, and `Customers` tables and
-- find the total number of sales made by customers who are in the 'Gold' membership tier.
select first_name,last_name,membership_status,product_name,price,quantity_sold,total_amount
from customers c 
inner join sales s 
on c.customer_id = s.customer_id
inner join products p 
on s.product_id = p.product_id
where membership_status='Gold';

select membership_status,product_name,quantity_sold
from customers c 
inner join sales s 
on c.customer_id = s.customer_id
inner join products p 
on s.product_id = p.product_id
where membership_status='Gold';

-- 28. Write a query to join the `Products` and `Inventory` tables and
-- find all products that have low stock (less than 10).
select*from products p; 
select*from inventory ;
select product_name,category,i.stock_quantity
from inventory i 
left join products p 
on i.product_id = p.product_id
where i.stock_quantity <10;

-- 29. Write a query to find customers who have purchased more than 5 products and
-- show the total quantity of products they have bought.

SELECT c.customer_id, c.first_name,c.last_name, SUM(s.quantity_sold) AS total_quantity_bought
FROM customers c
INNER JOIN sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id,c.first_name,c.last_name
HAVING  COUNT(DISTINCT s.product_id) > 5
ORDER BY  total_quantity_bought DESC;

-- 30. Write a query to find the average quantity sold per product.
select AVG(quantity_sold) as avg_quantity_sold
from sales s  ;

-- 31. Write a query to find the number of sales made in the month of December 2023.
select *from customers c ;
select*from products ;
select *from sales;
SELECT quantity_sold ,sale_date  
FROM sales
WHERE sale_date >= '2023-12-01'
  AND sale_date < '2024-01-01';


SELECT COUNT(*) AS sales_in_december_2023
FROM sales
WHERE sale_date >= '2023-12-01'
  AND sale_date < '2024-01-01';

-- 32. Write a query to find the total amount spent by each customer in 2023 
--and list the customers in descending order.
select c.first_name,c.last_name,s.total_amount,s.sale_date 
from customers c 
inner join sales s 
on c.customer_id = s.customer_id
where s.sale_date >'2023-01-01'
and s.sale_date <='2023-12-31'
order by s.total_amount desc;


-- 33. Write a query to find all products that have been sold but have less than 5 units left in stock.
select *from inventory i ;

SELECT p.product_id,p.product_name, i.stock_quantity  AS units_left
FROM  products p
JOIN inventory i ON p.product_id = i.product_id
WHERE 
    i.stock_quantity  < 5;
    AND EXISTS (SELECT 1 FROM sales s WHERE s.product_id = p.product_id)
ORDER BY i.stock_quantity  ASC;

-- 34. Write a query to find the total sales 
--for each product and order the result by the highest sales.
select*from sales;
select *from products p ;
select p.product_name,p.category,quantity_sold,total_amount
from products p 
inner join sales s 
on p.product_id = s.product_id
order by s.total_amount desc ;


-- 35. Write a query to find all customers who bought products within 7 days of their registration date.
select concat(first_name,' ',last_name) as full_name,registration_date,sale_date as first_sale_date
from customers c 
inner join sales s 
on c.customer_id = s.customer_id
where sale_date=c.registration_date + 7;

-- 36. Write a query to join the `Sales` table with the `Products` table and filter the results by products priced between 100 and 500.
select *from sales;
select *from products ;
select product_name,price,quantity_sold
from products p 
inner join sales s on p.product_id = s.product_id
where price between 100 and 500
order by price  desc;

-- 37. Write a query to find the most frequent customer who made purchases from the `Sales` table.
WITH purchase_counts AS (
    SELECT 
        s.customer_id,
        c.first_name,
        c.last_name,
        COUNT(*) AS purchase_count,
        RANK() OVER (ORDER BY COUNT(*) DESC) AS rank
    FROM 
        sales s
    INNER JOIN 
        customers c ON s.customer_id = c.customer_id
    GROUP BY 
        s.customer_id, c.first_name, c.last_name
)
SELECT customer_id, first_name, last_name,purchase_count
FROM purchase_counts
WHERE 
    rank = 1
ORDER BY 
    purchase_count DESC;

-- 38. Write a query to find the total quantity of products sold per customer.
select*from products p;
select *from customers c ;
select *from sales s ;

select first_name,last_name,quantity_sold
from customers c 
left join sales s 
on c.customer_id = s.customer_id;

-- 39. Write a query to find the products with the highest stock and lowest stock, 
--and display them together in a single result set.
select *from inventory;
select max(stock_quantity) as Highest_stock,min(stock_quantity) as critical_stock
from products p;

WITH Highest_stock AS (
    SELECT 
        product_id,
        product_name,
        stock_quantity, 
        MAX(stock_quantity) OVER () AS max_stock,
        MIN(stock_quantity) OVER () AS min_stock
    FROM 
        products
)
SELECT 
    'Highest Stock' AS stock_type,
    product_id,
    product_name,
    stock_quantity AS stock_level
from  Highest_stock 
WHERE stock_quantity = max_stock

UNION ALL

SELECT 
    'Lowest Stock' AS stock_type,
    product_id,
    product_name,
    stock_quantity AS stock_level
FROM highest_stock
WHERE stock_quantity = min_stock

ORDER BY stock_type DESC, stock_level DESC;


-- 40. Write a query to find products whose names contain the word 'Phone' and their total sales.
SELECT 
    p.product_id,
    p.product_name,
    SUM(s.total_amount) AS total_sales
FROM 
    products p
INNER JOIN 
    sales s ON p.product_id = s.product_id
WHERE 
    p.product_name LIKE '%Phone%'
GROUP BY 
    p.product_id, p.product_name
ORDER BY 
    total_sales DESC;

-- 41. Write a query to perform an `INNER JOIN` between `Customers` and `Sales`, then display the total sales amount
 --and the product names for customers in the 'Gold' membership status.
select *from customers c ;
select *from sales s ;
select concat(first_name,' ',last_name) as full_name,membership_status,total_amount
from customers c 
Left join sales s on c.customer_id = s.customer_id
where membership_status='Gold';


-- 42. Write a query to find the total sales of products by category.
select *from products p ;
select distinct  p.category,sum(total_amount) as total_sales
from products p 
inner join sales s on p.product_id = s.product_id
group by  p.category
order by total_sales desc; 

SELECT 
    p.category,SUM(s.total_amount) AS total_sales
FROM 
    products p
INNER JOIN 
    sales s ON p.product_id = s.product_id
GROUP BY 
    p.category
ORDER BY 
    total_sales DESC;

-- 43. Write a query to join the `Products` table with the `Sales` table, 
--and calculate the total sales for each product, grouped by month and year.

select product_name,EXTRACT(YEAR FROM s.sale_date) AS year,
    EXTRACT(MONTH FROM s.sale_date) AS month,
    SUM(s.total_amount) AS total_sales
from products p 
inner join sales s on p.product_id = s.product_id
group by p.product_id,p.product_name, year, month
ORDER BY 
    year DESC,
    month DESC,
    total_sales DESC;

-- 44. Write a query to join the `Sales` and `Inventory` tables
-- and find products that have been sold but still have stock remaining.
select*from sales;
SELECT DISTINCT
    i.product_id,i.stock_quantity AS remaining_stock
FROM  inventory i
INNER JOIN  sales s ON i.product_id = s.product_id
WHERE  i.stock_quantity > 0
ORDER BY  i.stock_quantity DESC;
-- 45. Write a query to find the top 5 customers who have made the highest purchases.
select first_name,last_name,total_amount
from customers c 
inner join sales s on c.customer_id =s.customer_id 
order by total_amount desc 
limit 5;


-- 46. Write a query to calculate the total number of unique products sold in 2023.
select *from inventory i ;
SELECT COUNT(DISTINCT product_id) AS unique_products_sold_2023
FROM sales
WHERE EXTRACT(YEAR FROM sale_date) = 2023;

-- 47. Write a query to find the products that have not been sold in the last 6 months.
SELECT p.product_id, p.product_name
FROM products p
LEFT JOIN sales s  ON p.product_id = s.product_id 
 AND s.sale_date >= CURRENT_DATE - INTERVAL '6 months'
WHERE  s.sale_id IS NULL
GROUP BY p.product_id, p.product_name
ORDER BY  p.product_name;


-- 48. Write a query to select the products with a price range between $200 and $800,
-- and find the total quantity sold for each.
select product_name,category,price,quantity_sold
from products p 
inner join sales s on p.product_id = s.product_id
where price between 200 and 800;

-- 49. Write a query to find the customers who spent the most money in the year 2023.
select first_name,last_name,total_amount, sale_date
from customers
inner join sales on customers.customer_id = sales.customer_id
where extract(year from sale_date )=2023
order by total_amount desc;

-- 50. Write a query to select the products that have been sold more than 100 times
-- and have a price greater than 200.
select*from  products;
select*from sales;
select product_name,price,sum(quantity_sold) as total_units_sold
from products p 
left join sales s on p.product_id = s.product_id
where price>200 
group by product_name,price;
having sum(s.quantity_sold )>100;

 