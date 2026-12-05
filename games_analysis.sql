CREATE SCHEMA games;
USE games;

-- UPDATING THE GENRE COLUMN IN GAMES DESCRIPTION TABLE FROM ACTIONED TO ACTION
UPDATE games_description 
SET genre = 'Action'
WHERE genre= 'Actioned';


-- UPDATING THE GENRE COLUMN IN GAMES DESCRIPTION TABLE FROM STRATEGIES TO STRATEGY
UPDATE games_description 
SET genre = 'Strategy'
WHERE genre= 'Strategies';

--  REVENUE PER RECORD
SELECT game_id, Number_of_Purchases * Unit_Price 
AS Total_Revenue 
FROM games_revenue;

-- TOP 5 GAMES
SELECT game_id, Sum(Number_of_Purchases * Unit_Price) AS Total_Revenue 
FROM games_revenue
GROUP BY game_id
ORDER BY Total_Revenue DESC
LIMIT 5;



-- TOP 3 GENRE BY TOTAL REVENUE

-- using alias for tables: gd alias of games_description table , grv alias of games_revenue table  
-- using INNER JOIN since game_id matches 1:1 across both tables with no missing/unmatched rows
SELECT gd.genre, Sum(grv.Number_of_Purchases * grv.Unit_Price) AS Total_Revenue 
FROM games_description AS gd
     JOIN games_revenue AS grv
     ON gd.game_id = grv.game_id
GROUP BY gd.genre
ORDER BY Total_Revenue DESC
LIMIT 3 ;



-- TOP YEAR
-- using alias for tables: gd alias of games_description table , grv alias of games_revenue table  
-- using INNER JOIN since game_id matches 1:1 across both tables with no missing/unmatched rows
SELECT gd.year_released, Sum(grv.Number_of_Purchases * grv.Unit_Price) AS Total_Revenue 
FROM games_description AS gd
   JOIN games_revenue AS grv
   ON gd.game_id = grv.game_id
GROUP BY gd.year_released
ORDER BY Total_Revenue DESC
LIMIT 1;




-- REVIEW PERCENTAGE
-- game_id, review counts, and purchase counts to calculate review percentage per game
-- gr alias of games_reviews, gd alias of games_description, grv alias of games_revenue & rounding the calculation to 2 decimal points
-- LEFT JOIN used for both games_description and games_revenue to preserve every row from games_reviews even if a game_id has no matching description or purchase record
-- in this dataset all game_ids match 1:1 across all three tables
-- so results are identical to using INNER JOIN too
SELECT gd.game_name, gr.game_id, gd.genre, gr.number_of_reviews_from_purchased_people, grv.number_of_purchases,
        ROUND((gr.number_of_reviews_from_purchased_people/grv.number_of_purchases)*100,2) AS review_percentage
FROM games_reviews AS gr
LEFT JOIN games_revenue grv
       ON gr.game_id = grv.game_id
   LEFT JOIN games_description gd
      ON gr.game_id=gd.game_id
ORDER BY review_percentage DESC  ; -- games sorted by review percentage, highest first


-- CALCULATING AVERAGE REVIEW PERCENTAGE ACROSS THE DATASET
-- gr alias of games_reviews, grv alias of games_revenue
-- using INNER JOIN since game_id matches 1:1 across both tables with no missing/unmatched rows
-- this gives a baseline to compare individual games' review percentages against (e.g. to see if top-revenue games sit above or below typical)
SELECT ROUND(AVG((gr.number_of_reviews_from_purchased_people/grv.number_of_purchases)*100),2) AS avg_review_percentage
FROM games_reviews gr
JOIN games_revenue grv 
ON gr.game_id = grv.game_id;



-- ENGLISH REVIEW PERCENTAGE
-- only using games_review table & rounding to decimal 2 points
SELECT game_id, number_of_english_reviews, number_of_reviews_from_purchased_people,
       ROUND((number_of_english_reviews/number_of_reviews_from_purchased_people)*100,2) AS english_review_percentage
FROM games_reviews 
ORDER BY english_review_percentage;

-- CALCULATING AVERAGE OF ENGLISH REVIEWS
SELECT ROUND(AVG(number_of_english_reviews/number_of_reviews_from_purchased_people)*100,2) AS avg_english_reviews
FROM games_reviews;


-- TOP 5 PUBLISHERS BY TOTAL REVENUE
-- gd alias of games_description, grv alias of games_revenue 
-- using INNER JOIN here since game_id matches 1:1 across both tables with no missing/unmatched rows
SELECT gd.publisher, 
      SUM(grv.number_of_purchases*grv.unit_price) AS total_revenue
FROM games_revenue grv
      JOIN games_description gd
      ON grv.game_id = gd.game_id
GROUP BY gd.publisher
ORDER BY total_revenue DESC
LIMIT 5;



-- ENGAGEMENT RATIO
	         -- HELPFUL TAG RATIO
-- percentage of HELPFUL tags with highest game level percentage
-- gr alias of games_reviews, gd alias of games_description & rounding the calculation to 2 decimal points
-- using INNER JOIN here since game_id matches 1:1 across both tables with no missing/unmatched rows
SELECT gr.game_id, gd.game_name, gd.genre, ROUND((gr.helpful / gr.number_of_reviews_from_purchased_people)*100,2) AS helpful_tags_high
FROM games_reviews gr
   JOIN games_description gd
    ON gr.game_id=gd.game_id
ORDER BY helpful_tags_high DESC
LIMIT 1;
 
 
 -- percentage of HELPFUL tags with lowest game level percentage
 -- using INNER JOIN here since game_id matches 1:1 across both tables with no missing/unmatched rows
SELECT gr.game_id, gd.game_name, gd.genre, ROUND((gr.helpful / gr.number_of_reviews_from_purchased_people)*100,2) AS helpful_tags_low
FROM games_reviews gr
    JOIN games_description gd
    ON gr.game_id=gd.game_id
ORDER BY helpful_tags_low ASC
LIMIT 1;


-- percentage of HELPFUL tags with highest genre level percentage
-- using INNER JOIN here since game_id matches 1:1 across both tables with no missing/unmatched rows
SELECT  gd.genre, ROUND((sum(gr.helpful) / sum(gr.number_of_reviews_from_purchased_people))*100,2) as helpful_tags_genre_high
FROM games_reviews gr
    JOIN games_description gd
    ON gr.game_id=gd.game_id
GROUP BY gd.genre
ORDER BY helpful_tags_genre_high DESC
LIMIT 1;


-- percentage of HELPFUL tags with lowest genre level percentage
-- using INNER JOIN here since game_id matches 1:1 across both tables with no missing/unmatched rows
SELECT  gd.genre, ROUND((sum(gr.helpful) / sum(gr.number_of_reviews_from_purchased_people))*100,2) as helpful_tags_genre_low
FROM games_reviews gr
   JOIN games_description gd
   ON gr.game_id=gd.game_id
GROUP BY gd.genre
ORDER BY helpful_tags_genre_low 
LIMIT 1;

-- FUNNY TAGS RATIO

-- percentage of FUNNY tags with highest game level percentage
-- using a subquery to match the maximum Funny% 
SELECT game_id, ROUND((Funny / number_of_reviews_from_purchased_people)*100,2) AS funny_tags_high 
FROM games_reviews
   WHERE ROUND((Funny/number_of_reviews_from_purchased_people)*100,2) = (SELECT MAX(ROUND((Funny/number_of_reviews_from_purchased_people)*100,2))
    FROM games_reviews)
ORDER BY game_id;  
    
  
 -- percentage of FUNNY tags with lowest game level percentage
SELECT game_id, ROUND((funny/number_of_reviews_from_purchased_people)*100,2) AS funny_tags_low
FROM games_reviews 
   WHERE ROUND((Funny / number_of_reviews_from_purchased_people)*100,2) = (SELECT MIN(ROUND((Funny/number_of_reviews_from_purchased_people)*100,2))
    FROM games_reviews)
ORDER BY game_id; 



-- percentage of FUNNY tags with highest genre level percentage
-- gr alias of games_reviews, gd alias of games_description & rounding the calculation to 2 decimal points
-- using INNER JOIN here since game_id matches 1:1 across both tables with no missing/unmatched rows
SELECT  gd.genre, ROUND((sum(gr.Funny) / sum(gr.number_of_reviews_from_purchased_people))*100,2) as funny_tags_genre_high
FROM games_reviews gr
   JOIN games_description gd
   ON gr.game_id=gd.game_id
GROUP BY gd.genre
ORDER BY funny_tags_genre_high DESC
LIMIT 1;



-- percentage of FUNNY tags with lowest genre level percentage
-- gr alias of games_reviews, gd alias of games_description & rounding the calculation to 2 decimal points
-- using INNER JOIN here since game_id matches 1:1 across both tables with no missing/unmatched rows
SELECT  gd.genre, ROUND((sum(gr.Funny)/sum(gr.number_of_reviews_from_purchased_people))*100,2) as funny_tags_genre_low
FROM games_reviews gr
   JOIN games_description gd
   ON gr.game_id=gd.game_id
GROUP BY gd.genre
ORDER BY funny_tags_genre_low 
LIMIT 1;





