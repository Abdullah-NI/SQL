CREATE DATABASE IF NOT EXISTS 03instagram;

USE 03instagram;

CREATE TABLE user (
	 id INT,                    -- id INT PRIMARY KEY,  ya niche jakar bnay
    age INT,
    name VARCHAR(30) NOT NULL,
    email VARCHAR(50) UNIQUE,
    followers int DEFAULT 0,
    following int,
    
    CONSTRAINT 	age_check CHECK (age>=13),
    PRIMARY KEY (id)
);

-- insert into table
INSERT INTO user
(id,age,name,email,followers,following)
VALUES
(1,14, "adam","adam@yahoo.in",123,145),
(2,16, "bob","bob@yahoo.in",678,324),
(3,15, "casy","casy@gmail.com",564,456),
(4,17, "donald","donald.com.in",234,654);


-- INSERT INTO user 
-- (id,age,name,email)
-- VALUES
-- (2,45,"random"); not wokr bdcause duplicate key
-- (2,45);  chuki ham name ko null nhi rakh sakte haiiske kiye ham uper se name ko bhi hata dege
-- (10,45,"randon","bob@yahoo.in"); dublicate email 
-- (10,10,"randon","random@yahoo.in"); -- age less then 13

INSERT INTO user
(id,age,name,email,followers,following)
VALUES
(5,14, "eve","eve@yahoo.in",563,345),
(6,16, "farha","farha@yahoo.in",10000,786);
-- (7,17, "etc","etc@yahoo.in",10000,786);


--  select command to see tabel content
SELECT id,name,email FROM user; -- to see spacific things
SELECT * FROM user;  -- to see all data
SELECT DISTINCT age FROM user;


--  where clause
SELECT * FROM user
WHERE followers>=200;

SELECT name,age FROM user
WHERE age<=16;

SELECT age,name FROM user
WHERE age<=16;

--  operator in where
--  1) arithmatic oprator
SELECT age,name FROM user
WHERE age+1=18;

-- 2)logical operator
SELECT age,name,followers FROM user
WHERE age>15 AND followers>200;

SELECT age,name,followers FROM user
WHERE age>15 OR followers>200;

SELECT age,name,followers FROM user
WHERE age BETWEEN 15 AND 17;

SELECT name,followers,email FROM user
WHERE email IN ("bob@yahoo.in","donald.com.in","abc@gmail.com");

SELECT name,age,followers,email FROM user
WHERE age IN (14,16);

SELECT name,age,followers,email FROM user
WHERE age NOT IN (14,16);

--  limit clause
SELECT name,age,followers,email FROM user
limit 3;

SELECT name,age,followers,email FROM user
WHERE age>=15
limit 3;

--  order clause
SELECT name,age,followers FROM user
ORDER BY followers ASC ;  -- BY default sorting asscending order me hoti hai

SELECT name,age,followers FROM user
ORDER BY followers DESC ;   -- descending



--  Aggregate fuction
SELECT max(followers)
FROM user;

SELECT count(age)
FROM user;

SELECT count(age)
FROM user
WHERE age=14;

SELECT min(age)
FROM user;

SELECT avg(age)
FROM user;

SELECT sum(followers)
FROM user;



--  group by clauuse
SELECT age,count(id)
FROM user
GROUP BY age;

SELECT age,max(followers)
FROM user
GROUP BY age;

-- SELECT name,age,max(followers)  yha name nhi likh sakte hai chuki hamne ise group by me nhi likha hai
-- FROM user
-- GROUP BY age;




--  having caluse 
SELECT age,max(followers)
FROM user
GROUP BY age
HAVING max(followers)>300;


--  genral order
SELECT age,max(followers)
FROM user
GROUP BY age
HAVING max(followers)>300
ORDER BY age DESC;




--  update commend work to update rows data

SET SQL_SAFE_UPDATES=0;

UPDATE user
SET followers=600
WHERE age=16;

SELECT * FROM user;




--  delet query use to delet rows

DELETE FROM user
WHERE age=17;

-- DELETE FROM user   these are not delet
-- WHERE age=16;







--  alter table
--  1)add column
ALTER TABLE user
ADD COLUMN city VARCHAR(25) DEFAULT "Delhi";

SELECT * FROM user;


--  2)drop column
ALTER TABLE user
DROP COLUMN age;


--  3)rename tabel name
ALTER TABLE user
RENAME TO instaUser;

SELECT * FROM instaUser;

ALTER TABLE instaUser
RENAME TO user;


--  rename column name
ALTER TABLE user
CHANGE COLUMN followers subs Int DEFAULT 0;
SELECT * FROM user;

ALTER TABLE user
MODIFY subs INT DEFAULT 5;

INSERT INTO user
(id,name,email,following)
VALUES
(7, "RR","RR@yahoo.in",345);






-- TRUCATE TABLE
TRUNCATE TABLE user;

DROP TABLE posts;

TRUNCATE TABLE user;

SELECT * FROM user;

DROP TABLE user;


CREATE TABLE posts(
	id INT PRIMARY KEY,
    content VARCHAR(100),
    user_id INT,
    FOREIGN KEY (user_id) REFERENCES user(id)
);

INSERT INTO posts
(id,content,user_id)
VALUES
(101,"Hellow world",1),
(102,"woooooooo",2),
(103,"by by",1);
SELECT * FROM posts;