# Power BI build guide
Import outputs/orders_clean.csv as Orders and outputs/items_clean.csv as Items. Set dates to Date/Time, late to whole number, monetary fields to decimal. Keep tables separate for this two-page report; do not join item rows to order rows in Power Query.

## DAX measures (create individually)
```dax
Orders Count = COUNTROWS(Orders)
Late Orders = SUM(Orders[late])
Late Rate = DIVIDE([Late Orders], [Orders Count])
Mean Delay = AVERAGE(Orders[delay_days])
Recorded Sales = SUM(Items[net_sales])
Recorded Profit = SUM(Items[profit])
Profit Margin = DIVIDE([Recorded Profit], [Recorded Sales])
```
Format rates as percentages. COUNTROWS is valid because Orders has one row per order. DIVIDE handles zero denominators. SUM on Items preserves the item grain. No currency symbol because source currency is unspecified.

Page 1 Logistics: cards Orders Count, Late Orders, Late Rate, Mean Delay; bar chart shipping_mode vs Late Orders; bar chart country vs Late Rate; line chart order_date (month) vs Late Rate; slicers country, shipping_mode, order_date. Page 2 Commercial: cards Recorded Sales, Recorded Profit, Profit Margin; bar chart category vs Recorded Sales; country and date slicers from Items only. Validate against notebook totals. Do not imply slicers affect both pages. Native PBIX requires Power BI Desktop; this package provides data, DAX and an actual static HTML dashboard instead.
