-- Q40
SELECT
    g.id,
    g.goal_time,
    (
        SELECT p.name
        FROM players p
        WHERE p.id = g.player_id
    ) AS player_name
FROM goals g
WHERE g.player_id IS NOT NULL;


-- Q41
SELECT 
    g.id,
    g.goal_time,
    p.name
FROM goals AS g
JOIN players AS p 
    ON g.player_id = p.id;


-- Q42
SELECT 
    t.position,
    t.max_height AS 最大身長,
    p.name,
    p.club
FROM (
    SELECT position, MAX(height) AS max_height
    FROM players
    GROUP BY position
) AS t
JOIN players AS p
    ON p.position = t.position
   AND p.height   = t.max_height
ORDER BY t.position;


-- Q43
SELECT
    p.position,
    /* SELECT句の副問い合わせで各ポジションの最大身長を取得 */
    (
        SELECT MAX(p2.height)
        FROM players AS p2
        WHERE p2.position = p.position
    ) AS 最大身長,
    p.name AS 名前
FROM players AS p
/* その最大身長の選手だけに絞る相関サブクエリ */
WHERE p.height = (
    SELECT MAX(p3.height)
    FROM players AS p3
    WHERE p3.position = p.position
);


-- Q44
SELECT
    uniform_num,
    position,
    name,
    height
FROM players
WHERE height < (
    SELECT AVG(height) 
    FROM players
);


-- Q45
SELECT
    group_name,
    MAX(ranking) AS `MAX(ranking)`,
    MIN(ranking) AS `MIN(ranking)`
FROM countries
GROUP BY group_name
HAVING MAX(ranking) - MIN(ranking) > 50;


-- Q46
SELECT 
    '1980' AS 誕生年, 
    COUNT(id) AS `COUNT(id)`
FROM players
WHERE birth BETWEEN '1980-01-01' AND '1980-12-31'

UNION ALL

SELECT 
    '1981', 
    COUNT(id)
FROM players
WHERE birth BETWEEN '1981-01-01' AND '1981-12-31';

-- Q47
SELECT 
    id,
    position,
    name,
    height,
    weight
FROM players
WHERE height > 195

UNION ALL

SELECT 
    id,
    position,
    name,
    height,
    weight
FROM players
WHERE weight > 95
ORDER BY id;
