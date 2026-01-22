use new_comdb;

select * from customers_orders;
#window function  rabking function
# INTEGER_BANED RANKING
# rank : share rank , handles ties and gaps in ranks
# row_number: unique rank , does not handle ties and no gaps in ranks 
# dense rank :  shared rank , handle  ties and no gaps in ranks 
# ntilE
#PERCENTAGE BASED RANKING
# CUME_DIST 
# PERCENT RANK

# top N analysis 
SELECT 
* FROM (

select 
	ORDER_ID,
    CUSTOMER_NAME,
    AMOUNT,
    CITY,
		ROW_NUMBER() OVER(partition by CITY ORDER  BY AMOUNT DESC ) RNK
FROM CUSTOMERS_ORDERS
) T
 WHERE RNK = 1;
 
 # BOTTOM N ANALYSIS 
 # FIND TH LOWEST 2 CUSTOMER AND THEIR CITY 
 # BASED ON THEIR TOTAL AMOUNT
 
 SELECT * FROM 
 (
 SELECT 
        CUSTOMER_NAME,
        SUM(AMOUNT),
        ROW_NUMBER() OVER(ORDER BY SUM(AMOUNT)) AS RNK
FROM CUSTOMERS_ORDERS
GROUP BY CUSTOMER_NAME 
) AS T 
 WHERE  RNK <= 2;
 use sales_db;
 # ASSIGN UNIQUE  ID TO THE ROWS OF THE TABLE 
 # paginating : it is process of breaking down large data into smaller, more manageable chunks 
 SELECT *,
 row_number() over(order by order_id , sales_date)  as unique_order_id
 FROM sales_summary;
 select * from sales_summary;
 # identify duplicate  rows in the table and return a clean result without any duplicate  
 
 select * ,
 count(rnk) over() as count
 from 
 (
 select 
	* ,
    row_number() over(partition by order_id order by sales_date) as rnk
 from sales_summary
 ) as t 
 where rnk =1;
 SELECT * FROM SALES_SUMMARY;
 # NTILE ()
# DIVIDE THE ROWS  INTO A SPECIFIED NUMBER OF APPROXIMATELY EQUAL GROUPS (BUCKETS)
# SYNTX NTILE(2) OVER(ORDER BY )
# HERE  2 IS N NUMBER OF BUCKETS YOU WANT TO DIVIDE IN 
# BUCKET SIZE = NUMBER OF ROWS / NUMBER OF BUCKETS 
SELECT 
		CUSTOMER_ID,
        PAYMENT_AMOUNT,
        NTILE(1) OVER(ORDER BY PAYMENT_AMOUNT DESC) AS FIRST_BUCKET,
          NTILE(2) OVER(ORDER BY PAYMENT_AMOUNT DESC) AS SECOND_BUCKET,
            NTILE(5) OVER(ORDER BY PAYMENT_AMOUNT DESC) AS FIVE_BUCKET
FROM SALES_SUMMARY;

# DATA SEGMENTATION
# DIVIDE THE DATASET INTO DISTINCT SUBSET BASED ON CERTAIN CRITERIA

SELECT *, 
	CASE WHEN BUCKETS = 1 THEN 'HIGH'
    WHEN BUCKETS = 2 THEN 'MEDIUM'
    WHEN BUCKETS = 3 THEN 'LOW'
    ELSE BUCKETS
    END 

FROM (

SELECT 
		CUSTOMER_ID,
		PAYMENT_AMOUNT,
        NTILE(3) OVER(ORDER BY PAYMENT_AMOUNT DESC) AS BUCKETS
FROM SALES_SUMMARY
) AS T;

# PERCENTAGE- BASED RANKING 
# syntax : cume_dist() over (order by )
# CUME DIST : CUMILATIVE DISTRIBUTION  CALCULATES THE DISTRIBUTION OF DATA POINTS WITHIN A WINDOW 
# CUME_DIST = POSITION NUMBER OF THE VALUE/ NUMBER OF ROWS 
# INCLUSIVE IN NATURE (THE CURRENT ROW IS INCLUDED) 
# TIE RULE : THE POSITION OF THE LAST OCCURANCE OF THE SAME VALUE 

# PERCENT RANK 
# PERCENT RANK: CALCULATES THE RELATIVE POSITION OF EACH ROW 
# SYNTAX PERCENT_RANK () OVER(ORDER BY )
# PERCENT RANK : POSITION NUMBER OF VALUE -1 /NUMBER OF ROWS -1
# TIE RULE : POSITION OF FIRST OCCURANCE OF THE SAME VALUE 
# EXCLUSIVE IN NATURE ( THE CURRENT ROW IS EXCLUDED

# find the products that fall within the highest 40% of the payment amount

SELECT *,
CONCAT(DIST_RNK * 100, '%') AS PERCENTAGE
 FROM 
(
select
		PRODUCT_ID,
        PAYMENT_AMOUNT,
        cume_dist() OVER(ORDER BY PAYMENT_AMOUNT DESC) AS DIST_RNK,
        percent_rank() OVER(ORDER BY PAYMENT_AMOUNT DESC ) 
from sales_summary
) AS T 
WHERE DIST_RNK <= 0.40;



