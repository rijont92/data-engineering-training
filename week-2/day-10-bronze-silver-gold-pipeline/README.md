# Day 10 - Bronze / Silver / Gold Pipeline with Python

## Overview

Python medallion-style pipeline (Bronze → Silver → Gold) that loads raw CSVs, cleans/validates/enriches orders, and builds business reports — without pandas.

## How to run

```bash
python3 pipeline.py
```

Creates Silver and Gold outputs under `data/`, plus `data_quality_report.txt` and `pipeline_log.txt`.

## Folder structure

```
data/
├── bronze/   # orders_raw.csv, customers_raw.csv, products_raw.csv
├── silver/   # customers_clean.csv, products_clean.csv, orders_clean.csv, invalid_orders.csv
└── gold/     # revenue_*.csv, top_products.csv, unsold_products.csv, executive_summary.txt, ...
pipeline.py
layer_explanation.md
pipeline_summary.md
```

## Short notes

- Bronze keeps raw source unchanged.
- Silver normalizes status/channel/city, validates IDs/quantity/dates (dates standardized to YYYY-MM-DD), and enriches orders.
- Gold reports use completed orders only for revenue.
- `unsold_products.csv`: products with no **completed** sales revenue (not necessarily never ordered).

## Explain-live list

- Why Bronze stays raw; why Silver cleans; why Gold is for dashboards
- Lookup joins (customer/product dictionaries)
- Invalid-order reasons and separation from clean data
- How completed revenue is calculated
- Date standardization vs rejection (`invalid_order_date_format`)

Details: see `layer_explanation.md` and `pipeline_summary.md`.
