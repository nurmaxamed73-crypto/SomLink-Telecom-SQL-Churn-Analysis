DESCRIBE Customers;
DESCRIBE Plans;
CREATE TABLE Subscriptions (
    Subscription_ID INT PRIMARY KEY AUTO_INCREMENT,
    Customer_ID INT NOT NULL,
    Plan_ID INT NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE,
    Status VARCHAR(20) NOT NULL,
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID),
    FOREIGN KEY (Plan_ID) REFERENCES Plans(Plan_ID)
);
DESCRIBE Subscriptions;
CREATE TABLE Payments (
    Payment_ID INT PRIMARY KEY AUTO_INCREMENT,
    Subscription_ID INT NOT NULL,
    Payment_Date DATE NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL,
    Payment_Method VARCHAR(30) NOT NULL,
    Payment_Status VARCHAR(20) NOT NULL,
    FOREIGN KEY (Subscription_ID) REFERENCES Subscriptions(Subscription_ID)
);
DESCRIBE Payments;
CREATE TABLE Support_Tickets (
    Ticket_ID INT PRIMARY KEY AUTO_INCREMENT,
    Customer_ID INT NOT NULL,
    Issue_Category VARCHAR(50) NOT NULL,
    Created_Date DATE NOT NULL,
    Resolved_Date DATE,
    Status VARCHAR(20) NOT NULL,
    Satisfaction_Score INT,
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
);
 DESCRIBE Support_Tickets;
SHOW TABLES;

