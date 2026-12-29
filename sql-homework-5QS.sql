-- QS1 What are the top 5 best-selling albums by total sales?
SELECT 
	alb.Title as Album_Names, 
  	SUM(inv_i.UnitPrice * inv_i.Quantity) as Total_Sale
FROM albums as alb
join tracks as tra on alb.AlbumId = tra.AlbumId
join invoice_items AS inv_i on tra.TrackId = inv_i.TrackId
GROUP by alb.Title
order by 2 desc
LIMIT 5;


-- QS2 Top 10 customers with the highest total spending, excluding customers from the USA, 
-- including their email addresses.
SELECT 
	cus.CustomerId,
	cus.firstname || ' ' || cus.LastName AS customer_name,
  	cus.Country,
  	cus.firstname || '_' || cus.LastName || '@zmail.com' AS email_newsletter,
  	SUM(inv.Total) AS Total_Spending
FROM customers as cus
join invoices as inv on cus.CustomerId = inv.CustomerId
WHERE cus.Country <> 'USA'
group by cus.customerid
order by Total_Spending desc
LIMIT 10;

-- QS3 What are the top 10 cities with the highest total spending in 2013?

SELECT 
	cus.City,
 	--cus.Country,
  	ROUND(SUM(inv.Total),2) AS Total_Spending
FROM customers AS cus
JOIN invoices as inv ON cus.CustomerId = inv.CustomerId
WHERE inv.InvoiceDate BETWEEN '2013-01-01' AND '2013-12-31'
GROUP by cus.City
ORDER by Total_Spending DESC
limit 10;

-- QS4 Categorize customers by total spending into High (≥ $45), Medium ($38–$44.99), and Low (< $38) spending groups.
SELECT
	cus.CustomerId,
 	cus.FirstName || ' ' || cus.LastName as customer_name,
  	ROUND(sum(inv.Total),2) as total_spending,
  case 
    when sum(inv.Total) >= 45 THEN 'high_spending'
    WHEN sum(inv.Total) >= 38 THEN 'medium_spending'
    ELSE 'low_spending'
  END as customer_segment
from customers as cus
JOIN invoices as inv on cus.CustomerId = inv.CustomerId
GROUP by cus.CustomerId
order by total_spending desc;

-- Use SUM(inv.Total) directly in the CASE statement because
-- SQLite does not allow aliases to be referenced within
-- the same SELECT clause.

--QS5 What are the top 10 most popular music genres by total customer spending?

SELECT 
	gen.Name as music_genres,
  	ROUND(sum(inv_i.UnitPrice*inv_i.Quantity),2) as total_spending
from genres as gen
join tracks as tra on gen.GenreId = tra.GenreId
join invoice_items as inv_i on tra.TrackId = inv_i.TrackId
GROUP by gen.Name
order by total_spending DESC
limit 10;
