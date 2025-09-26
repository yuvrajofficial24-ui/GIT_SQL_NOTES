#-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
#-------------- DATE QUERY -----------------------------------------------------------------------------------------------------------------------------------------------------------------------

# 1) CURRENT DATE AND TIME RETRIVAL
# NOW(),CURRENT_TIMESTAMP(),LOCALTIME(),LOCALTIMESTAMP,(), 
SELECT * FROM DATEDB;
SELECT NOW(), `DOB` FROM DATEDB;

SELECT current_timestamp(),`DOB` FROM DATEDB;

SELECT LOCALTIME(),`DOB` FROM DATEDB;
SELECT localtimestamp(),`DOB` FROM DATEDB;

# CUREDATE(),CURRENT_DATE() ---- CURRENT DATE
# CURTIME(), CURRENT_TIME() -------CURRENT TIME 
SELECT current_date(),`DOB` FROM DATEDB;
SELECT current_time(),`DOB` FROM DATEDB;

#2) EXTRACTION OF PARTS FROM DATE PORTION 
-- DATE,TIME --- DATE AND TIME EXTRACTION 
-- ,DATEDIFF() EXTRACT DATE DIFFERENCE,
SELECT date(DT) FROM DATEDB;
# 3) DATE TIME AND ARITHMETIC
-- DATE_ADD(),DATE_SUB,INTERVAL (SPECIFY NUMBER OF DAY/MONTH/YEAR)---- ADD - SUB DATES FROM A STRING
 #-- ADD_TIME(),SUB_TIME,INTERVAL (SPECIFY NUMBER OF DAY/MONTH/YEAR)---- ADD - SUB TIME FROM A STRING
SELECT date_add("2025-08-29",interval 20 DAY);
SELECT date_sub("2025-08-29",interval 20 DAY);
SELECT date_sub("2025-08-29",interval 20 year);
# 4) FORMATTING AND APRSING 
# DATE_FORMAT
SELECT  date_format("2025-08-29", '%W %M %Y') AS DATE_FORMAT FROM datedb; --- -- -FORMAT DTAE INTO "Friday August 2025" 
 SELECT  TIME_format('17:14:07', '%I %i %PM') AS DATE_FORMAT FROM datedb;  # ------ FORMAT TIME  "05 14 PM"
 SELECT str_to_date("25-08-2029", '%d-%m-%y') AS STR_DATE FROM DATEDB;
 
 # 5) extracting components
 select year(dob) from datedb;
select MONTH(dob) from datedb;
select monthname(dob) from datedb;
select day(dob) from datedb;
SELECT dayofmonth(dob) FROM DATEDB;
select dayofweek(dob) from datedb;
select dayofyear(dob) from datedb;
select hour(date_time) from datedb;
select minute(date_time) from datedb;
select second(date_time) from datedb;
select microsecond(date_time) from datedb;
select week(birth_year) from datedb;
select quarter(birth_year) from datedb;
select weekday(birth_year) from datedb;
select weekofyear(birth_year) from datedb;
select yearweek(birth_year) from datedb;





create view view1 as 
(select year(dob),
	MONTH(dob),monthname(dob),
	day(dob), dayofmonth(dob),
	dayofweek(dob),dayofyear(dob),
			hour(date_time),
			minute(date_time),
			second(date_time),
			quarter(dob), weekday(dob),
            weekofyear(dob),
				yearweek(dob) from datedb);
                select * from view1;


















