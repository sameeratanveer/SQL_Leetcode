/* LeetCode 595: Big Countries
Question: 
A country is considered big if: -- 
1. Its area is at least 3,000,000 square kilometers, OR 
2. Its population is at least 25,000,000.

Write a solution to find the name, population, and area of these countries.

Table: World 
Columns: 
name : Name of the country (Primary Key) 
continent : Continent to which the country belongs 
area : Total land area in square kilometers 
population : Total population of the country 
gdp : Gross Domestic Product

*/

SELECT name, population, area 
FROM World 
WHERE area >= 3000000 -- Includes countries with an area of at least 3 million 
OR population >= 25000000; -- Includes countries with a population of at least 25 million
