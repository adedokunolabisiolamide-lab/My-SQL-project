CREATE DATABASE SQUIRREL;
USE SQUIRREL;

SET SQL_SAFE_UPDATES = 0;

UPDATE squirrel_project
SET DATE =str_to_date(DATE, '%m%d%Y');

SET SQL_SAFE_UPDATES = 1;


ALTER TABLE squirrel_project
MODIFY COLUMN Date DATE;

UPDATE squirrel_project
SET Running = CASE WHEN Running ='true' THEN 1 ELSE 0 END,
    Chasing = CASE WHEN Chasing ='true' THEN 1 ELSE 0 END,
	Climbing = CASE WHEN Climbing ='true' THEN 1 ELSE 0 END,
	Eating = CASE WHEN Eating ='true' THEN 1 ELSE 0 END,
    Foraging = CASE WHEN Foraging ='true' THEN 1 ELSE 0 END,
    Kuks = CASE WHEN Kuks ='true' THEN 1 ELSE 0 END,
    Quaas= CASE WHEN Quaas ='true' THEN 1 ELSE 0 END,
    Moans = CASE WHEN Moans ='true' THEN 1 ELSE 0 END,
    `Tail flags` = CASE WHEN `Tail flags` = 'true' THEN 1 ELSE 0 END,
    `Tail twitches` = CASE WHEN `Tail twitches` ='true' THEN 1 ELSE 0 END,
    Approaches = CASE WHEN Approaches ='true' THEN 1 ELSE 0 END,
	Indifferent= CASE WHEN Indifferent ='true' THEN 1 ELSE 0 END,
	`Runs from` = CASE WHEN `Runs from` ='true' THEN 1 ELSE 0 END;
    
ALTER TABLE squirrel_project
MODIFY COLUMN Running TINYINT(1),
MODIFY COLUMN Chasing TINYINT(1),
MODIFY COLUMN Climbing TINYINT(1),
MODIFY COLUMN Eating TINYINT(1),
MODIFY COLUMN Foraging TINYINT(1),
MODIFY COLUMN kuks TINYINT(1),
MODIFY COLUMN Quaas TINYINT(1),
MODIFY COLUMN Moans TINYINT(1),
MODIFY COLUMN `Tail flags` TINYINT(1),
MODIFY COLUMN `Tail twitches` TINYINT(1),
MODIFY COLUMN Approaches TINYINT(1),
MODIFY COLUMN Indifferent TINYINT(1), 
MODIFY COLUMN `Runs from` TINYINT(1);  
    
ALTER TABLE squirrel_project
DROP COLUMN `Lat/Long`;

ALTER TABLE squirrel_project
MODIFY COLUMN X DECIMAL (10,7),
MODIFY COLUMN Y DECIMAL (10,7);

UPDATE squirrel_project
SET Age = NULL WHERE Age ='' OR Age ='?';

UPDATE squirrel_project
SET `Primary fur color` = NULL WHERE  `Primary fur color`= '';

UPDATE squirrel_project
SET Location = NULL WHERE  Location ='';

-- first, replace 'false' and empty strings with null
UPDATE squirrel_project
SET `Above Ground sighter measurement`=NULL
WHERE `Above Ground sighter measurement`='False'
  or  `Above Ground sighter measurement`='False'
  or `Above Ground sighter measurement`=''
  or `Above Ground sighter measurement`='Ground Plane';
  
  -- now that it only contains numbers and Nulls , change it to an integer type!
  
  ALTER TABLE squirrel_project
  MODIFY COLUMN `Above Ground sighter measurement` INT;
    
    UPDATE squirrel_project
    SET 
        `Highlight Fur Color` = Nullif (`Highlight Fur Color`, ''),
         `Color notes` = Nullif (`Color notes`, ''),
          `Specific Location` = Nullif (`Specific Location`, ''),
		  `Other Activities` = Nullif (`Other Activities`, ''),
		  `Other interactions` = Nullif (`Other interactions`, '');
		
-- analysing
SELECT Hectare, COUNT(*) as Squirrel_Count
FROM squirrel_project
GROUP BY Hectare
ORDER BY Squirrel_Count DESC
LIMIT 5;

SELECT 
    ROUND(AVG(Running) * 100, 1) as Running_,
    ROUND(AVG(Chasing) * 100, 1) as Chasing_,
    ROUND(AVG(Climbing) * 100, 1) as Climbing_,
    ROUND(AVG(Eating) * 100, 1) as Eating_,
    ROUND(AVG(Foraging) * 100, 1) as Foraging_
FROM squirrel_project;

SELECT Shift, COUNT(*) as Total_Seen, ROUND(AVG(Foraging) * 100, 1) as Foraging_Rate
FROM squirrel_project
GROUP BY Shift;

SELECT 
    SUM(Approaches) as Friendly, 
    SUM(`Runs from`) as Scared, 
    SUM(Indifferent) as Indifferent 
FROM squirrel_project;

SELECT `Primary fur color`, COUNT(*) as Count 
FROM squirrel_project 
WHERE `Primary fur color` IS NOT NULL 
GROUP BY `Primary fur color` 
ORDER BY Count DESC;

SELECT Hectare, COUNT(*) as Squirrel_Count
FROM squirrel_project
GROUP BY Hectare
ORDER BY Squirrel_Count DESC
LIMIT 10;

SELECT Running, COUNT(*) 
FROM squirrel_project 
GROUP BY Running;

SELECT MIN(Date), MAX(Date) FROM squirrel_project;

SELECT 
    (Kuks + Quaas + Moans) AS Vocal_Score,
    AVG(Running) AS Avg_Running,
    AVG(Chasing) AS Avg_Chasing,
    COUNT(*) AS Sample_Size
FROM squirrel_project
GROUP BY Vocal_Score;

SELECT 
    Location,
    ROUND(AVG(Approaches) * 100, 2) AS Approach_Rate_,
    ROUND(AVG(`Runs from`) * 100, 2) AS Flight_Rate_
FROM squirrel_project
WHERE Location IS NOT NULL
GROUP BY Location;

SELECT Age, AVG(Approaches) FROM squirrel_project GROUP BY Age;

SELECT
SUM(Running) as Total_Running,
    SUM(Eating) as Total_Eating,
    SUM(Foraging) as Total_Foraging,
    COUNT(*) as Total_Squirrels
FROM squirrel_project;




