USE worldcup;

-- 40
SELECT 
    g.id, 
    g.goal_time,
    (SELECT p.name 
     FROM players p 
     WHERE g.player_id = p.id)  AS player_name
FROM goals g 
WHERE g.player_id IS NOT NULL;

-- 41
SELECT g.id,g.goal_time,p.name FROM goals g
    LEFT JOIN players p ON p.id = g.player_id
    WHERE g.player_id IS NOT NULL;

-- 42
SELECT
    p.position,
    p.height,
    p.name,
    p.club
FROM players p
JOIN (
    SELECT
        position,
        MAX(height) AS max_height
    FROM players
    GROUP BY position
) AS t
  ON p.position = t.position
 AND p.height   = t.max_height;
-- 43
SELECT DISTINCT
    p.position,
    -- そのポジションの最大身長
    (SELECT MAX(p2.height)
     FROM players p2
     WHERE p2.position = p.position
     ) AS max_height,
    -- 最大身長の選手名（同じ身長が複数いたら一番最初の人）
    (SELECT p3.name
     FROM players p3
     WHERE p3.position = p.position
     ORDER BY p3.height DESC, p3.id
     LIMIT 1
     ) AS player_name
FROM players p;
-- 44
SELECT
    uniform_num,
    position,
    name,
    height
FROM players
WHERE height < (
    SELECT AVG(height) FROM players
);
-- 45
SELECT
    group_name,
    MAX(ranking) AS max_rank,
    MIN(ranking) AS min_rank
FROM countries
GROUP BY group_name
HAVING MAX(ranking) - MIN(ranking) > 50;
-- 46
SELECT
    '1980' AS 誕生年,
    COUNT(id) AS cnt
FROM players
WHERE birth BETWEEN '1980-01-01' AND '1980-12-31'
UNION
SELECT
    '1981' AS 誕生年,
    COUNT(id) AS cnt
FROM players
WHERE birth BETWEEN '1981-01-01' AND '1981-12-31';

SELECT id,position,name, height, weight
FROM players
WHERE height > 195
UNION ALL
SELECT id,position,name, height, weight
FROM players
WHERE weight > 95;
