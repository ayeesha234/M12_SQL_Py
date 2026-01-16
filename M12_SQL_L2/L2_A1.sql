-- Delete old table if it exists
DROP TABLE IF EXISTS STUDENT;

-- Create the STUDENT table
CREATE TABLE STUDENT (
    ROLL_NO TEXT PRIMARY KEY,
    NAME TEXT NOT NULL,
    ADDRESS TEXT,
    PHONE TEXT,
    AGE INTEGER
);

-- Insert records into STUDENT table
INSERT INTO STUDENT (ROLL_NO, NAME, ADDRESS, PHONE, AGE) VALUES
('1', 'RAM', 'DELHI', '****', 18),
('2', 'RAMESH', 'GURGAON', '****', 18),
('3', 'SUJIT', 'ROHTAK', '****', 20),
('4', 'SURESH', 'DELHI', '****', 18),
('5', 'AMAN', 'ROHTAK', '****', 20),
('6', 'HARSH', 'GURGAON', '*****', 18);

-- Display all records
SELECT * FROM STUDENT;

-- Students aged 18 and living in Delhi
SELECT * FROM STUDENT
WHERE AGE = 18 AND ADDRESS = 'DELHI';

-- Students aged 18 and named RAM
SELECT * FROM STUDENT
WHERE AGE = 18 AND NAME = 'RAM';

-- Students named RAM or SUJIT
SELECT * FROM STUDENT
WHERE NAME = 'RAM' OR NAME = 'SUJIT';

-- Students named RAM or aged 20
SELECT * FROM STUDENT
WHERE NAME = 'RAM' OR AGE = 20;

-- Students aged 18 and named RAM or RAMESH
SELECT * FROM STUDENT
WHERE AGE = 18 AND (NAME = 'RAM' OR NAME = 'RAMESH');
