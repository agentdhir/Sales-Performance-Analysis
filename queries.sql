USE sales_project;

LOAD DATA LOCAL INFILE 'C:/Users/HP/Desktop/Superstore.csv'
INTO TABLE superstore
CHARACTER SET latin1
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT * FROM superstore LIMIT 10;
Select Region,
	SUM(SALES) AS total_sales,
	SUM(PROFIT) AS total_profit,
    SUM(PROFIT)/SUM(SALES) AS profit_margin
FROM superstore
GROUP BY Region;

SELECT 
    Region,
    SUM(Sales),
    SUM(Profit)
FROM superstore
GROUP BY Region;

SELECT Category,
	SUM(SALES) AS total_sales,
    SUM(PROFIT) AS total_profit,
    SUM(PROFIT)/SUM(SALES) AS profit_margin
FROM superstore
GROUP BY Category;

SELECT Sub_Category,
	SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM superstore
group by Sub_Category
ORDER BY total_profit ASC;

SELECT
	CASE 
		When Discount < 0.1 Then '0-10%'
		When Discount < 0.2 Then '10-20%'
		When Discount < 0.3 Then '20-30%'
		When Discount < 0.4 Then '30-40%'
        else '40%+'
	END AS discount_range,
    SUM(PROFIT) AS total_profit
FROM superstore
group by discount_range
order by discount_range;


Select
	category,
	case
		when discount < 0.1 then '0-10%'
		when discount < 0.2 then '10-20%'
		when discount < 0.3 then '20-30%'
		when discount < 0.4 then '30-40%'
        else '40%+'
	end as discount_range,
    sum(profit) as total_profit
from superstore
group by category , discount_range
order by category , discount_range;

select
	sub_category,
    discount,
    profit
from superstore
where Sub_Category = 'Tables'
order by Discount desc;

-- =====================================================================
-- Queries behind the "Key Numbers" table in the README
-- (if your date column has a different name than Order_Date, change it)
-- =====================================================================

-- Overall size and margin. Expect 9994 lines, ~2,297,201 sales, ~286,397 profit, 12.5%
SELECT COUNT(*)                                AS order_lines,
       ROUND(SUM(Sales))                       AS total_sales,
       ROUND(SUM(Profit))                      AS total_profit,
       ROUND(100 * SUM(Profit) / SUM(Sales), 1) AS margin_pct
FROM superstore;

-- Profit by year: profit rose every year (49.5K -> 61.6K -> 81.8K -> 93.4K)
SELECT YEAR(STR_TO_DATE(Order_Date, '%m/%d/%Y'))  AS yr,
       ROUND(SUM(Sales))                         AS sales,
       ROUND(SUM(Profit))                        AS profit,
       ROUND(100 * SUM(Profit) / SUM(Sales), 1)   AS margin_pct
FROM superstore
GROUP BY yr
ORDER BY yr;

-- Margin by discount band: turns negative from 30%
SELECT CASE
           WHEN Discount < 0.1 THEN '0-10%'
           WHEN Discount < 0.2 THEN '10-20%'
           WHEN Discount < 0.3 THEN '20-30%'
           WHEN Discount < 0.4 THEN '30-40%'
           ELSE '40%+'
       END                                      AS discount_range,
       COUNT(*)                                 AS order_lines,
       ROUND(SUM(Profit))                       AS profit,
       ROUND(100 * SUM(Profit) / SUM(Sales), 1)  AS margin_pct
FROM superstore
GROUP BY discount_range
ORDER BY discount_range;

-- 30%+ discount lines: share of sales and share of all losses (expect 15.8% and 88.7%)
SELECT CASE WHEN Discount >= 0.3 THEN '30%+' ELSE 'under 30%' END          AS discount_band,
       COUNT(*)                                                             AS order_lines,
       ROUND(100 * SUM(Sales) / (SELECT SUM(Sales) FROM superstore), 1)     AS pct_of_sales,
       ROUND(SUM(Profit))                                                   AS profit,
       ROUND(100 * SUM(CASE WHEN Profit < 0 THEN Profit ELSE 0 END)
                 / (SELECT SUM(Profit) FROM superstore WHERE Profit < 0), 1) AS pct_of_all_losses
FROM superstore
GROUP BY discount_band;

-- Regions: margin and average discount (Central: 7.9% margin, 24.0% discount)
SELECT Region,
       ROUND(SUM(Profit))                       AS profit,
       ROUND(100 * SUM(Profit) / SUM(Sales), 1)  AS margin_pct,
       ROUND(100 * AVG(Discount), 1)             AS avg_discount_pct
FROM superstore
GROUP BY Region
ORDER BY margin_pct;

-- Loss-making sub-categories and their average discount (Tables: -17.7K at 26.1%)
SELECT Sub_Category,
       ROUND(SUM(Profit))            AS profit,
       ROUND(100 * AVG(Discount), 1) AS avg_discount_pct
FROM superstore
GROUP BY Sub_Category
HAVING SUM(Profit) < 0
ORDER BY profit;
