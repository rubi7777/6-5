-- Q40ok


SELECT goal_time, player_name
FROM goals
WHERE id IN (
    SELECT id
    FROM goals
    WHERE player_name <> 'オウンゴール'
);



-- Q41ok


SELECT g1.goal_time, g1.player_name
FROM goals g1
JOIN goals g2
  ON g1.id = g2.id
WHERE g1.player_name <> 'オウンゴール';



-- Q42ok

SELECT t.position, t.max_height, p.name, p.club
FROM (
    SELECT position, MAX(height) AS max_height
    FROM players
    GROUP BY position
) AS t
JOIN players p
  ON p.position = t.position
 AND p.height = t.max_height;


-- Q43ok


SELECT p1.position,
       (SELECT MAX(p2.height)
        FROM players p2
        WHERE p2.position = p1.position) AS max_height,
       p1.name
FROM players p1
WHERE p1.height = (
    SELECT MAX(p3.height)
    FROM players p3
    WHERE p3.position = p1.position
);



-- Q44ok

SELECT 
    uniform_num, 
    position, 
    name, 
    height
FROM players
WHERE height < (SELECT AVG(height) FROM players);


-- Q45ok
SELECT 
    group_name,
    MAX(ranking) AS max_rank,
    MIN(ranking) AS min_rank
FROM groups
GROUP BY group_name
HAVING (MAX(ranking) - MIN(ranking)) > 50;


-- Q46ok

SELECT '1980' AS 誕生年, COUNT(id) AS 人数
FROM players
WHERE birth_year = 1980
UNION
SELECT '1981' AS 誕生年, COUNT(id) AS 人数
FROM players
WHERE birth_year = 1981;


-- Q47ok

SELECT id, position, name, height, weight, '身長>195' AS 条件
FROM players
WHERE height > 195
UNION ALL
SELECT id, position, name, height, weight, '体重>95' AS 条件
FROM players
WHERE weight > 95;



