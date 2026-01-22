--  date function practice 
-- CURRENT DATE AND TIME
select JOIN_DATE,
		current_DATE /* SHOW CURRENT DATE*/,
		CURRENT_TIME  /* SHOW CURRENT TIME */,
		CURRENT_TIMESTAMP  /* SHOW CURRENT TIMESTAMP*/,
		LOCALTIME  /* SHOW LOCAL TIME  EX: 19:23:42*/,
		LOCALTIMESTAMP /* SHOW LOCAL TIMESTAMP*/ ,
		NOW() /* SHOW CURRENT DATE AND TIME*/
from  CUSTOMERS;

-- extract
select join_DATE,
		EXTRACT(year  from JOIN_DATE) as YEARS,
		EXTRACT(MONTH from JOIN_DATE) as MONTHS,
		EXTRACT(day from JOIN_DATE) as DAYS,
		EXTRACT(DOW from JOIN_DATE) as day_of_WEEK,
		EXTRACT(DOY from JOIN_DATE) as DAY_of_year,
			extract (hour from CURRENT_TIME) as HOURS,
			extract (minute from CURRENT_TIME) as MINUTES,
			extract (second  from CURRENT_TIME) as SECONDS 
	 from CUSTOMERS;

-- DATE AND TIME ARITHMETIC
select join_DATE,
/* ADD INTERVAL*/ JOIN_DATE + interval '7DAYS',
/* SUBTRACT INTERVAL */ JOIN_DATE - interval '7DAYS',
/* DIFFERENCE BETWEEN DATES */ AGE('2025-01-01', join_DATE),
/* DATE SUBTRACTION (NUMERIC) */ '2025-10-9':: DATE - join_date:: DATE as sub_date_num
from CUSTOMERS;

-- formating date 
-- to char - convert the date into text in  a specified format
select join_Date,
		to_char(join_date, 'yyyy') ,
		to_char(join_date, 'yy'),
		to_char(join_date, 'mm'),
		to_char(join_date, 'dd'),
		to_char(join_date, 'FMDay') /* FULL NAME NO PADDING */,
		to_char(join_date, 'day') /*full NAME PADDED to 9 CHAR*/ ,
		to_char(join_date, 'dy') /* ABBREVATED NAME */,
		to_char(join_date, 'fmdY') /* ABBREVATED NAME (NO PADDING)*/,
		now(),
		to_char(now(), 'hh24'),
		to_char(now(), 'mi'),
		to_char(now(), 'ss')
		from customers;
-- truncate/ rounding dates
-- date trunc truncate everything other than specified feild
-- for ex 2025-03-20 ---- specified field 'year'-----2025-01-01
select 
		join_date,
		date_trunc('year', join_date) as years,
		date_trunc('month', join_date) as months ,
		date_trunc('day', join_date) as days,
		date_trunc('WEEK', join_date) as WEEKs,
		date_trunc('HOUR', join_date) as HOURS,
		date_trunc('MINUTE', join_date) as MINUTES
		from customers;
-- interval function
-- interval 'N units' FOR EXAMPLE " 1 DAY"::INTERVAL
-- ADD INTERVAL
select 
		CURRENT_DATE,
		CURRENT_DATE + interval '10 DAY';
--/ SAME FOR SUBTRACTION AND MULTIPLICATION
select 
		interval '2DAY' *3
from CUSTOMERS;

-- PARSING DATE 
-- CHANGE TEXT OR NUMBER INTO DATE  
select 
		to_date(join_date ,'YYYY-MM-DD')
from CUSTOMERS;
select 
		TO_DATE('20250203','YYYYMMDD') /* FOR NUMERIC DATE COONVERSION*/;

