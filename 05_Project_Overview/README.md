# Food Delivery Operations — Business Analysis Portfolio Project

## Project overview
Independent educational case study using a synthetic dataset of 600 food-delivery orders. The work explores delivery delays, cancellations and operational patterns using PostgreSQL/SQL and Microsoft Power BI.

## Files
- `01_Dataset/food_delivery_orders_dataset.csv` — source dataset.
- `02_SQL_Analysis/food_delivery_analysis_queries.sql` — SQL analysis queries.
- `03_PowerBI_Dashboard/Food_Delivery_Performance_Dashboard.pbix` — editable Power BI report.
- `03_PowerBI_Dashboard/Dashboard_Screenshot.webp` — dashboard preview.
- `04_Business_Analysis_Documentation/Food_Delivery_BA_Project_Report.pdf` — project report.

## Main results
- 600 total orders; 544 delivered; 56 cancelled.
- Cancellation rate: 9.33%.
- Average delivery time: 39.89 minutes (delivered orders only).
- Late-delivery rate: 74.08% (late delivered orders / delivered orders).
- Restaurant unavailability: 41.07% of cancellations.

## Reproducibility
The SQL file contains the analysis queries. The project database/table used in the work was `food_delivery_analysis` / `food_orders`. Import the CSV into PostgreSQL and update the import path as required by your local setup before running the queries.

## Important note
This is a synthetic-data portfolio case study, not an analysis commissioned by or affiliated with any real company. Dashboard brand imagery, if visible in the screenshot, is a presentation reference only.
