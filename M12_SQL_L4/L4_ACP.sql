-- Create table
CREATE TABLE IF NOT EXISTS HACKER_NEWS (
    ID INTEGER,
    TITLE TEXT,
    AUTHOR TEXT,
    SCORE INTEGER,
    COMMENTS INTEGER,
    TYPE TEXT
);

-- Insert sample data
INSERT INTO HACKER_NEWS (ID, TITLE, AUTHOR, SCORE, COMMENTS, TYPE) VALUES
(1, 'AI beats humans at coding', 'karan', 120, 180, 'story'),
(2, 'New Python release', 'alex', 95, 90, 'story'),
(3, 'Startup hiring developers', 'mike', 30, 20, 'job'),
(4, 'Best programming language', 'sara', 150, 220, 'poll'),
(5, 'Remote jobs in tech', 'john', 60, 45, 'job'),
(6, 'Cybersecurity trends', 'emma', 110, 130, 'story');

-- Find best news using aggregate functions, filtering, grouping & sorting
SELECT TYPE AS "Post Type",
       COUNT(*) AS "Total Posts",
       AVG(SCORE) AS "Average Score",
       MAX(COMMENTS) AS "Highest Comments"
FROM HACKER_NEWS
WHERE SCORE > 50
GROUP BY TYPE
HAVING COUNT(*) >= 1
ORDER BY AVG(SCORE) DESC;
