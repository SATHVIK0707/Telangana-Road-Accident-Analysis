CREATE DATABASE telangana_road_safety;

USE telangana_road_safety;


SELECT DATABASE();


USE telangana_road_safety;

CREATE TABLE annual_accidents (
    Year INT PRIMARY KEY,
    Accidents INT,
    Fatalities INT,
    Injuries INT,
    Fatality_Rate DECIMAL(6,2),
    Injury_Rate DECIMAL(6,2),
    Accident_Growth DECIMAL(6,2)
);

DESCRIBE annual_accidents;


USE telangana_road_safety;

SELECT *
FROM annual_accidents
ORDER BY Year;

SELECT COUNT(*) AS Total_Records
FROM annual_accidents;


SELECT
    Year,
    Accidents
FROM annual_accidents
ORDER BY Accidents DESC
LIMIT 1;


SELECT
    Year,
    Fatalities
FROM annual_accidents
ORDER BY Fatalities DESC
LIMIT 1;

SELECT
    Year,
    Accidents
FROM annual_accidents
ORDER BY Accidents ASC
LIMIT 1;


SELECT
    Year,
    Fatalities
FROM annual_accidents
ORDER BY Fatalities ASC
LIMIT 1;

SELECT
    ROUND(AVG(Accidents), 2) AS Average_Accidents
FROM annual_accidents;


SELECT
    ROUND(AVG(Fatalities), 2) AS Average_Fatalities
FROM annual_accidents;

SELECT
    SUM(Accidents) AS Total_Accidents,
    SUM(Fatalities) AS Total_Fatalities,
    SUM(Injuries) AS Total_Injuries
FROM annual_accidents;

SELECT
    Year,
    Accidents,
    Accident_Growth,
    CASE
        WHEN Accident_Growth > 0 THEN 'Increased'
        WHEN Accident_Growth < 0 THEN 'Decreased'
        ELSE 'No Previous Year'
    END AS Growth_Status
FROM annual_accidents
ORDER BY Year;


SELECT
    Year,
    Accidents,
    Fatalities,
    ROUND(
        (Fatalities / Accidents) * 100,
        2
    ) AS Fatalities_Per_100_Accidents
FROM annual_accidents
ORDER BY Fatalities_Per_100_Accidents DESC;


SELECT
    Year,
    Accidents,
    Fatalities,
    Injuries
FROM annual_accidents
ORDER BY Accidents DESC
LIMIT 5;

SELECT
    Year,
    Accidents,
    Injuries,
    ROUND(
        (Injuries / Accidents) * 100,
        2
    ) AS Injuries_Per_100_Accidents
FROM annual_accidents
ORDER BY Injuries_Per_100_Accidents DESC;


SELECT
    Year,
    Accidents
FROM annual_accidents
WHERE Accidents > (
    SELECT AVG(Accidents)
    FROM annual_accidents
)
ORDER BY Accidents DESC;


SELECT
    Year,
    Fatalities
FROM annual_accidents
WHERE Fatalities > (
    SELECT AVG(Fatalities)
    FROM annual_accidents
)
ORDER BY Fatalities DESC;


SELECT
    Year,
    Accidents,
    CASE
        WHEN Accidents >= 24000 THEN 'Very High'
        WHEN Accidents >= 22000 THEN 'High'
        WHEN Accidents >= 20000 THEN 'Medium'
        ELSE 'Low'
    END AS Accident_Category
FROM annual_accidents
ORDER BY Accidents DESC;


SELECT
    Accident_Category,
    COUNT(*) AS Number_of_Years
FROM (
    SELECT
        Year,
        CASE
            WHEN Accidents >= 24000 THEN 'Very High'
            WHEN Accidents >= 22000 THEN 'High'
            WHEN Accidents >= 20000 THEN 'Medium'
            ELSE 'Low'
        END AS Accident_Category
    FROM annual_accidents
) AS categorized_data
GROUP BY Accident_Category
ORDER BY Number_of_Years DESC;


SELECT
    Year,
    Accidents,
    LAG(Accidents) OVER (ORDER BY Year) AS Previous_Year_Accidents,
    Accidents - LAG(Accidents) OVER (ORDER BY Year)
        AS Accident_Difference
FROM annual_accidents
ORDER BY Year;


SELECT
    Year,
    Accidents,
    LAG(Accidents) OVER (ORDER BY Year) AS Previous_Year,
    ROUND(
        (
            (Accidents - LAG(Accidents) OVER (ORDER BY Year))
            / LAG(Accidents) OVER (ORDER BY Year)
        ) * 100,
        2
    ) AS YoY_Growth_Percentage
FROM annual_accidents
ORDER BY Year;

SELECT
    Year,
    Fatalities,
    RANK() OVER (
        ORDER BY Fatalities DESC
    ) AS Fatality_Rank
FROM annual_accidents;

SELECT
    Year,
    Fatalities,

    RANK() OVER (
        ORDER BY Fatalities DESC
    ) AS Rank_Value,

    DENSE_RANK() OVER (
        ORDER BY Fatalities DESC
    ) AS Dense_Rank_Value,

    ROW_NUMBER() OVER (
        ORDER BY Fatalities DESC
    ) AS Row_Number_Value

FROM annual_accidents;

SELECT
    Year,
    Accidents,

    SUM(Accidents) OVER (
        ORDER BY Year
    ) AS Cumulative_Accidents

FROM annual_accidents
ORDER BY Year;

SELECT
    Year,
    Fatalities,
    SUM(Fatalities) OVER (
        ORDER BY Year
    ) AS Cumulative_Fatalities
FROM annual_accidents
ORDER BY Year;

SELECT
    Year,
    Fatalities,
    ROUND(
        Fatalities * 100.0 /
        SUM(Fatalities) OVER (),
        2
    ) AS Fatality_Contribution_Percentage
FROM annual_accidents
ORDER BY Fatality_Contribution_Percentage DESC;

SELECT
    Year,
    Accidents,
    ROUND(
        AVG(Accidents) OVER (
            ORDER BY Year
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ),
        2
    ) AS Three_Year_Moving_Average
FROM annual_accidents
ORDER BY Year;

WITH accident_trends AS (
    SELECT
        Year,
        Accidents,
        AVG(Accidents) OVER (
            ORDER BY Year
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ) AS Moving_Average
    FROM annual_accidents
)

SELECT
    Year,
    Accidents,
    ROUND(Moving_Average, 2) AS Moving_Average,
    CASE
        WHEN Accidents > Moving_Average THEN 'Above Average'
        WHEN Accidents < Moving_Average THEN 'Below Average'
        ELSE 'Equal'
    END AS Trend_Status
FROM accident_trends
ORDER BY Year;


WITH accident_trends AS (
    SELECT
        Year,
        Accidents,
        AVG(Accidents) OVER (
            ORDER BY Year
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ) AS Moving_Average
    FROM annual_accidents
),

classified_trends AS (
    SELECT
        Year,
        CASE
            WHEN Accidents > Moving_Average
                THEN 'Above Average'
            WHEN Accidents < Moving_Average
                THEN 'Below Average'
            ELSE 'Equal'
        END AS Trend_Status
    FROM accident_trends
)

SELECT
    Trend_Status,
    COUNT(*) AS Number_of_Years
FROM classified_trends
GROUP BY Trend_Status
ORDER BY Number_of_Years DESC;


WITH yearly_comparison AS (
    SELECT
        Year,
        Accidents,
        Fatalities,

        LAG(Accidents) OVER (
            ORDER BY Year
        ) AS Previous_Year_Accidents,

        LAG(Fatalities) OVER (
            ORDER BY Year
        ) AS Previous_Year_Fatalities

    FROM annual_accidents
)

SELECT
    Year,
    Accidents,
    Fatalities,
    Previous_Year_Accidents,
    Previous_Year_Fatalities

FROM yearly_comparison

WHERE Accidents > Previous_Year_Accidents
  AND Fatalities < Previous_Year_Fatalities;

WITH yearly_comparison AS (
    SELECT
        Year,
        Accidents,
        Fatalities,

        LAG(Accidents) OVER (
            ORDER BY Year
        ) AS Previous_Year_Accidents,

        LAG(Fatalities) OVER (
            ORDER BY Year
        ) AS Previous_Year_Fatalities

    FROM annual_accidents
)

SELECT
    Year,
    Accidents,
    Fatalities,
    Previous_Year_Accidents,
    Previous_Year_Fatalities
FROM yearly_comparison
WHERE Accidents > Previous_Year_Accidents
  AND Fatalities > Previous_Year_Fatalities;

  SELECT
    Year,
    Fatalities,

    LAG(Fatalities) OVER (
        ORDER BY Year
    ) AS Previous_Year_Fatalities,

    ROUND(
        (
            Fatalities - LAG(Fatalities) OVER (
                ORDER BY Year
            )
        ) * 100.0 /
        LAG(Fatalities) OVER (
            ORDER BY Year
        ),
        2
    ) AS Fatality_Growth_Percentage

FROM annual_accidents
ORDER BY Year;


WITH fatality_growth AS (
    SELECT
        Year,
        Fatalities,
        ROUND(
            (
                Fatalities - LAG(Fatalities) OVER (ORDER BY Year)
            ) * 100.0 /
            LAG(Fatalities) OVER (ORDER BY Year),
            2
        ) AS Growth_Percentage
    FROM annual_accidents
)

SELECT
    Year,
    Fatalities,
    Growth_Percentage,
    DENSE_RANK() OVER (
        ORDER BY Growth_Percentage DESC
    ) AS Growth_Rank
FROM fatality_growth
WHERE Growth_Percentage IS NOT NULL
ORDER BY Growth_Rank;


WITH yearly_growth AS (
    SELECT
        Year,
        Accidents,
        Fatalities,

        LAG(Accidents) OVER (
            ORDER BY Year
        ) AS Previous_Accidents,

        LAG(Fatalities) OVER (
            ORDER BY Year
        ) AS Previous_Fatalities

    FROM annual_accidents
)

SELECT
    Year,

    ROUND(
        (Accidents - Previous_Accidents)
        * 100.0 / Previous_Accidents,
        2
    ) AS Accident_Growth_Percentage,

    ROUND(
        (Fatalities - Previous_Fatalities)
        * 100.0 / Previous_Fatalities,
        2
    ) AS Fatality_Growth_Percentage

FROM yearly_growth
ORDER BY Year;


WITH yearly_growth AS (
    SELECT
        Year,
        Accidents,
        Fatalities,

        LAG(Accidents) OVER (
            ORDER BY Year
        ) AS Previous_Accidents,

        LAG(Fatalities) OVER (
            ORDER BY Year
        ) AS Previous_Fatalities

    FROM annual_accidents
),

growth_comparison AS (
    SELECT
        Year,

        CASE
            WHEN Accidents > Previous_Accidents THEN 'Increased'
            WHEN Accidents < Previous_Accidents THEN 'Decreased'
            ELSE 'No Change'
        END AS Accident_Trend,

        CASE
            WHEN Fatalities > Previous_Fatalities THEN 'Increased'
            WHEN Fatalities < Previous_Fatalities THEN 'Decreased'
            ELSE 'No Change'
        END AS Fatality_Trend

    FROM yearly_growth
)

SELECT
    Year,
    Accident_Trend,
    Fatality_Trend,

    CASE
        WHEN Accident_Trend = 'Increased'
         AND Fatality_Trend = 'Increased'
            THEN 'Both Increased'

        WHEN Accident_Trend = 'Decreased'
         AND Fatality_Trend = 'Decreased'
            THEN 'Both Decreased'

        WHEN Accident_Trend = 'Increased'
         AND Fatality_Trend = 'Decreased'
            THEN 'Accidents Increased, Fatalities Decreased'

        WHEN Accident_Trend = 'Decreased'
         AND Fatality_Trend = 'Increased'
            THEN 'Accidents Decreased, Fatalities Increased'

        ELSE 'No Change'
    END AS Trend_Category

FROM growth_comparison
WHERE Year > 2014
ORDER BY Year;


SELECT
    Year,
    Accidents,
    Fatalities,

    ROUND(
        Fatalities * 100.0 / Accidents,
        2
    ) AS Fatalities_Per_100_Accidents,

    CASE
        WHEN Fatalities * 100.0 / Accidents >= 35
            THEN 'High'
        WHEN Fatalities * 100.0 / Accidents >= 30
            THEN 'Medium'
        ELSE 'Low'
    END AS Severity_Category

FROM annual_accidents
ORDER BY Year;


WITH severity_analysis AS (
    SELECT
        Year,
        CASE
            WHEN Fatalities * 100.0 / Accidents >= 35
                THEN 'High'
            WHEN Fatalities * 100.0 / Accidents >= 30
                THEN 'Medium'
            ELSE 'Low'
        END AS Severity_Category
    FROM annual_accidents
)

SELECT
    Severity_Category,
    COUNT(*) AS Number_of_Years
FROM severity_analysis
GROUP BY Severity_Category
ORDER BY Number_of_Years DESC;


CREATE VIEW annual_accident_analysis AS
SELECT
    Year,
    Accidents,
    Fatalities,
    Injuries,
    Fatality_Rate,
    Injury_Rate,
    Accident_Growth
FROM annual_accidents;


SELECT *
FROM annual_accident_analysis
ORDER BY Year;


CREATE VIEW vw_annual_accident_analysis AS
SELECT
    Year,
    Accidents,
    Fatalities,
    Injuries,
    Fatality_Rate,
    Injury_Rate,
    Accident_Growth
FROM annual_accidents;


SELECT *
FROM vw_annual_accident_analysis;

```text