# European Supply Chain & Logistics Intelligence
Historical DataCo portfolio case study for junior analyst roles. No claim of employment or current market performance.

## Business problem and framework
1. Business problem: identify delivery delays and commercial exposure.
2. KPI framework: late rate = late eligible orders / eligible orders; signed delay = actual minus planned days; recorded sales = sum item totals; recorded profit = sum item profit field; margin = profit / recorded sales. Proposed late target 10%, not a contractual SLA. Report by order date. Exclude canceled and suspected fraud records; pending statuses remain, so these are not confirmed fulfilled sales. Currency unknown. No OTIF or inventory metrics without suitable fields.
3. Acquisition: uploaded DataCo archive, original dictionary included. Selected 17 non-personal columns; browsing logs aggregated by department/category, no IP or customer identifiers. No reliable session-to-order join, so no conversion rate.
4. Profiling: 180,519 items, no missing selected values or duplicate item IDs.
5. Cleaning: 172,765 eligible items, 62,897 unique orders. Shipping fields consistent within orders. Country labels translated for three focus markets.
6. SQL: SQLite queries and executed results included. Each query is commented.
7. Python: executed notebook with line comments and evidence-based inferences.
8. Root cause: Standard Class has largest late volume (14,995); First Class has 100% late rate. Check promise rules and source artifacts, not proven carrier causation.
9. Prediction: logistic regression, chronological 80/20 split, no actual shipping days or outcome status as features. Historical cohort selection can bias estimates; validate prospectively.
10. Dashboard: open dashboard.html; PowerBI.md supplies native Power BI build instructions and DAX.
11. Recommendations: investigate Standard Class volume first; audit First Class promised lead times; monitor country-level rates with sample sizes; test revised promises in a controlled pilot. Ireland has only 179 eligible orders. Assign logistics manager to weekly monitoring; validate baseline and agree target before rollout.
12. Documentation: notebook, source dictionary, SQL, outputs, requirements and this README.

## Run
Install Python dependencies: `pip install -r requirements.txt`. Open `analysis.ipynb` in Jupyter from repository root and Run All. For SQL import clean CSVs into SQLite as orders and items. Open HTML dashboard in browser. No PBIX is included. Check dataset redistribution rights before publishing data; if unclear publish code only. Source is historical, not current. Raw personal data intentionally omitted.
