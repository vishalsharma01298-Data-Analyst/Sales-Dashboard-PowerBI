# Inventory & Stock Aging Dashboard — Power BI

A Power BI dashboard that shows how much money is locked in stock, which stock has not moved for 90+ days, and where (category / warehouse) the slow-moving stock sits — so purchase and clearance decisions can be taken before stock becomes dead.

> Note: The dataset in this project is synthetic, generated for portfolio demonstration. This folder contains the dataset, Power Query steps, DAX measures and dashboard design needed to build the report in Power BI Desktop.

![Dashboard preview](dashboard-preview.svg)

## 📊 Data at a Glance

| Metric | Value |
|---|---|
| SKUs | 80 |
| Warehouses | Faridabad · Delhi · Gurugram · Noida |
| Total stock value | ₹6,20,95,810 |
| Slow-moving stock (90+ days, no movement) | ₹1,19,24,800 (**19.2%** of stock value) |
| Snapshot date | 31 Dec 2025 |

## 🔍 Key Findings

- **₹1.19 crore is stuck in slow-moving stock** — 16 of 80 SKUs have not moved in over 90 days.
- **One SKU alone holds ₹39.78 lakh** of dead stock (SKU-041, Body Parts, Noida, no movement for 141 days). Clearing the top 5 slow SKUs releases about ₹83 lakh.
- **Filters is the heaviest category** at ₹1.58 crore of stock value, followed by Engine Parts at ₹1.22 crore.
- **Delhi warehouse holds the most stock** (₹1.77 crore), Faridabad the least (₹1.34 crore) — stock balancing between warehouses can reduce fresh purchases.
- Healthy stock (moved in last 30 days) is 36 SKUs worth ₹3.60 crore, about 58% of total value.

## 🧩 Aging Buckets

| Bucket | SKUs | Stock value (₹) | Meaning |
|---|---:|---:|---|
| 0–30 days | 36 | 3,59,98,170 | Healthy, moving stock |
| 31–60 days | 17 | 1,06,65,480 | Watch list |
| 61–90 days | 11 | 35,07,360 | Slow, needs push |
| 90+ days | 16 | 1,19,24,800 | Dead / slow-moving, clearance candidate |

## 📄 Dashboard Pages

**Page 1 — Stock Overview**
- KPI cards: Total Stock Value, Total SKUs, Slow-Moving Value, Slow-Moving %
- Bar chart: Stock value by aging bucket
- Bar chart: Stock value by category
- Map / bar: Stock value by warehouse
- Slicers: Warehouse, Category, Aging bucket

**Page 2 — Slow-Moving Action List**
- Table of 90+ day SKUs sorted by stock value (SKU, category, warehouse, qty, value, days since movement)
- Conditional formatting: red above 180 days, amber 90–180 days
- Drill-through from Page 1 category / warehouse charts

## 🗂️ Data Model

Star-schema friendly single fact table for this size of data:

`inventory_snapshot` — sku, category, warehouse, stock_qty, unit_cost_inr, stock_value_inr, last_movement_date, days_since_movement, avg_monthly_demand

Calculated column **Aging Bucket** is created in Power Query (see `power-query/`), and all KPIs are DAX measures (see `dax/`), so slicers update every visual consistently.

## 📁 Project Structure

```
├── README.md
├── dashboard-preview.svg          # Dashboard layout preview
├── data/
│   └── inventory_snapshot.csv     # 80 SKUs, 4 warehouses
├── dax/
│   └── measures.dax               # All DAX measures used in the report
└── power-query/
    └── inventory_query.m          # Power Query (M) transformation steps
```

## ▶️ Build It in Power BI Desktop

1. Get Data → Text/CSV → `data/inventory_snapshot.csv`
2. In Power Query, paste the steps from `power-query/inventory_query.m` (adds Aging Bucket and Months of Cover).
3. Create the measures from `dax/measures.dax`.
4. Build Page 1 and Page 2 as described above; add Warehouse / Category / Aging Bucket slicers.

## 🧰 Tools Used

Power BI · Power Query (M) · DAX · Data Modeling · KPI Dashboard Design
