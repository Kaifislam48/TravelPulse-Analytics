# TravelPulse Analytics

### B2B Travel Business Intelligence & Operational Analytics Platform

![SQL](https://img.shields.io/badge/SQL-PostgreSQL-336791)
![Python](https://img.shields.io/badge/Python-Data%20Analytics-3776AB)
![Excel](https://img.shields.io/badge/Microsoft-Excel-217346)
![Power BI](https://img.shields.io/badge/Microsoft-Power%20BI-F2C811)
![DAX](https://img.shields.io/badge/DAX-Analytics-orange)

## Project Overview

TravelPulse Analytics is an end-to-end business intelligence project designed to simulate the operations of a B2B travel marketplace.

The platform analyzes travel bookings, revenue, profitability, travel agent performance, supplier reliability, cancellations and refund operations to support data-driven business decisions.

This is an independent portfolio project inspired by the B2B travel marketplace business model. All data is synthetic and does not represent actual TravClan business data.

## Business Objectives

- Monitor revenue, profitability and booking performance.
- Identify high-performing travel agents and markets.
- Analyze seasonal revenue trends.
- Evaluate supplier reliability.
- Identify destinations with high cancellation rates.
- Analyze cancellation reasons and refund performance.
- Provide actionable business recommendations.

## Technology Stack

| Technology      | Purpose                               |
| --------------- | ------------------------------------- |
| Python          | Synthetic dataset generation          |
| PostgreSQL      | Relational database management        |
| SQL             | Business data analysis                |
| Microsoft Excel | Spreadsheet analytics                 |
| Power BI        | Interactive business intelligence     |
| DAX             | Business metrics and KPI calculations |
| Git and GitHub  | Version control and documentation     |

## Dataset Overview

| Dataset            |                       Records |
| ------------------ | ----------------------------: |
| Travel Bookings    |                        25,000 |
| Travel Agents      |                           500 |
| Suppliers          |                           100 |
| Destinations       |                            10 |
| Product Categories |                             3 |
| Analysis Period    | January 2024 to December 2025 |

Product categories include Flights, Hotels and Holidays.

## Data Architecture

The project uses a dimensional database structure consisting of a central booking fact table and three dimension tables.

```mermaid
flowchart TD
    A[Python Data Generation] --> B[CSV Datasets]
    B --> C[PostgreSQL Database]
    C --> D[SQL Business Analysis]
    B --> E[Excel Analytics]
    B --> F[Power BI]
    F --> G[Executive Overview]
    F --> H[Travel Agent Analytics]
    F --> I[Operational Intelligence]
    D --> J[Business Recommendations]
    G --> J
    H --> J
    I --> J
```

### Database Tables

- fact_bookings
- dim_agents
- dim_suppliers
- dim_destinations

## Executive Business KPIs

| Metric               |          Result |
| -------------------- | --------------: |
| Total Bookings       |          25,000 |
| Gross Booking Value  | INR 865,407,857 |
| Platform Revenue     |  INR 95,369,750 |
| Gross Profit         |  INR 84,741,493 |
| Active Travel Agents |             500 |
| Cancelled Bookings   |           2,250 |
| Fulfilled Bookings   |          22,138 |
| Failed Bookings      |             612 |
| Cancellation Rate    |           9.00% |
| Fulfilment Rate      |          88.55% |
| Average Refund Days  |            7.99 |

## Power BI Dashboards

### 1. Executive Business Overview

Provides management with an overview of business performance.

Features:

- Six executive KPI cards
- Monthly revenue trends
- Product profitability analysis
- Booking status distribution
- Destination cancellation analysis

![Executive Overview](screenshots/executive_overview.png)

### 2. Travel Agent Analytics

Analyzes travel agent contribution, revenue generation and geographical performance.

Features:

- Active agent monitoring
- Agent revenue ranking
- City-wise revenue analysis
- Detailed agent performance table
- Interactive cross-filtering

![Travel Agent Analytics](screenshots/travel_agent_analytics.png)

### 3. Operational Intelligence

Identifies operational risks and opportunities for service improvement.

Features:

- Cancellation rate monitoring
- Supplier fulfilment analysis
- Bottom 10 supplier identification
- Cancellation reason analysis
- Destination-wise refund analysis
- Average refund processing duration

![Operational Intelligence](screenshots/operational_intelligence.png)

## SQL Analysis

Implemented business analysis using:

- JOIN operations
- Common Table Expressions (CTEs)
- Window functions
- Aggregate functions
- CASE expressions
- Ranking functions
- Date-based aggregations
- Month-over-month growth analysis
- Conditional aggregation
- Database indexes

SQL implementation is available in the `sql` directory.

## Key Business Insights

### Product Profitability

Holiday packages generated approximately INR 35.74 million in gross profit, making them the most profitable product category in the dataset.

Recommendation: Evaluate opportunities to expand holiday packages while monitoring customer demand and supplier capacity.

### Seasonal Revenue Trends

December 2025 recorded the highest monthly revenue of approximately INR 6.18 million.

Recommendation: Plan seasonal marketing campaigns and supplier capacity ahead of peak demand periods.

### Destination Cancellation Risk

Bali recorded a cancellation rate of 16.62%, compared with the overall marketplace rate of 9.00%.

Recommendation: Investigate destination-specific cancellation reasons and supplier performance.

### Supplier Reliability

Supplier 003 recorded a fulfilment rate of 77.86%, the lowest among the evaluated suppliers.

Recommendation: Review supplier performance, booking failures and service reliability.

### Travel Agent Performance

Agency 009 generated the highest platform revenue of INR 866,038.

Recommendation: Evaluate agent retention strategies and identify characteristics of high-performing agents.

### Cancellation Reasons

| Reason               | Bookings |
| -------------------- | -------: |
| Supplier unavailable |      582 |
| Price change         |      567 |
| Customer request     |      559 |
| Schedule change      |      542 |

Cancellation reasons are relatively evenly distributed, indicating that multiple operational factors require investigation.

All recommendations are based on simulated data and represent hypotheses for further business investigation.

## Repository Structure

```text
TravelPulse-Analytics/
    data/
    excel/
    powerbi/
        TravelPulse.pbix
    reports/
        sql_analysis_results.txt
    screenshots/
        executive_overview.png
        travel_agent_analytics.png
        operational_intelligence.png
    scripts/
    sql/
        01_schema.sql
        02_load.sql
        03_analysis.sql
    tableau/
    README.md
    .gitignore
```

## Getting Started

### Create PostgreSQL Database

```bash
createdb -U postgres travelpulse
```

### Create Database Schema

```bash
psql -U postgres -d travelpulse -v ON_ERROR_STOP=1 -f sql/01_schema.sql
```

### Load Dataset

```bash
psql -U postgres -d travelpulse -v ON_ERROR_STOP=1 -f sql/02_load.sql
```

### Execute Business Analysis

```bash
psql -U postgres -d travelpulse -P pager=off -v ON_ERROR_STOP=1 -f sql/03_analysis.sql
```

### Open Power BI Report

Open `powerbi/TravelPulse.pbix` using Power BI Desktop.

The report contains imported data. To refresh the dataset on another computer, update the CSV source path in Power Query.

## Skills Demonstrated

- Business Analysis
- SQL and PostgreSQL
- Data Cleaning and Validation
- Exploratory Data Analysis
- KPI Development
- Business Intelligence
- Power BI and DAX
- Microsoft Excel
- Revenue and Profitability Analysis
- Operational Analytics
- Business Communication
- Data-driven Decision Making

## Future Enhancements

- Tableau dashboard implementation
- Additional interactive slicers
- Automated data refresh
- Revenue forecasting
- Supplier risk scoring
- Automated data quality checks

## Author

**Kaif Islam**

B.Tech Computer Science and Engineering

Interested in Business Analytics, Data Analytics, Business Intelligence and AI Engineering.
