use northwind; 
-- 1. List the product id, product name, unit price and category name of all products.  Order by category name and within that, by product name. 

select p.ProductID, p.ProductName, p.UnitPrice, c.CategoryName
from products p
join categories c on p.CategoryID = c.CategoryID
order by c.CategoryName, p.ProductName; 

-- 2. List the product id, product name, unit price and supplier name of all products that cost more than $75.  Order by product name. 

select p.ProductID, p.ProductName, p.UnitPrice, s.CompanyName SupplierName
from products p
join suppliers s on p.SupplierID = s.SupplierID
where p.UnitPrice > 75
order by ProductName; 

-- 3. List the product id, product name, unit price, category name, and supplier name of every product.  Order by product name. 

select p.ProductID, p.ProductName, p.UnitPrice, c.CategoryName, s.CompanyName SupplierName
from products p
join categories c on p.CategoryID = c.CategoryID
join suppliers s on p.SupplierID = s.SupplierID
order by ProductName; 

-- 4. What is the product name(s) and categories of the most expensive products?  HINT:  Find the max price in a subquery and then use that in your more complex query that joins products with categories. 

select  p.ProductName, c.CategoryName
from products p 
join categories c on p.CategoryID = c.CategoryID
where p.UnitPrice = (select max(unitprice)
					 from products);

-- 5. List the order id, ship name, ship address, and shipping company name of every order that shipped to Germany. 

select o.OrderID, o.ShipName, o.ShipAddress, s.CompanyName ShippingCompany
from orders o
join shippers s on o.ShipVia = s.ShipperID
where o.ShipCountry = "Germany";

-- 6. List the order id, order date, ship name, ship address of all orders that ordered "Sasquatch Ale"? 

select  o.OrderID `order ID`, o.OrderDate `order date`, o.ShipName `ship name`, o.ShipAddress `ship address`
from orders o
join `order details` od on o.OrderID = od.OrderID
join products p on p.ProductID = od.ProductID
where p.ProductName = "Sasquatch Ale";

