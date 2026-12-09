# 📱 SomLink Telecom — Customer Churn Analysis (SQL & MariaDB)

## 📌 Project Overview
This project is an end-to-end **SQL Data Analysis** portfolio project simulating a telecom company (**SomLink Telecom**) operating across major cities in Somalia. The objective is to design a relational database from scratch, populate it with realistic synthetic data (1,000 customers), and run business intelligence queries to identify the primary drivers of **Customer Churn**.

---

## 🛠️ Tech Stack & Tools
- **Database Engine:** MariaDB 11.8.8
- **SQL Client / GUI:** DBeaver Community 26.2.5
- **Operating System:** Fedora 44 KDE (Linux)
- **SQL Techniques:** Relational Schema Design (PK/FK), Recursive CTEs, Multi-table `JOINs`, Conditional Aggregation (`CASE WHEN`), Subqueries, and SQL Views.

---

## 🗄️ Database Architecture (5 Relational Tables)
1. **`Customers` (1,000 rows):** Customer demographics including `Customer_ID`, `Customer_Name`, `Gender`, `Age`, `Region`, and `City` (Bosaso, Mogadishu, Hargeisa, Garowe, Kismayo, Baidoa, Galkayo, Beledweyne).
2. **`Plans` (5 rows):** Subscription tiers (`Prepaid`, `Postpaid`, `Fiber`), monthly charges (`$10`–`$60`), and contract durations (`Month-to-Month`, `One Year`, `Two Year`).
3. **`Subscriptions` (1,000 rows):** Tracks active vs. churned status, start dates, and end dates.
4. **`Payments` (3,000 rows):** Tracks monthly transactions across local and digital payment methods (`Zaad`, `EVC Plus`, `Sahal`, `Bank Transfer`) and payment statuses (`Paid`, `Late`, `Failed`).
5. **`Support_Tickets` (565 rows):** Tracks customer complaints (`Network Issue`, `Slow Internet`, `Billing`, `SIM Replacement`), resolution status, and satisfaction scores (`1–5`).

---

## 📊 Key Business Findings
- **Overall Churn & Revenue Loss:** Out of 1,000 customers, **21.0% (210 customers)** churned, resulting in **$5,480/month ($65,760/year)** in lost recurring revenue compared to **$29,575/month** retained from active users.
- **Contract Type Impact:** Month-to-Month prepaid customers had the highest churn rate at **48.11%**, whereas annual contracts (`One Year` & `Two Year`) maintained much lower churn rates between **11.71% and 15.38%**.
- **Customer Support Experience:** Churned customers reported an average satisfaction score of **2.03 / 5.0** (averaging 0.84 tickets/customer), compared to **4.08 / 5.0** for active customers (0.50 tickets/customer).
- **Regional Insights:** **Baidoa (Bay)** generated the highest active monthly revenue (**$4,345/month**) but also recorded the highest regional churn rate (**28.48%**).
- **Payment Friction:** **100%** of customers with `Failed` payments churned, and **39.81%–46.81%** of customers with `Late` payments eventually churned.

---

## 📂 Repository Structure
- `01_create_schema.sql` — DDL scripts creating the 5 normalized tables with Primary & Foreign Keys.
- `02_insert_data.sql` — Synthetic data generation using `WITH RECURSIVE` and realistic business logic.
- `03_churn_analysis.sql` — Business intelligence queries answering 5 core churn questions.
- `04_powerbi_views.sql` — Creates `vw_somlink_churn_master` view consolidating all 5 tables for BI tools.
- `somlink_churn_master.csv` — Clean exported dataset (1,000 rows, 18 columns) ready for visualization.

---

## 🚀 Next Steps (Part 2)
Connect `somlink_churn_master.csv` to **Power BI** and **Excel** to build an interactive executive dashboard featuring KPI cards, regional churn maps, and revenue retention recommendations.
