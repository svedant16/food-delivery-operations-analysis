# food-delivery-operations-analysis
SQL and Power BI analysis of 600 synthetic food delivery orders: cancellations, late deliveries and restaurant performance.
# Food Delivery Operations Analysis

SQL and Power BI analysis of 600 synthetic food delivery orders across 5 Indian cities, covering cancellations, late deliveries and restaurant performance.

Note: the dataset is synthetic and not affiliated with any real company.

## Key numbers
- Cancellation rate: 9.33% (56 of 600 orders)
- Late delivery rate: 74.08% of delivered orders
- Average delivery time: 39.89 minutes

## Findings
- Late-delivery rate rises as preparation time increases (43.7% up to 100%). This is an association, not proof of cause.
- Restaurant unavailability caused 41% of cancellations, the largest single reason.
- Delivery-partner cancellations are spread across the day, with no clear rush-hour peak.

## Tools
PostgreSQL, Microsoft Power BI

## Folders
- 01_Dataset: order data (CSV)
- 02_SQL_Analysis: SQL queries
- 03_PowerBI_Dashboard: dashboard file
- 04_Business_Analysis_Documentation: project report and test checks
- 05_Project_Overview: project overview
