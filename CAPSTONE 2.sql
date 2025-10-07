-- CREATE THE NOMNOM TABLE IF IT DOES NOT EXIST
CREATE TABLE IF NOT EXISTS 	nomnom(
  NAME TEXT,
  NEIGHBOURHOOD TEXT,
  CUSINE TEXT,
  REVIEW REAL,
  PRICE TEXT,
  HEALTH TEXT
);

-- INSERT SAMPLE DATA INTO THE NOMNOM TABLE
INSERT INTO nomnom (NAME, NEIGHBOURHOOD, CUSINE, REVIEW, PRICE, HEALTH) VALUES
('Peter', 'Brooklyn', 'Steak', 4.4, '$$$$', 'A'),
('Jongro', 'Midtown', 'Korean', 3.5, '$$', 'A'),
('Pocha', 'Midtown', 'Pizza', 4, '$$$', 'B'),
('Lighthouse', 'Queens', 'Chinese', 3.9, '$', 'A'),
('Minca', 'Downtown', 'American', 4.6, '$$$', ''),
('Marea', 'Chinatown', 'Chinese', 3.8, '$$', ''),
('Dirty Candy', 'Uptown', 'Italian', 4.9, '$$$$', 'B'),
('Di Fara Pizza', 'Brooklyn', 'Pizza', 3.8, '$$$', 'A'),
('Golden Unicorn', 'Uptown', 'Italian', 3.8, '$$', 'A');

-- Select all records from the nomnom table
 SELECT * FROM nomnom;

--SELCT DISTINCT(CLEAR OUT DUPLICATE) from neighbourhood
SELECT DISTINCT NEIGHBOURHOOD FROM nomnom;
--SELCT DISTINCT(CLEAR OUT DUPLICATE) from neighbourhood
SELECT DISTINCT CUSINE FROM nomnom;
--Select all records with chinese cusine
SELECT * FROM nomnom WHERE CUSINE = 'Chinese';
--Select aal records with a review rating of 4 or more than 4
SELECT * FROM nomnom WHERE REVIEW >= 4;
--Selct all record from PRICE whose price are higher than $$$
SELECT * FROM nomnom WHERE CUSINE = 'Italian' AND PRICE = '$$$';
--Select all records where the name contains 'Candy'
SELECT * FROM nomnom WHERE NAME LIKE '%Candy%';
--SELECT all records where the neighbourhood is Midtown, Downtown or Chinatown
SELECT * FROM nomnom
WHERE NEIGHBOURHOOD IN ('Midtown', 'Downtown', 'Chinatown');
-- SELECT the top 4 records ordered by review rating in descending order
SELECT * FROM nomnom ORDER BY REVIEW DESC LIMIT 4;


