CREATE DATABASE CapstoneProject;
USE CapstoneProject;
-- Total number of customers
SELECT COUNT(*) AS total_customers FROM customer_churn;

-- customers have churned vs. not churned
SELECT Exited, COUNT(*) FROM customer_churn GROUP BY Exited;

-- average credit score of all customers
SELECT AVG(CreditScore) FROM customer_churn;

-- Number of customers from each country (Geography)
SELECT Geography, COUNT(*) FROM customer_churn GROUP BY Geography;

-- Number of male vs. female customers
SELECT Gender, COUNT(*) FROM customer_churn GROUP BY Gender;

-- Customers have zero account balance
SELECT COUNT(*) FROM customer_churn WHERE Balance = 0;

-- Average balance of customers who have churned
SELECT AVG(Balance) FROM customer_churn WHERE Exited = 1;

-- Country has the highest churn rate
SELECT Geography, AVG(Exited) as churn_rate 
FROM customer_churn 
GROUP BY Geography 
ORDER BY churn_rate DESC LIMIT 1;

-- Average tenure of customers who have not churned
SELECT AVG(Tenure) FROM customer_churn WHERE Exited = 0;

-- Top 5 customers with the highest estimated salary who churned
SELECT Surname, EstimatedSalary FROM customer_churn 
WHERE Exited = 1 ORDER BY EstimatedSalary DESC LIMIT 5;

-- Active members have more than 2 products
SELECT COUNT(*) FROM customer_churn 
WHERE IsActiveMember = 1 AND NumOfProducts > 2;

-- Compare the average balance between active and inactive customers
SELECT IsActiveMember, AVG(Balance) FROM customer_churn GROUP BY IsActiveMember;

-- Average estimated salary per gender
SELECT Gender, AVG(EstimatedSalary) FROM customer_churn GROUP BY Gender;

-- Count of churned customers per tenure year.
SELECT Tenure, COUNT(*) FROM customer_churn WHERE Exited = 1 GROUP BY Tenure;

-- Churn rate for each product 
    SELECT NumOfProducts, AVG(Exited) FROM customer_churn GROUP BY NumOfProducts;

-- Churn rate segmented by age groups 
SELECT CASE 
    WHEN Age <= 30 THEN '18-30' 
    WHEN Age <= 45 THEN '31-45' 
    WHEN Age <= 60 THEN '46-60' 
    ELSE '60+' END AS AgeGroup, 
AVG(Exited) FROM customer_churn GROUP BY AgeGroup;

-- Combinations of Geography and Gender have the highest churn rate
SELECT Geography, Gender, AVG(Exited) as churn_rate 
FROM customer_churn GROUP BY Geography, Gender ORDER BY churn_rate DESC;

-- Average credit score and balance for churned customers per country
SELECT Geography, AVG(CreditScore), AVG(Balance) FROM customer_churn 
WHERE Exited = 1 GROUP BY Geography;

-- 10 most at-risk customer profiles based on high balance and churned
SELECT Surname, Balance, Geography FROM customer_churn 
WHERE Exited = 1 ORDER BY Balance DESC LIMIT 10;

-- percentage of customers with no credit card have churned
SELECT (SUM(Exited)/COUNT(*))*100 as percentage FROM customer_churn WHERE HasCrCard = 0;

-- Customers have a balance higher than the average balance of all churned customers
SELECT COUNT(*) FROM customer_churn WHERE Balance > (SELECT AVG(Balance) FROM customer_churn WHERE Exited = 1);

-- Countries have a churn rate higher than the overall churn rate
SELECT Geography, AVG(Exited) as churn_rate FROM customer_churn 
GROUP BY Geography HAVING churn_rate > (SELECT AVG(Exited) FROM customer_churn);