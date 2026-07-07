-- Query 1: Base Data Check (Total Customers Verification)
SELECT COUNT(*) AS Total_Subscribers 
FROM telecom_db.`telco-customer-churn`;

-- Query 2: Core Churn Breakdown (Overall Churn Rate %)
SELECT 
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Count,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END) / COUNT(*) * 100, 2) AS Churn_Rate_Percentage
FROM telecom_db.`telco-customer-churn`;

-- Query 3: Target Actionable List (VIP At Risk Pipeline)
SELECT 
    customerID, 
    tenure, 
    Contract,
    MonthlyCharges
FROM telecom_db.`telco-customer-churn`
WHERE Churn = 'Yes' 
  AND MonthlyCharges > 80 
  AND tenure > 24;
