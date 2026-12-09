CREATE OR REPLACE VIEW vw_somlink_churn_master AS
SELECT 
    c.Customer_ID,
    c.Customer_Name,
    c.Gender,
    c.Age,
    c.Region,
    c.City,
    p.Plan_Name,
    p.Subscription_Type,
    p.Monthly_Charges,
    p.Contract_Type,
    s.Subscription_ID,
    s.Start_Date,
    s.End_Date,
    s.Status AS Churn_Status,
    COALESCE(t_summary.Total_Tickets, 0) AS Total_Tickets,
    ROUND(t_summary.Avg_Satisfaction, 2) AS Avg_Satisfaction,
    COALESCE(pay_summary.Total_Paid_USD, 0) AS Total_Paid_USD,
    COALESCE(pay_summary.Late_Or_Failed_Count, 0) AS Late_Or_Failed_Count
FROM Customers c
JOIN Subscriptions s ON c.Customer_ID = s.Customer_ID
JOIN Plans p ON s.Plan_ID = p.Plan_ID
LEFT JOIN (
    SELECT 
        Customer_ID, 
        COUNT(Ticket_ID) AS Total_Tickets, 
        AVG(Satisfaction_Score) AS Avg_Satisfaction
    FROM Support_Tickets
    GROUP BY Customer_ID
) t_summary ON c.Customer_ID = t_summary.Customer_ID
LEFT JOIN (
    SELECT 
        Subscription_ID,
        SUM(CASE WHEN Payment_Status = 'Paid' THEN Amount ELSE 0 END) AS Total_Paid_USD,
        SUM(CASE WHEN Payment_Status IN ('Late', 'Failed') THEN 1 ELSE 0 END) AS Late_Or_Failed_Count
    FROM Payments
    GROUP BY Subscription_ID
) pay_summary ON s.Subscription_ID = pay_summary.Subscription_ID;
SELECT * FROM vw_somlink_churn_master LIMIT 10;
SELECT * FROM vw_somlink_churn_master;

