CREATE DATABASE shoe_brand_capstone;
USE shoe_brand_capstone;

SHOW DATABASES;

SHOW TABLES;

SELECT * FROM table1 LIMIT 5;
SELECT * FROM table2 LIMIT 5;
SELECT * FROM table3 LIMIT 5;

DROP TABLE IF EXISTS table1;

SELECT ShoeName, Price
FROM Table1
WHERE ShoeName LIKE '%Men%';

SELECT 
CASE 
    WHEN ShoeName LIKE '%Men%' THEN 'Men'
    WHEN ShoeName LIKE '%Women%' THEN 'Women'
    ELSE 'Unisex'
END AS Category,
(
CASE WHEN Color1 IS NOT NULL THEN 1 ELSE 0 END +
CASE WHEN Color2 IS NOT NULL THEN 1 ELSE 0 END +
CASE WHEN Color3 IS NOT NULL THEN 1 ELSE 0 END +
CASE WHEN Color4 IS NOT NULL THEN 1 ELSE 0 END +
CASE WHEN Color5 IS NOT NULL THEN 1 ELSE 0 END
) AS Total_Colors
FROM Table1 t1
JOIN Table2 t2 ON t1.StyleCode = t2.StyleCode;

SELECT ShoeName, Price
FROM Table1
WHERE ShoeName LIKE '%Men%'
ORDER BY Price DESC
LIMIT 1;

SELECT t1.ShoeName, t1.Price
FROM Table1 t1
JOIN Table2 t2 ON t1.StyleCode = t2.StyleCode
WHERE ShoeName LIKE '%Women%'
AND 'Black' IN (t2.Color1, t2.Color2, t2.Color3, t2.Color4, t2.Color5)
ORDER BY t1.Price ASC
LIMIT 1;

SELECT ShoeName, Price
FROM Table1
WHERE ShoeName LIKE '%Men%';

SELECT StyleCode, CountofSizes
FROM Table2;

SELECT StyleCode
FROM Table2
WHERE 
(CASE WHEN Color1 IS NOT NULL THEN 1 ELSE 0 END +
 CASE WHEN Color2 IS NOT NULL THEN 1 ELSE 0 END +
 CASE WHEN Color3 IS NOT NULL THEN 1 ELSE 0 END +
 CASE WHEN Color4 IS NOT NULL THEN 1 ELSE 0 END +
 CASE WHEN Color5 IS NOT NULL THEN 1 ELSE 0 END) > 1;
 
 SELECT StyleCode, CountofSizes
FROM Table2
WHERE StyleCode = 'YOUR_STYLE_CODE';

SELECT StyleCode
FROM Table2
WHERE 'Red' IN (Color1, Color2, Color3, Color4, Color5);

SELECT StyleCode, AVG(Comfort) AS Avg_Comfort
FROM Table3
GROUP BY StyleCode;

SELECT StyleCode, StarRating
FROM Table3
WHERE StarRating >= 4;

SELECT StyleCode, COUNT(Reviews) AS Total_Reviews
FROM Table3
GROUP BY StyleCode;

SELECT StyleCode, Durability
FROM Table3
WHERE Durability > 7;

SELECT Size, AVG(Comfort) AS Avg_Comfort
FROM Table3
GROUP BY Size;

SELECT t1.ShoeName, t3.Size, t3.StarRating
FROM Table1 t1
JOIN Table3 t3 ON t1.StyleCode = t3.StyleCode
WHERE ShoeName LIKE '%Men%'
ORDER BY t3.StarRating DESC;

SELECT Category, AVG(Comfort) AS Avg_Comfort
FROM (
    SELECT 
        t1.ShoeName,
        t3.Comfort,
        CASE 
            WHEN t1.ShoeName LIKE '%Men%' THEN 'Men'
            WHEN t1.ShoeName LIKE '%Women%' THEN 'Women'
            ELSE 'Unisex'
        END AS Category
    FROM Table1 t1
    JOIN Table3 t3 ON t1.StyleCode = t3.StyleCode
) AS temp
GROUP BY Category;

SELECT StyleCode, Durability
FROM Table3
WHERE Durability > (SELECT AVG(Durability) FROM Table3);

SELECT StyleCode, Comfort
FROM Table3
WHERE Comfort > (SELECT AVG(Comfort) FROM Table3);

SELECT t1.ShoeName, t2.Color1, t2.Color2, t2.Color3, t2.Color4, t2.Color5
FROM Table1 t1
JOIN Table2 t2 ON t1.StyleCode = t2.StyleCode;

SELECT StyleCode, Size, StarRating
FROM Table3
WHERE StarRating > (SELECT AVG(StarRating) FROM Table3);

SELECT StyleCode, MAX(Comfort) AS Max_Comfort
FROM Table3
GROUP BY StyleCode;