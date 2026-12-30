# Sales Performance Dashboard (Power BI)

An interactive Power BI executive dashboard designed to monitor monthly sales performance, target vs. actual achievements, regional revenue trends, and top-performing products.

### Key KPIs & Metrics Tracked
* **Total Revenue & Gross Margin %**
* **Target vs. Achievement %** (Variance Analysis)
* **Month-over-Month (MoM) & Year-over-Year (YoY) Growth**
* **Top 5 Products & Bottom-Performing SKUs**
* **Region-wise & Channel-wise Revenue Split**

### Data Modeling & DAX Measures
* Built a **Star Schema** data model connecting Fact Sales with Dim Date, Dim Product, and Dim Region tables.
* Created dynamic **DAX measures** including Time Intelligence (`TOTALMTD`, `SAMEPERIODLASTYEAR`), `CALCULATE`, `DIVIDE`, and dynamic ranking.
* Enabled **drill-through** and interactive slicers (Region, Quarter, Product Category) for executive review.

### Tools Used
* **Power BI Desktop** (Power Query, Data Modeling, DAX, Visualizations)
* **Excel / SQL** (Data preparation & extraction)

### Dashboard Preview
<img width="2688" height="1512" alt="A8D75D5E-EAB8-4C46-A721-9BF4556F90B3" src="https://github.com/user-attachments/assets/b2aae198-835a-4036-b55e-f7ed97796ced" />
