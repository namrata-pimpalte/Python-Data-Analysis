CREATE DATABASE master
SELECT name
FROM sys.databases;

USE AnalystDB;

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

--Total Orders
SELECT *from Orders
SELECT count(*) as Total_Orders from Orders 

--Total sales
SELECT sum(Net_Amount) as Total_Sales from Orders 

--Top Product
SELECT
Product,sum(net_amount) as sales
from Orders
group by Product
order by sales desc

--check Cancel order
SELECT * from Orders
where Order_Status='Cancelled'