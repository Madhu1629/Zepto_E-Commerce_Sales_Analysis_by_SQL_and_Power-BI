use collage;

-- 1.Show all products in the table.
select * from zepto;


-- 2.Show all uniqe category in the table 
select distinct Category from zepto;

-- 3.Show  discountPercent > 10 in the table 
select name , discountPercent from zepto
where discountPercent > 10 ;
 
 -- 4.Show  outOfStock = true in the table 
 select name, outOfStock from zepto where outOfStock = true;
 
 -- 5.Get the total number of products.
 select count(*) as total_products from zepto;
 
 -- 6. List the top 5 costliest products by MRP.
select name , mrp from zepto
order by mrp desc
limit 5;

-- 7.Find products where discount is between 10% and 20%.
select name , discountPercent from zepto 
where discountPercent  between  10 and  20 ;

-- 8.Count products available in each category.
select Category, count(name) as total from zepto
group by Category
order by total desc;

-- 10.Get the average MRP of each category.
select Category , avg(mrp) as avg_mrp from zepto
group by Category
order by avg_mrp  desc;

-- 11.Find products weighing more than 500 grams.
select name ,weightInGms from zepto where weightInGms> 500;

-- 12.Find the total weight of products in each category.
select Category ,sum(weightInGms) as total_weight from zepto 
group by category
order by total_weight desc;

-- 13. average discount of each Category
select Category ,avg(discountPercent) as avg_discount from zepto
group by Category
order by avg_discount desc;

-- 14.Rank products by discounted Selling Price (highest first).
select name ,discountedSellingPrice ,
dense_rank()over(order by discountedSellingPrice  desc) as disc_rank
from zepto;

-- 15.Find the total number of products that have a discount.
select count(*) from zepto
where discountPercent > 0;

-- 16.Find the total number of products that have no discount.
select count(*) from zepto
where discountPercent = 0;

-- 17.List all products sorted alphabetically by name.
select name from zepto 
order by name asc;

-- 18. Show products that are not out of stock.
select name,outOfStock from zepto where outOfStock = false;

-- 19.Get the minimum and maximum MRP for each category.
select Category ,min(mrp) as min_mrp , max(mrp) as max_mrp from zepto
group by Category;

-- 20. Find the top 3 products with the highest selling price after discount.
select name , discountedSellingPrice from zepto 
order by discountedSellingPrice desc
limit 3;

-- 21.Identify categories where more than 20 products exist.
select Category ,count(name) as product from zepto
group by Category 
having product < 100;

-- 22.Total revenue of each category (after discount)
select category , sum(discountedSellingPrice) as Total_revenue from zepto
group by category
order by Total_revenue desc;

-- 23.Selling amount of prodcut by quantity 
select name , discountedSellingPrice , quantity , (discountedSellingPrice * quantity) as product_Total_amount from zepto;

-- 24.Calculate actual discount amount
select name , mrp , discountedSellingPrice , (mrp - discountedSellingPrice) as discount_amount from zepto
order by discount_amount desc;

-- 25.Count in-stock vs out-of-stock
select outOfStock, count(*) as total
from zepto
group by outOfStock;

-- 26.Rank categories by total revenue
select category  , sum(discountedSellingPrice) as Total_revenue , 
dense_rank() over( order by  sum(discountedSellingPrice) desc ) as category_rank from zepto
group by category;

-- 27.Categorize products based on price
select name ,mrp ,
case 
when mrp <5000 then 'Low'
when mrp between 5000 and 1000 then 'Medium'
else 'high' end price_Category from zepto;


