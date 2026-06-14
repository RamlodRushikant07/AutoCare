-- Q1 Total Discharges
SELECT COUNT(*) AS total_discharge
FROM v_hospitaladmission
WHERE outcome = 'discharge';

-- Q2 Average Daily Discharge Rate
-- It is total discharges divided by the total lenght of stay
-- 1. solved by normal
SELECT(SELECT COUNT(*) AS total_discharge
FROM v_hospitaladmission
WHERE outcome = 'discharge') / 
(SELECT SUM(duration_of_stay) AS total_duration_stay 
FROM v_hospitaladmission) AS avg_daily_discharge;


-- 2. by casting
SELECT 
     CAST(
          CAST((SELECT COUNT(*) AS total_discharge
				FROM v_hospitaladmission
                WHERE outcome = 'discharge'
                ) AS FLOAT) / 
		  CAST((SELECT SUM(duration_of_stay) AS total_duration_stay
               FROM v_hospitaladmission) AS FLOAT) 
		AS DECIMAL (10,2)) * 100 AS avg_daily_discharge;

-- Avoiding subquery
SELECT 
     ROUND(
			(SUM(CASE WHEN outcome = 'discharge' THEN 1 ELSE 0 END) /
			SUM(duration_of_stay)  * 100),0
		  ) AS avg_daily_discharge 
FROM v_hospitaladmission;

-- Q3 Average Length of Stay (ALOS)
-- It is Total length of stay divide by Total Discharges. 
-- Basically reversing calculation of Q2.
SELECT 
	SUM(duration_of_stay) / 
	SUM(CASE WHEN outcome = 'discharge' THEN 1 ELSE 0 END) AS avgerage_length  
FROM v_hospitaladmission;

-- Q4 Distribution of discharges by Age Group
-- <16 Paediatric
-- <65 Adult
-- >= 65 Senior Citizen
SELECT 
    CASE WHEN age < 16 THEN 'Pediatric'
		 WHEN age < 65 THEN 'Adult'
		 WHEN age >= 65 THEN 'Senior Citizen'
		 ELSE 'Unknow' END AS age_group,
	COUNT(*) AS total_distribution
FROM v_hospitaladmission
WHERE outcome = 'discharge'
GROUP BY age_group
ORDER BY total_distribution DESC;

-- Q5 Distribution of discharges by Gender Discharges 
SELECT gender, 
       COUNT(*) AS distribution 
FROM v_hospitaladmission 
WHERE outcome  = 'discharge' 
GROUP BY gender 
ORDER BY distribution DESC;

-- Q6 Distribution of discharges by day of the week
SELECT DAYOFWEEK(date_of_discharge) AS Day_of_Week,
 COUNT(*) AS distribution 
 FROM v_hospitaladmission 
 WHERE outcome = 'discharge' AND date_of_discharge IS NOT NULL
 GROUP BY Day_of_Week 
 ORDER BY distribution DESC;
		