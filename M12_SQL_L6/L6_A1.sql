-- Create the nomnom table
CREATE TABLE IF NOT EXISTS nomnom (
    NAME TEXT,
    NEIGHBOURHOOD TEXT,
    CUISINE TEXT,
    REVIEW REAL,
    PRICE TEXT,
    HEALTH TEXT
);

-- Insert sample data
INSERT INTO nomnom (NAME, NEIGHBOURHOOD, CUISINE, REVIEW, PRICE, HEALTH) VALUES
('Peter', 'Brooklyn', 'Steak', 4.4, '$$$$', 'A'),
('Jongro', 'Midtown', 'Korean', 3.5, '$$', 'A'),
('Pocha', 'Midtown', 'Pizza', 4.0, '$$$', 'B'),
('Lighthouse', 'Queens', 'Chinese', 3.9, '$', 'A'),
('Minca', 'Downtown', 'American', 4.6, '$$$', NULL),
('Marea', 'Chinatown', 'Chinese', 3.0, '$$', NULL),
('Dirty Candy', 'Uptown', 'Italian', 4.9, '$$$$', 'B'),
('Di Fara Pizza', 'Brooklyn', 'Pizza', 3.8, '$$$', 'A'),
('Golden Unicorn', 'Uptown', 'Italian', 3.8, '$$', 'A');

-- Select all records
SELECT * FROM nomnom;

-- Select distinct neighbourhoods
SELECT DISTINCT NEIGHBOURHOOD FROM nomnom;

-- Select distinct cuisines
SELECT DISTINCT CUISINE FROM nomnom;

-- Select all Chinese cuisine restaurants
SELECT * FROM nomnom
WHERE CUISINE = 'Chinese';

-- Select restaurants with review rating 4 or higher
SELECT * FROM nomnom
WHERE REVIEW >= 4;

-- Select Italian cuisine with $$$ price
SELECT * FROM nomnom
WHERE CUISINE = 'Italian' AND PRICE = '$$$';

-- Select restaurants whose name contains 'Candy'
SELECT * FROM nomnom
WHERE NAME LIKE '%Candy%';

-- Select restaurants in Midtown, Downtown, or Chinatown
SELECT * FROM nomnom
WHERE NEIGHBOURHOOD IN ('Midtown', 'Downtown', 'Chinatown');

-- Select top 4 restaurants based on highest review
SELECT * FROM nomnom
ORDER BY REVIEW DESC
LIMIT 4;
