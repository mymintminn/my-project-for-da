-- QS1 What are the top 5 best-selling albums by total sales?
SELECT 
	alb.Title AS Album_Names, 
  	SUM(inv_i.UnitPrice * inv_i.Quantity) AS Total_Sale
FROM albums AS alb
JOIN tracks AS tra ON alb.AlbumId = tra.AlbumId
JOIN invoice_items AS inv_i ON tra.TrackId = inv_i.TrackId
GROUP BY alb.Title
ORDER BY Total_Sale DESC
LIMIT 5;


-- QS2 Top 10 customers with the highest total spending, excluding customers from the USA, 
-- including their email addresses.
SELECT 
	cus.CustomerId,
	cus.firstname || ' ' || cus.LastName AS customer_name,
  	cus.Country,
  	cus.firstname || '_' || cus.LastName || '@zmail.com' AS email_newsletter,
  	SUM(inv.Total) AS Total_Spending
FROM customers AS cus
JOIN invoices AS inv ON cus.CustomerId = inv.CustomerId
WHERE cus.Country <> 'USA'
GROUP BY cus.customerid
ORDER BY Total_Spending DESC
LIMIT 10;

-- QS3 What are the top 10 cities with the highest total spending in 2013?

SELECT 
	cus.City,
 	--cus.Country,
  	ROUND(SUM(inv.Total),2) AS Total_Spending
FROM customers AS cus
JOIN invoices AS inv ON cus.CustomerId = inv.CustomerId
WHERE inv.InvoiceDate BETWEEN '2013-01-01' AND '2013-12-31'
GROUP BY cus.City
ORDER BY Total_Spending DESC
LIMIT 10;

-- QS4 Categorize customers by total spending into High (≥ $45), Medium ($38–$44.99), and Low (< $38) spending groups.
SELECT
	cus.CustomerId,
 	cus.FirstName || ' ' || cus.LastName AS customer_name,
  	ROUND(sum(inv.Total),2) AS total_spending,
  case 
    when sum(inv.Total) >= 45 THEN 'high_spending'
    WHEN sum(inv.Total) >= 38 THEN 'medium_spending'
    ELSE 'low_spending'
  END AS customer_segment
from customers AS cus
JOIN invoices AS inv ON cus.CustomerId = inv.CustomerId
GROUP BY cus.CustomerId
ORDER BY total_spending DESC;

-- Use SUM(inv.Total) directly in the CASE statement because
-- SQLite does not allow aliases to be referenced within
-- the same SELECT clause.

--QS5 What are the top 10 most popular music genres by total customer spending?

SELECT 
	gen.Name AS music_genres,
  	ROUND(sum(inv_i.UnitPrice*inv_i.Quantity),2) AS total_spending
from genres AS gen
JOIN tracks AS tra ON gen.GenreId = tra.GenreId
JOIN invoice_items AS inv_i ON tra.TrackId = inv_i.TrackId
GROUP BY gen.Name
ORDER BY total_spending DESC
LIMIT 10;
