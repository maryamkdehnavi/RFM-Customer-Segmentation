# RFM Customer Segmentation Using SQL Server

## Project Overview

This project focuses on customer segmentation using the RFM (Recency, Frequency, Monetary) model and the AdventureWorks database.

RFM is a customer analysis technique that evaluates purchasing behavior based on three dimensions:

- **Recency:** How recently a customer made a purchase.
- **Frequency:** How often a customer makes purchases.
- **Monetary:** How much a customer has spent.

The goal is to identify different customer groups based on their purchasing behavior and provide insights to support data-driven marketing strategies.

## Dataset

- **Database:** AdventureWorks
- **Platform:** Microsoft SQL Server
- **Main Tables:**
  - `Sales.SalesOrderHeader`
  - `Sales.SalesOrderDetail`

## Project Workflow

### 1. Data Understanding
Identifying the relevant tables and columns required for RFM analysis and understanding the relationships between them.

### 2. RFM Calculation
Calculating Recency, Frequency, and Monetary values for each customer based on their purchasing history.

### 3. Window Functions
Applying SQL window functions to rank customers and calculate RFM scores based on their purchasing behavior.

### 4. Customer Segmentation
Using RFM scores to classify customers into different segments and identify customer groups with similar purchasing patterns.

## Tools & Technologies

- Microsoft SQL Server
- SQL
- AdventureWorks Database
