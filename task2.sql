SELECT * FROM new_chocolates.shipments;
#Top 5 products by total revenue
select product_id,sum(amount) as total_revenue
from shipments
group by product_id 
order by total_revenue desc
limit 5 ;


#monmth wise revenue 
SELECT 
    DATE_FORMAT(Shipment_date, '%Y-%m') AS month,
    SUM(Amount) AS revenue
FROM shipments
GROUP BY month
ORDER BY month;

#Revenue by region
SELECT * FROM `awesome chocolates`.geo;
SELECT 
    g.Region,
    SUM(s.Amount) AS total_revenue
FROM shipments s
JOIN geo g
    ON s.Geo = g.GeoID
GROUP BY g.Region
ORDER BY total_revenue DESC;
describe products;


#revenue by product names
select p.product,  p.product_id,sum(s.Amount) as total_revenue 
from shipments s join products p on s.product_id = p.product_id
group by p.product_id,p.Product
order by total_revenue desc;


#Average revenue per shipment
SELECT AVG(Amount) AS avg_revenue
FROM shipments;


#Revenue by country
SELECT 
    g.Geo AS Country,
    g.Region,
    SUM(s.Amount) AS revenue
FROM shipments s
JOIN geo g 
    ON s.Geo = g.GeoID
GROUP BY g.Geo, g.Region
ORDER BY revenue DESC limit 5;


#product wise revenue

SELECT 
    s.product_id,
    SUM(s.Amount) AS product_revenue
FROM shipments s
GROUP BY s.product_id
ORDER BY product_revenue DESC;

ALTER TABLE shipments
RENAME COLUMN `ï»¿Sales Person` TO SalesPerson;


#Top Salesperson by Revenue
SELECT * FROM `awesome chocolates`.people;

select * from people;
select * from shipments;

ALTER TABLE people
RENAME COLUMN `Sales Person` TO SalesPerson;
describe people;

ALTER TABLE people
RENAME COLUMN `SP ID` TO SPID;

select p.Salesperson as SalesPerson ,sum(s.amount) as total_revenue
from shipments s join people p on s.SalesPerson = p.SPID
group by SalesPerson 
order by total_revenue ;


