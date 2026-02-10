CREATE SCHEMA FINANCE;
USE FINANCE;
SELECT * FROM FINANCE.cc_data_dec19;
SELECT * FROM FINANCE.location_data;

SELECT COUNT(*) AS TOTAL_TRANSACTION FROM cc_data_dec19;

## TOP 10 FREQUENT MERCHANTS IN CC_DATA TABLE####
SELECT MERCHANT , COUNT(*) AS TRANS_COUNT
FROM cc_data_dec19
GROUP BY MERCHANT
ORDER BY TRANS_COUNT DESC
LIMIT 10;

## average transaction amount for each category of transactions in the cc_data table ##
SELECT CATEGORY, AVG(AMT) AS AVG_TRANS_AMT
FROM cc_data_dec19
GROUP BY CATEGORY;

## the number of fraudulent transactions and the percentage of total transactions that they represent ##
SELECT
SUM(CASE WHEN IS_FRAUD = 1 THEN 1 ELSE 0 END) AS FRADULRNT_TRANS,
((SUM(CASE WHEN IS_FRAUD = 1 THEN 1 ELSE 0 END)/COUNT(*))*100) AS PERCENTAGE_OF_TOTAL
FROM cc_data_dec19;

## Join the cc_data and location_data tables to identify the latitude and longitude of each transaction ##
SELECT CC.*,LD.LAT, LD.LONG
FROM cc_data_dec19 CC
JOIN location_data LD
ON CC.CC_NUM = LD.CC_NUM;

## Identify the city with the highest population in the location_data table ##
SELECT CITY , MAX(CITY_POP) AS HIGHEST_POPULATION
FROM cc_data_dec19
GROUP BY CITY
ORDER BY HIGHEST_POPULATION DESC
LIMIT 1;

## the earliest and latest transaction dates in the cc_data table ##
SELECT
MIN(str_to_date(TRANS_DATE_TRANS_TIME, '%d-%m-%Y %H:%i')) as earliest_trans_date,
MAX(str_to_date(TRANS_DATE_TRANS_TIME, '%d-%m-%Y %H:%i')) AS LATEST_TRANS_DATE
FROM cc_data_dec19;

## DATA AGREGATION ###########

## total amount spent across all transactions in the cc_data table ##
SELECT SUM(AMT) AS TOTAL_AMT_SPENT
FROM cc_data_dec19;

## transactions occurred in each category in the cc_data table ##
SELECT CATEGORY, COUNT(*) AS TRANS_COUNT
FROM cc_data_dec19
GROUP BY CATEGORY;

## the average transaction amount for each gender in the cc_data table ##
SELECT GENDER, AVG(AMT) AS ANG_AMT
FROM cc_data_dec19
GROUP BY GENDER;

## Which day of the week has the highest average transaction amount in the cc_data table ##
SELECT dayname(str_to_date(TRANS_DATE_TRANS_TIME, '%d-%m-%Y %H:%i')) AS DAY_OF_WEEK,
AVG(AMT) AS AVG_TRANS_AMT
FROM cc_data_dec19
group by DAY_OF_WEEK
ORDER BY AVG_TRANS_AMT DESC
LIMIT 1;
