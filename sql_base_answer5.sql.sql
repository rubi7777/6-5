-- Q40

SELECT goal_time, player_name
FROM goals
WHERE player_name IS NOT NULL
  AND id IN (
      SELECT id
      FROM goals
      WHERE player_name IS NOT NULL
  );


-- Q41

SELECT goal_time, name
FROM goals
WHERE name IS NOT NULL
  AND id IN (
      SELECT id
      FROM goals
      WHERE name IS NOT NULL
  );


-- Q42

SELECT t.position, t.max_height, p.name, p.club
FROM (
    SELECT position, MAX(height) AS max_height
    FROM players
    GROUP BY position
) AS t
JOIN players p
  ON p.position = t.position
 AND p.height = t.max_height;


-- Q43

SELECT position,
       (SELECT MAX(height)
        FROM players p2
        WHERE p2.position = p1.position) AS max_height,
       name
FROM players p1
WHERE height = (
    SELECT MAX(height)
    FROM players p3
    WHERE p3.position = p1.position
);


-- Q44

SELECT 
    uniform_num, 
    position, 
    name, 
    height
FROM players
WHERE height < (SELECT AVG(height) FROM players);


-- Q45

SELECT 
    group_name,
    MAX(ranking) AS max_rank,
    MIN(ranking) AS min_rank
FROM groups
GROUP BY group_name
HAVING (MAX(ranking) - MIN(ranking)) > 50;


-- Q46


SELECT '1980' AS 誕生年, COUNT(id) AS 人数
FROM players
WHERE birth_year = 1980
UNION
SELECT '1981' AS 誕生年, COUNT(id) AS 人数
FROM players
WHERE birth_year = 1981;


-- Q47

SELECT id, position, name, height, weight, '身長>195' AS 条件
FROM players
WHERE height > 195
UNION ALL
SELECT id, position, name, height, weight, '体重>95' AS 条件
FROM players
WHERE weight > 95;



