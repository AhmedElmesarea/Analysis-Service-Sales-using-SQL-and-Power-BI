USE [services data];
SELECT * 
FROM Branch_data;

-----------------------------
SELECT  TOP 10* 
FROM Services_data;

-----------------------------
SELECT SUM(total_revenue) AS [Total Revenue]
FROM Services_data;


-----------------------------
SELECT SUM(hourly_rate) AS [Hourly Rate]
FROM Services_data;

------------------------------
SELECT AVG(hourly_rate) AS [Hourly Rate]
FROM Services_data;


------------------------------
SELECT AVG(hours) AS [Hours]
FROM Services_data;

------------------------------

SELECT COUNT(DISTINCT service_id) AS [Number Of Data]
FROM Services_data;
------------------------------
SELECT COUNT(DISTINCT service_type_id) AS [Number Of service_type]
FROM Services_data;

----------------------------------------------
SELECT COUNT(DISTINCT department) AS [Number Of service_type]
FROM Services_data;


----------------------------------------------
SELECT client_name ,SUM(total_revenue) AS [Total Revenue]
FROM Services_data
GROUP BY client_name
ORDER BY SUM(total_revenue) DESC;
-------------------------------------
SELECT TOP 10 client_name,department ,SUM(total_revenue) AS [Total Revenue] 
FROM Services_data
GROUP BY client_name,department 
ORDER BY SUM(total_revenue) DESC;

-----------------------------------------------
SELECT department ,SUM(total_revenue) AS [Total Revenue]
FROM Services_data
GROUP BY department
ORDER BY SUM(total_revenue) DESC;


-----------------------------------------------
SELECT Region ,SUM(S.total_revenue) AS [Total Revenue]
FROM Services_data S
JOIN Branch_data B
ON S.branch_id=B.Branch_ID
GROUP BY B.Region
ORDER BY SUM(S.total_revenue) DESC;


-------------------------------------------------
SELECT Country ,SUM(S.total_revenue) AS [Total Revenue]
FROM Services_data S
JOIN Branch_data B
ON S.branch_id=B.Branch_ID
GROUP BY B.Country
ORDER BY SUM(S.total_revenue) DESC;
---------------------------------------
SELECT TOP 10 S.client_name,S.department ,B.Region,
SUM(S.total_revenue) AS [Total Revenue] 
FROM Services_data S
JOIN Branch_data B
ON S.branch_id=B.Branch_ID
GROUP BY S.client_name,S.department ,B.Region
ORDER BY SUM(S.total_revenue) DESC;

