# Telangana Road Accident Analysis (2014–2024)

An end-to-end analytics project exploring road accident trends in Telangana from 2014 to 2024 using Python, MySQL, and Power BI.

## Dashboard Preview

![Telangana Road Accident Analysis Dashboard](images/dashboard_preview.png)

*An interactive Power BI dashboard analyzing road accidents, fatalities, injuries, and vehicle categories in Telangana.*

## Project Overview

The objective is to analyze accident patterns, fatalities, injuries, accident categories, contributing factors, vehicle categories, and road conditions to identify meaningful road safety insights.

## Objectives

- Analyze yearly road accident trends in Telangana.
- Examine changes in accidents, fatalities, and injuries.
- Compare fatality severity across years using fatalities per 100 accidents.
- Analyze contributing factors and vehicle categories in the available datasets.
- Build an interactive Power BI dashboard.
- Communicate insights through data visualization and SQL analysis.

## Tools & Technologies

| Tool | Purpose |
| ---- | ------- |
| Python | Data cleaning and analysis |
| Pandas | Data manipulation |
| Matplotlib | Data visualization |
| Jupyter Notebook | Exploratory data analysis |
| MySQL | Data storage and querying |
| SQL | Analytical queries and window functions |
| Power BI | Interactive dashboard development |
| Git & GitHub | Version control and project hosting |

## Project Structure

```text
telangana_accident_analysis/
│
├── dataset/
│   ├── raw/
│   └── cleaned/
│
├── notebooks/
│   └── 05_road_accident_analysis.ipynb
│
├── sql/
│
├── powerbi/
│   └── Telangana_Road_Accident_Analysis.pbix
│
├── .gitignore
└── README.md
```

## Data Sources

The project uses government-published road accident statistics covering:

- Accidents by time of occurrence
- Accident types
- Contributing factors
- Junction types
- Vehicle and object categories
- Road features
- Weather conditions
- Annual accident statistics
- Road category statistics

## Data Cleaning and Preparation

Python and Pandas were used to:

1. Inspect the available datasets.
2. Identify relevant columns.
3. Remove completely empty rows.
4. Remove duplicate records.
5. Standardize state names.
6. Filter records for Telangana.
7. Preserve missing values rather than assuming they are zero.
8. Export cleaned datasets for further analysis.

## SQL Analysis

MySQL was used to store the cleaned annual data and calculate:

- Fatalities per 100 accidents (`Fatality_Rate`)
- Injuries per 100 accidents (`Injury_Rate`)
- Year-over-year accident growth (`Accident_Growth`)
- A reporting view (`vw_annual_accident_analysis`) used by the Power BI dashboard

## Power BI Dashboard

The dashboard (one page) includes:

- KPI cards: Total Accidents, Total Fatalities, Total Injuries, and Fatalities per 100 Accidents
- Annual Road Accident Trend (line chart)
- Accidents vs Fatalities by year (column chart)
- Annual Road Injuries (area chart)
- Year-over-Year Accident Growth (waterfall chart)
- Fatalities and Injuries by year (bar chart)
- Road Accidents by Vehicle Type, 2014 (donut chart)
- Year and Vehicle Type slicers

## Annual Summary (2014–2024)

| Year | Accidents | Fatalities | Injuries | Fatalities per 100 accidents | Accident growth |
| ---- | --------- | ---------- | -------- | ---------------------------- | --------------- |
| 2014 | 20,078    | 6,906      | 21,636   | 34.40                        | n/a             |
| 2015 | 21,252    | 7,110      | 22,948   | 33.46                        | +5.85%          |
| 2016 | 22,811    | 7,219      | 24,217   | 31.65                        | +7.34%          |
| 2017 | 22,475    | 6,595      | 24,017   | 29.34                        | -1.47%          |
| 2018 | 22,230    | 6,603      | 23,613   | 29.70                        | -1.09%          |
| 2019 | 21,588    | 6,800      | 22,265   | 31.50                        | -2.89%          |
| 2020 | 19,164    | 6,668      | 18,745   | 34.79                        | -11.23%         |
| 2021 | 21,315    | 7,557      | 20,107   | 35.45                        | +11.22%         |
| 2022 | 21,619    | 7,559      | 20,209   | 34.96                        | +1.43%          |
| 2023 | 22,903    | 7,660      | 21,022   | 33.45                        | +5.94%          |
| 2024 | 25,934    | 7,281      | 15,401   | 28.08                        | +13.23%         |

## Key Findings

Based on the annual dataset used in the analysis:

- **Totals (2014–2024):** 241,369 accidents, 77,958 fatalities, and 234,180 injuries, or about 32.3 fatalities per 100 accidents overall.
- **Accidents rose faster than fatalities.** Accidents peaked in 2024 at 25,934 (+13.23% on 2023) and are up about 29% since 2014, while fatalities rose only about 5% over the same period (6,906 to 7,281).
- **Fatalities peaked in 2023** at 7,660, then fell about 4.95% in 2024 to 7,281. The 2024 fatality rate of 28.08 per 100 accidents is the lowest in the period.
- **2020 had the fewest accidents** (19,164, down 11.23%), but fatalities fell only about 1.94%, so the fatality rate rose to 34.79. This year coincides with COVID-19 restrictions, but this analysis does not establish the cause.
- **2021 had the highest fatality rate** (35.45 per 100 accidents), with fatalities up about 13.3% on 2020.
- **2024 injuries look unusual.** Injuries fell about 26.7% to 15,401 even though accidents rose 13.23%, and injuries per 100 accidents dropped to 59.39 from a range of 91.79 to 107.98 in 2014–2023. This may reflect a reporting or definition change and should be verified before drawing conclusions.

For the 2014 contributing-factor dataset, driver fault accounted for approximately 81.4% of reported accidents. For the 2014 vehicle-category dataset, two-wheelers recorded 4,596 accidents. These two figures are single-year (2014) snapshots.

## Questions to Investigate Further

1. Why did the fatality rate fall in 2024 while accidents reached a record high? Check whether fatality counting or reporting changed.
2. Verify the 2024 injury figure against another source before relying on it.
3. Look at why 2020 had fewer accidents but a higher fatality rate, using road-type or time-of-day data if available.
4. Add district-level data to find where fatalities are concentrated, which this dataset cannot show.

## Important Methodological Notes

- Several datasets contain state-level aggregate statistics rather than individual accident records.
- The analysis does not support district-level or city-level accident hotspot identification.
- Accident counts are not adjusted for traffic volume or vehicle kilometres travelled.
- Relationships between contributing factors and accidents should not be interpreted as proof of causation.
- Categories and definitions may differ between reporting years.
- Some annual totals differ between source documents. These discrepancies have not been silently reconciled.
- The annual Excel dataset and the Ministry of Road Transport and Highways report should be treated as separate sources where their figures differ.

## Future Improvements

- Add district-level accident datasets.
- Integrate additional years of road safety data.
- Incorporate traffic volume for exposure-adjusted analysis.
- Develop geographical accident hotspot visualizations.
- Add DAX measures for fatality rate and year-over-year change.
- Automate the data cleaning and refresh process.

## Author

**Gunimini Sathvik Reddy**
Aspiring Data Analyst

Skills: Python | SQL | Excel | Power BI | Data Analysis