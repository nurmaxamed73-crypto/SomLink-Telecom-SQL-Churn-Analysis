-- Su'aasha 1: Waa maxay tirada guud ee macaamiisha, heerka ka-tagista (Churn Rate %), iyo dakhliga bishii ee lumay?
SELECT 
    s.Status,
    COUNT(s.Subscription_ID) AS Total_Customers,
    ROUND(COUNT(s.Subscription_ID) * 100.0 / (SELECT COUNT(*) FROM Subscriptions), 2) AS Percentage,
    SUM(p.Monthly_Charges) AS Monthly_Revenue_USD
FROM Subscriptions s
JOIN Plans p ON s.Plan_ID = p.Plan_ID
GROUP BY s.Status;
-- Su'aasha 2: Qorsheehee iyo noocee qandaraas ah ayaa leh heerka ka-tagista (Churn Rate %) ugu sarreeya?
SELECT 
    p.Plan_Name,
    p.Contract_Type,
    COUNT(s.Subscription_ID) AS Total_Customers,
    SUM(CASE WHEN s.Status = 'Churned' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(SUM(CASE WHEN s.Status = 'Churned' THEN 1 ELSE 0 END) * 100.0 / COUNT(s.Subscription_ID), 2) AS Churn_Rate_Pct
FROM Subscriptions s
JOIN Plans p ON s.Plan_ID = p.Plan_ID
GROUP BY p.Plan_Name, p.Contract_Type
ORDER BY Churn_Rate_Pct DESC;
-- Su'aasha 3: Waa maxay xiriirka ka dhexeeya cabashooyinka macaamiisha, qanacsanaanta, iyo ka-tagista (Churn)?
SELECT 
    s.Status AS Customer_Status,
    COUNT(DISTINCT s.Customer_ID) AS Total_Customers,
    COUNT(t.Ticket_ID) AS Total_Tickets,
    ROUND(COUNT(t.Ticket_ID) * 1.0 / COUNT(DISTINCT s.Customer_ID), 2) AS Avg_Tickets_Per_Customer,
    ROUND(AVG(t.Satisfaction_Score), 2) AS Avg_Satisfaction_Score
FROM Subscriptions s
LEFT JOIN Support_Tickets t ON s.Customer_ID = t.Customer_ID
GROUP BY s.Status;
-- Su'aasha 4: Magaalooyinkee ugu dakhli badan, magaaladeese ugu ka-tagis badan (Churn Rate %)?
SELECT 
    c.Region,
    c.City,
    COUNT(s.Subscription_ID) AS Total_Customers,
    SUM(CASE WHEN s.Status = 'Churned' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(SUM(CASE WHEN s.Status = 'Churned' THEN 1 ELSE 0 END) * 100.0 / COUNT(s.Subscription_ID), 2) AS Churn_Rate_Pct,
    SUM(CASE WHEN s.Status = 'Active' THEN p.Monthly_Charges ELSE 0 END) AS Active_Monthly_Revenue
FROM Customers c
JOIN Subscriptions s ON c.Customer_ID = s.Customer_ID
JOIN Plans p ON s.Plan_ID = p.Plan_ID
GROUP BY c.Region, c.City
ORDER BY Active_Monthly_Revenue DESC;
-- Su'aasha 5: Xaaladda lacag-bixinta (Paid, Late, Failed) sidee bay u saamaysaa ka-tagista (Churn)?
SELECT 
    pay.Payment_Status,
    pay.Payment_Method,
    COUNT(pay.Payment_ID) AS Total_Transactions,
    SUM(pay.Amount) AS Total_Amount_USD,
    ROUND(SUM(CASE WHEN s.Status = 'Churned' THEN 1 ELSE 0 END) * 100.0 / COUNT(pay.Payment_ID), 2) AS Churned_Customer_Pct
FROM Payments pay
JOIN Subscriptions s ON pay.Subscription_ID = s.Subscription_ID
GROUP BY pay.Payment_Status, pay.Payment_Method
ORDER BY pay.Payment_Status, Total_Amount_USD DESC;
