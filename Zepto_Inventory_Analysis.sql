create database zepto_inventory;
use zepto_inventory;
drop table if exists zepto_analysis;


select * from zepto_inventory;

-- data exploration
-- count of rows

select count(*) from zepto_inventory;

--Sample data--

select * from zepto_inventory;

-- checking null values

select * from zepto_inventory
where category is null
or name is null
or mrp is null
or discountpercent is null
or availablequantity is null
or discountedsellingprice is null
or weightingms is null
or outofstock is null
or quantity is null

--different product categories

select distinct category from zepto_inventory
order by category;

__data cleaning

__products with zeo price

select * from zepto_inventory
where mrp = 0 or discountedsellingprice = 0;

delete from zepto_inventory
where mrp = 0;

--converting amounts to rupees from paise 

update zepto_inventory
set mrp = mrp/100.0,
discountedsellingprice = discountedsellingprice/100.0;

select * from zepto_inventory;

--business requirement

--Q1. find out top 10 value product based on the discount percentage.

select  distinct name, mrp, discountpercent from zepto_inventory
order by discountpercent desc
limit 10;

--Q2 what are the products high value but out of stock

select * from zepto_inventory;

select distinct  name, mrp from zepto_inventory
where outofstock = TRUE and mrp > 300
order by mrp desc;

--Q3 calculate estimated revenue for each category

select * from zepto_inventory;

select category,
discountedsellingprice * availableQuantitY as total_revenue
from zepto_inventory
order by total_revenue desc;

--Q4 Find all products where mrp is greater than 500 and discount is less than 10%

select distinct name, mrp, discountpercent
from zepto_inventory
where mrp >500 and discountpercent <10
order by mrp desc, discountpercent desc;

--Q5 identify the top 5 categories offering the highest average discount percent

select category,
avg(discountpercent) as avg_discount
from zepto_inventory
group by category
order by avg_discount desc
limit 5;

--Q6. find the price per groam for the products above 100g and sort by best value

select distinct 
name , 
weightingms, 
discountedsellingprice, 
discountedsellingprice/weightingms as price_per_grams
from zepto_inventory
where weightingms >= 100
order by price_per_grams;

--Q7 group the products into categories like low, medium and bulk

select distinct name,
weightingms,
case when weightingms < 1000 then 'Low'
	when weightingms < 5000 then 'Medium'
    else 'Bulk'
    end as Weight_category
from zepto_inventory;

--Q8 what is the total inventory weight category

select category,
weightingms * availablequantity as total_weight
from zepto_inventory
order by total_weight desc;