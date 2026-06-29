
-- 1. Find All Products whose Price is greater than 1000 in descending order
-- SELECT  ProductName,  ProductColor, ProductPrice FROM adventureworks_products WHERE productprice >1000  
-- order by ProductPrice DESC

-- 2. show all unique product colors available in the product table
-- SELECT distinct productcolor from adventureworks_products

-- 3. Show the top 10 most expensive product
-- select ProductName , productPrice from adventureworks_products order by ProductPrice desc limit 10 
 
-- 4. Show all product whose price is between 500 and 1000
 -- select productName , productPrice from adventureworks.adventureworks_products where productprice between 500 and 1000;
 
 -- 5. Show all product whose color is red or black 
 -- select productname , productcolor from adventureworks.adventureworks_products where ProductColor in ("red","black")
 
 -- 6. Find the top 5 most expensive black-colored products.
 -- select productname, productcolor, productprice from adventureworks.adventureworks_products
--  where productcolor ="Black" order by productprice desc limit 5;

-- 7. find all product names where the product color is missing.
 -- select productname, productcolor from adventureworks.adventureworks_products where ProductColor IS null;
 
 -- 8. Find all products whose name start with mountain
 -- select productname  from adventureworks.adventureworks_products where productname like "Mountain%"
 
 -- 9. Find the total number of products available in the products table.
-- select count(*) as total_Products from adventureworks_products
 
 -- 10. Find the average product price for each product color.
 -- select avg(productprice) as avg_product_price , ProductColor as ProductColor 
--  from adventureworks.adventureworks_products group by productcolor 

-- 11. Find product colors whose average product price is greater than 1000.
-- select productcolor, avg(productprice) as avg_product_price 
-- from adventureworks.adventureworks_products group by productcolor having avg(ProductPrice)> 1000

-- 12. Find the minimum and maximum product price for each product color.
-- select ProductColor, min(productprice) as min_product_price , max(productprice) as max_product_price from 
-- adventureworks.adventureworks_products group by ProductColor

-- 13. Find all product colors that have more than 20 products.
-- select productcolor, count(*) as More_Than_20_Products from adventureworks.adventureworks_products group by productcolor having count(*) >20 

-- 14. Find the average product price for each product color, but show only those colors whose average price 
-- is greater than 1000. Sort the result from highest average price to lowest.
-- select avg(productprice) as Avg_Price , productcolor from 
-- adventureworks.adventureworks_products  group by ProductColor having avg(productprice) >1000 order by Avg_Price desc;  

-- 15. Find product colors where: the average product price is greater than 1000, and
-- the total number of products is greater than 20. Sort the result by average product price in descending order.
-- select productcolor, avg(productprice) as avg_price, count(ProductName) as Total_Product from
-- adventureworks.adventureworks_products group by productcolor having avg(ProductPrice) >1000 and count(productname) >20
-- order by avg_price desc

-- 16. Display each product along with its subcategory name.
-- select product.productname , sub.subcategoryname from adventureworks_products product inner join 
-- adventureworks_product_subcategories sub on product.ProductSubcategoryKey = sub.productsubcategorykey;

-- 17. Display each product along with its subcategory name and category name.
-- select product.productname , sub.subcategoryname, cat.CategoryName from adventureworks.adventureworks_products product
-- inner join adventureworks.adventureworks_product_subcategories sub on 
-- product.productsubcategorykey = sub.ProductSubcategoryKey
-- inner join adventureworks.adventureworks_product_categories cat on sub.ProductcategoryKey= cat.ProductCategoryKey

-- 18. Display every order along with the customer's first name and last name.
--  select sales.ordernumber, sales.orderdate , sales.OrderQuantity, c.firstname, c.lastname from
--  adventureworks.adventureworks_sales sales
--  inner join adventureworks.adventureworks_customer c on sales.CustomerKey = c.CustomerKey

-- 19. Display every order along with the customer's full name and the product name.
-- select s.ordernumber , c.firstname , c.lastname, p.productname from adventureworks.adventureworks_sales s
-- inner join adventureworks.adventureworks_customer c on s.CustomerKey = c.CustomerKey inner join 
-- adventureworks.adventureworks_products p on s.productkey = p.productkey 

-- 20. The sales manager wants to know which products have been sold and how many units were ordered for each sale.
-- select p.productname, s.ordernumber, s.orderdate , s.orderquantity from adventureworks_sales s inner join
-- adventureworks_products p on p.ProductKey = s.ProductKey

-- 21. Find the products that have never been sold. Display the product name, color, and price.
 -- select p.productname, p.productcolor, p.productprice from adventureworks_products p left join  adventureworks_sales s 
-- on s.ProductKey = p.ProductKey where s.ProductKey is null

-- 22. Find all products whose price is greater than the average price of all products.
-- select productname, productprice from adventureworks_products where ProductPrice> (select avg(ProductPrice) 
-- from adventureworks_products) 

-- 23. Classify products based on their price. when price greater then 1000
-- then show premium, when >500 show else show budget.
-- SELECT ProductName, ProductPrice, CASE
-- when ProductPrice >= 1000 THEN 'Premium'
-- when ProductPrice >= 500 THEN 'Standard'
-- else 'Budget' END AS ProductCategory FROM adventureworks_products;

-- 24. Classify orders based on sales year.Rules: Before 2013 → Old Orders 2013–2015 → Mid Orders After 2015 → Recent Orders
-- SELECT OrderNumber, OrderDate, CASE
-- WHEN YEAR(OrderDate) < 2013 THEN 'Old Orders'
--  WHEN YEAR(OrderDate) BETWEEN 2013 AND 2015 THEN 'Mid Orders'
-- ELSE 'Recent Orders' END AS OrderCategory FROM adventureworks_sales;

-- 25. Find the top 5 customers who purchased the highest total quantity of products.
-- SELECT c.FirstName, c.LastName, SUM(s.OrderQuantity) AS TotalQuantity FROM adventureworks_sales s
-- INNER JOIN adventureworks_customer c ON s.CustomerKey = c.CustomerKey 
-- GROUP BY c.CustomerKey, c.FirstName, c.LastName ORDER BY TotalQuantity DESC LIMIT 5;

-- 26. Display all customers with their first name and last name using a CTE.
-- WITH ProductDetails AS(SELECT ProductKey, ProductName, ProductPrice FROM adventureworks_products)
-- SELECT * FROM ProductDetails;

-- 27. Display the average product price for each product color using CTE.
-- WITH ColorAveragePrice AS(SELECT ProductColor, AVG(ProductPrice) AS AvgPrice FROM 
-- adventureworks_products
-- GROUP BY ProductColor) SELECT * FROM ColorAveragePrice ORDER BY AvgPrice DESC;


-- 28. Find the top 5 customers who placed the highest number of orders using a CTE.
-- WITH CustomerOrders AS(SELECT CustomerKey, COUNT(OrderNumber) AS TotalOrders FROM adventureworks_sales
-- GROUP BY CustomerKey) SELECT c.FirstName, c.LastName, co.TotalOrders FROM CustomerOrders co
-- INNER JOIN adventureworks_customer c ON co.CustomerKey = c.CustomerKey 
-- ORDER BY co.TotalOrders DESC LIMIT 5;

-- 29. Display all products and assign row numbers based on highest price.
-- select productname, productprice , row_number() over(order by productprice) as row_no from adventureworks_products

-- 30. Display products and assign row numbers within each product color based on highest price.
-- select productname, productcolor, productprice , row_number() over(partition by productcolor 
-- order by productprice) as row_no from adventureworks_products

-- 31. Find the highest-priced product from each product color. If two or more products have the same
-- highest price within a color, assign them the same rank and display all of them.
-- select productname, productcolor, productprice , dense_rank() over(partition by ProductColor order by productprice)
-- as  Price_Rank from adventureworks_products 

-- 32. For each customer, show the current order quantity along with the previous order quantity.
-- SELECT CustomerKey, OrderDate, OrderQuantity, LAG(OrderQuantity) OVER 
-- (PARTITION BY CustomerKey
-- ORDER BY OrderDate) AS PreviousOrderQuantity 
-- FROM adventureworks_sales;

-- 33. For each customer, show the current order quantity along with the next order quantity.
-- SELECT CustomerKey, OrderDate, OrderQuantity, LEAD(OrderQuantity) OVER( PARTITION BY CustomerKey
-- ORDER BY OrderDate) AS NextOrderQuantity FROM adventureworks_sales;

-- 34. Display the total quantity purchased by each customer and classify them based on their total purchases.
-- Rules Total Quantity >= 50 → High Buyer Total Quantity >= 20 → Medium Buyer Otherwise → Low Buyer
-- WITH CustomerSales AS(SELECT CustomerKey, SUM(OrderQuantity) AS TotalQuantity
-- FROM adventureworks_sales GROUP BY CustomerKey)
-- SELECT c.FirstName, c.LastName, cs.TotalQuantity, CASE WHEN cs.TotalQuantity >= 50 THEN 'High Buyer'
-- WHEN cs.TotalQuantity >= 20 THEN 'Medium Buyer' ELSE 'Low Buyer' END AS CustomerCategory
-- FROM CustomerSales cs INNER JOIN adventureworks_customer c ON cs.CustomerKey = c.CustomerKey
-- ORDER BY cs.TotalQuantity DESC;

-- 35. Display each customer's total purchased quantity along with their category name. 
-- Classify customers as High Buyer, Medium Buyer, or Low Buyer based on their total purchased quantity.
-- WITH CustomerSales AS( SELECT CustomerKey, ProductKey, SUM(OrderQuantity) AS TotalQuantity
-- FROM adventureworks_sales GROUP BY CustomerKey, ProductKey)
-- SELECT c.FirstName, c.LastName, p.ProductName, cs.TotalQuantity,
-- CASE WHEN cs.TotalQuantity >= 50 THEN 'High Buyer' WHEN cs.TotalQuantity >= 20 THEN 'Medium Buyer'
-- ELSE 'Low Buyer' END AS CustomerCategory
-- FROM CustomerSales cs INNER JOIN adventureworks_customer c ON cs.CustomerKey = c.CustomerKey
-- INNER JOIN adventureworks_products p ON cs.ProductKey = p.ProductKey ORDER BY cs.TotalQuantity DESC;