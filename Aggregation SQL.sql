USE world_dup;
CREATE TABLE Country (
    Code CHAR(3) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Continent VARCHAR(50),
    Region VARCHAR(50),
    SurfaceArea FLOAT,
    IndepYear INT,
    Population INT,
    LifeExpectancy FLOAT,
    GNP FLOAT,
    GovernmentForm VARCHAR(50),
    HeadOfState VARCHAR(50),
    Capital INT
);

CREATE TABLE City (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    CountryCode CHAR(3),
    District VARCHAR(100),
    Population INT,
    FOREIGN KEY (CountryCode) REFERENCES Country(Code)
);

CREATE TABLE CountryLanguage (
    CountryCode CHAR(3),
    Language VARCHAR(50),
    IsOfficial CHAR(1),
    Percentage FLOAT,
    PRIMARY KEY (CountryCode, Language),
    FOREIGN KEY (CountryCode) REFERENCES Country(Code)
);

## Q1. Count how many cities are there in each country

SELECT c.Name AS Country, COUNT(ci.ID) AS Total_Cities
FROM Country c
JOIN City ci ON c.Code = ci.CountryCode
GROUP BY c.Name;

## Q2. Display all continents having more than 30 countries

SELECT Continent, COUNT(*) AS Total_Countries
FROM Country
GROUP BY Continent
HAVING COUNT(*) > 30;

## Q3. List regions whose total population exceeds 200 million

SELECT Region, SUM(Population) AS Total_Population
FROM Country
GROUP BY Region
HAVING SUM(Population) > 200000000;

## Q4. Find the top 5 continents by average GNP per country

SELECT Continent, AVG(GNP) AS Avg_GNP
FROM Country
GROUP BY Continent
ORDER BY Avg_GNP DESC
LIMIT 5;

## Q5. Find the total number of official languages spoken in each continent

SELECT c.Continent, COUNT(cl.Language) AS Official_Languages
FROM Country c
JOIN CountryLanguage cl ON c.Code = cl.CountryCode
WHERE cl.IsOfficial = 'T'
GROUP BY c.Continent;

## Q6. Find the maximum and minimum GNP for each continent

SELECT Continent,
       MAX(GNP) AS Max_GNP,
       MIN(GNP) AS Min_GNP
FROM Country
GROUP BY Continent;

## Q7. Find the country with the highest average city population

SELECT c.Name AS Country, AVG(ci.Population) AS Avg_City_Population
FROM Country c
JOIN City ci ON c.Code = ci.CountryCode
GROUP BY c.Name
ORDER BY Avg_City_Population DESC
LIMIT 1;

## Q8. List continents where the average city population is greater than 200,000

SELECT c.Continent, AVG(ci.Population) AS Avg_City_Population
FROM Country c
JOIN City ci ON c.Code = ci.CountryCode
GROUP BY c.Continent
HAVING AVG(ci.Population) > 200000;

## Q9. Find total population and average life expectancy for each continent (ordered by life expectancy DESC)

SELECT Continent,
       SUM(Population) AS Total_Population,
       AVG(LifeExpectancy) AS Avg_Life_Expectancy
FROM Country
GROUP BY Continent
ORDER BY Avg_Life_Expectancy DESC;

## Q10. Top 3 continents with highest average life expectancy (population > 200 million)

SELECT Continent,
       AVG(LifeExpectancy) AS Avg_Life_Expectancy,
       SUM(Population) AS Total_Population
FROM Country
GROUP BY Continent
HAVING SUM(Population) > 200000000
ORDER BY Avg_Life_Expectancy DESC
LIMIT 3;