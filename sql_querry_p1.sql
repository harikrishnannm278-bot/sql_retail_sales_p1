SELECT * FROM sales


 select * from sales
 where sale_time is null

 select * from sales
 where
 transaction_id is null
 or
 sale_date is null
 or
 sale_time is null
 or
 gender is null
 or
 category is null
 or
 quantiy is null
 or
 cogs is null
 or
 total_sale is null

 delete from sales
 where
 transaction_id is null
 or
 sale_date is null
 or
 sale_time is null
 or
 gender is null
 or
 category is null
 or
 quantiy is null
 or
 cogs is null
 or
 total_sale is null

 select count (*)
 from sales

 -- Data Exploration

 -- How many sales we have?
 select count(*) as total_sale from sales

 -- Customers we have
 select * from sales
 
 --How many unique customers we have?
 Select count (distinct customer_id) as total_sale from sales

 select distinct category as total_sale from sales

 --DATA ANALYSIS
 --ANALYSIS AND FINDINGS

--1. QUERRY TO RETRIEVE ALL COLUMNS FOR SALES MADE ON 2022-11-05.

   SELECT * FROM SALES
   WHERE sale_date = '2022-11-05';
   
   
--2. QUERRY TO RETRIEVE ALL TRANSACTIONS WHERE CATEGORY IS 'CLOTHING' AND THE QUANTITY SOLD IS MORE THAN 10 IN THE MONTH OF NOV 2022.

 select *
 from sales
 where category = 'Clothing'
   AND
 to_char(sale_date, 'YYYY-MM') = '2022-11'
  and
  quantiy >= '4'
 
 
--3. QUERRY TO CALCULATE THE TOTAL SALES(TOTAL_SALES) FOR EACH CATEGORY.

  select category,
         sum(total_sale) as net_sales,
		 count(*) as total_orders
  from sales
  group by 1

	 
--4. QUERRY TO FIND THE AVERAGE AGE OF CUSTOMERS WHO PURCHASED  ITEMS FROM THE 'BEAUTY' CATEGORY.
     
     select 
	 ROUND(AVG(AGE)) AS AVERAGE_AGE
	 from sales 
	 where category = 'Beauty'

 
--5. QUERRY TO FIND ALL TRANSACTIONS WHERE THE TOTAL_SALES IS GREATER THAN 1000.

   
    SELECT * 
	FROM SALES
	WHERE TOTAL_SALE > '1000'
	

--6. QUERRY TO FIND THE TOTAL NUMBER OF TRANSACTIONS MADE BY EACH GENDER IN EACH CATEGORY.


     SELECT gender,
	        category,
	 count(*) as total_tr
	 FROM SALES
	 group 
	 by category,
	    gender


	
--7. QUERRY TO CALCULATE THE AVERAGE SALE FOR EACH MONTH. FIND OUT BEST SELLING MONTH IN EACH YEAR.

     select 
	 Extract(year from sale_date) as year,
     Extract(month from sale_date) as month,       
	 round(avg(total_sale)) as average,
	 rank() over(partition by extract(year from sale_date) order by avg(total_sale) desc)
	 from sales
     group by 1, 2
	 
	 
--8. QUERRY TO FIND THE TOP 5 CUSTOMERS BASED ON THE HIGHEST TOTAL SALES.

     select 
	       customer_id,
		   sum(total_sale) as total_sales
		   from sales
		   group by 1
		   order by 2 desc
		   limit 5
		    
		   
--9. QUERRY TO FIND THE NUMBER OF UNIQUE CUSTOMERS WHO PURCHASED ITEMS FROM EACH CATEGORY.


    select 
	    category,
	    count(distinct customer_id)
		from sales
		group by category
		
--10. QUERRY TO CREATE EACH SHIFT AND NUMBER OF ORDERS

  with hourly_sale
  as 
  (
      select *,
	        case
	          when extract(hour from sale_time) < 12 then 'MORNING'
	          when extract(hour from sale_time) between 12 and 17 then 'AFTERNOON'
	          else 'EVENING'
	        end as shift
	  from sales
  ) 
  select 
  shift,
  count(*) as total_orders
  from hourly_sale
  group by shift
  
-- END OF PROJECT 1


 
 