INSERT INTO Plans (Plan_ID, Plan_Name, Subscription_Type, Monthly_Charges, Contract_Type)
VALUES 
    (1, 'SomLink Basic Prepaid', 'Prepaid', 10.00, 'Month-to-Month'),
    (2, 'SomLink Plus Mobile', 'Postpaid', 25.00, 'One Year'),
    (3, 'SomLink Unlimited Pro', 'Postpaid', 45.00, 'Two Year'),
    (4, 'SomLink Fiber Home 50Mbps', 'Fiber', 35.00, 'One Year'),
    (5, 'SomLink Fiber Ultra 100Mbps', 'Fiber', 60.00, 'Two Year');
SELECT * FROM Plans;
INSERT INTO Customers (Customer_ID, Customer_Name, Gender, Age, Region, City)
WITH RECURSIVE numbers AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM numbers WHERE n < 1000
)
SELECT 
    n AS Customer_ID,
    CONCAT(
        ELT(1 + FLOOR(RAND() * 10), 'Ahmed', 'Mohamed', 'Abdi', 'Hassan', 'Ali', 'Fatima', 'Amina', 'Halima', 'Sahra', 'Khadija'),
        ' ',
        ELT(1 + FLOOR(RAND() * 10), 'Farah', 'Warsame', 'Gelle', 'Nur', 'Osman', 'Ibrahim', 'Ismail', 'Yusuf', 'Dualeh', 'Barre')
    ) AS Customer_Name,
    ELT(1 + FLOOR(RAND() * 2), 'Male', 'Female') AS Gender,
    18 + FLOOR(RAND() * 52) AS Age,
    CASE city_idx
        WHEN 1 THEN 'Bari'
        WHEN 2 THEN 'Banadir'
        WHEN 3 THEN 'Maroodi Jeex'
        WHEN 4 THEN 'Nugal'
        WHEN 5 THEN 'Lower Juba'
        WHEN 6 THEN 'Bay'
        WHEN 7 THEN 'Mudug'
        ELSE 'Hiran'
    END AS Region,
    CASE city_idx
        WHEN 1 THEN 'Bosaso'
        WHEN 2 THEN 'Mogadishu'
        WHEN 3 THEN 'Hargeisa'
        WHEN 4 THEN 'Garowe'
        WHEN 5 THEN 'Kismayo'
        WHEN 6 THEN 'Baidoa'
        WHEN 7 THEN 'Galkayo'
        ELSE 'Beledweyne'
    END AS City
FROM (
    SELECT n, 1 + FLOOR(RAND() * 8) AS city_idx
    FROM numbers
) AS gen;
SELECT * FROM Customers LIMIT 10;
INSERT INTO Subscriptions (Customer_ID, Plan_ID, Start_Date, End_Date, Status)
SELECT 
    Customer_ID,
    plan_id,
    start_date,
    CASE 
        WHEN status_val = 'Churned' THEN DATE_ADD(start_date, INTERVAL (30 + FLOOR(RAND() * 300)) DAY)
        ELSE NULL
    END AS End_Date,
    status_val AS Status
FROM (
    SELECT 
        Customer_ID,
        plan_id,
        start_date,
        CASE 
            WHEN plan_id = 1 AND RAND() < 0.45 THEN 'Churned'
            WHEN plan_id > 1 AND RAND() < 0.15 THEN 'Churned'
            ELSE 'Active'
        END AS status_val
    FROM (
        SELECT 
            Customer_ID,
            1 + FLOOR(RAND() * 5) AS plan_id,
            DATE_SUB('2026-12-01', INTERVAL (30 + FLOOR(RAND() * 700)) DAY) AS start_date
        FROM Customers
    ) AS step1
) AS step2;
SELECT Status, COUNT(*) AS Total FROM Subscriptions GROUP BY Status;
INSERT INTO Payments (Subscription_ID, Payment_Date, Amount, Payment_Method, Payment_Status)
SELECT 
    s.Subscription_ID,
    DATE_ADD(s.Start_Date, INTERVAL (m.n * 30) DAY) AS Payment_Date,
    p.Monthly_Charges AS Amount,
    ELT(1 + FLOOR(RAND() * 4), 'Zaad', 'EVC Plus', 'Sahal', 'Bank Transfer') AS Payment_Method,
    CASE 
        WHEN s.Status = 'Churned' AND RAND() < 0.40 THEN ELT(1 + FLOOR(RAND() * 2), 'Late', 'Failed')
        WHEN s.Status = 'Active' AND RAND() < 0.08 THEN 'Late'
        ELSE 'Paid'
    END AS Payment_Status
FROM Subscriptions s
JOIN Plans p ON s.Plan_ID = p.Plan_ID
CROSS JOIN (
    SELECT 0 AS n UNION ALL SELECT 1 UNION ALL SELECT 2
) m;
SELECT Payment_Status, COUNT(*) AS Total FROM Payments GROUP BY Payment_Status;
INSERT INTO Support_Tickets (Customer_ID, Issue_Category, Created_Date, Resolved_Date, Status, Satisfaction_Score)
SELECT 
    s.Customer_ID,
    ELT(1 + FLOOR(RAND() * 4), 'Network Issue', 'Slow Internet', 'Billing', 'SIM Replacement') AS Issue_Category,
    DATE_ADD(s.Start_Date, INTERVAL (5 + FLOOR(RAND() * 60)) DAY) AS Created_Date,
    CASE 
        WHEN ticket_status = 'Resolved' THEN DATE_ADD(s.Start_Date, INTERVAL (6 + FLOOR(RAND() * 65)) DAY)
        ELSE NULL
    END AS Resolved_Date,
    ticket_status AS Status,
    CASE 
        WHEN ticket_status != 'Resolved' THEN NULL
        WHEN s.Status = 'Churned' THEN 1 + FLOOR(RAND() * 3)
        ELSE 3 + FLOOR(RAND() * 3)
    END AS Satisfaction_Score
FROM (
    SELECT 
        Customer_ID, 
        Start_Date, 
        Status,
        CASE WHEN RAND() < 0.80 THEN 'Resolved' ELSE ELT(1 + FLOOR(RAND() * 2), 'Open', 'In Progress') END AS ticket_status
    FROM Subscriptions
    WHERE (Status = 'Churned' AND RAND() < 0.85) 
       OR (Status = 'Active' AND RAND() < 0.50)
) s;
SELECT Status, COUNT(*) AS Total, ROUND(AVG(Satisfaction_Score), 2) AS Avg_Score FROM Support_Tickets GROUP BY Status;


