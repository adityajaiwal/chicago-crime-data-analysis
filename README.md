# Chicago Crime Data Analysis

## 1. Project Overview

This project analyzes a sample of Chicago crime records using Python, Pandas, NumPy, Matplotlib, Seaborn, SQLite, and SQL.

The project covers data cleaning, exploratory data analysis (EDA), statistical analysis, community-level crime analysis, database integration, and SQL-based reporting.

## 2. Technologies Used

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- SQLite3
- SQL
- Jupyter Notebook

## 3. Dataset Information

The cleaned Chicago crime dataset contains **498 records and 23 columns**.

Five reference datasets are used:

- Chicago City Community
- Chicago District Police Station Information
- Chicago Police Beat Information
- Chicago Ward Offices
- IUCR Crime Codes

The IUCR reference dataset maps crime codes to descriptive crime categories.

## 4. Data Cleaning and Preprocessing

The following operations were performed:

- Inspected dataset dimensions, columns, and data types.
- Checked duplicate records.
- Identified and analyzed missing values.
- Standardized column names and categorical values where applicable.
- Converted date columns into datetime format.
- Created year, month, day, and day-of-week features.
- Analyzed missing coordinate information.
- Mapped IUCR codes to descriptive crime categories.

### Data Quality Summary

| Metric | Result |
|---|---:|
| Total records | 498 |
| Total columns | 23 |
| Duplicate rows | 0 |
| Invalid dates | 0 |
| Unique IUCR codes | 97 |
| Unique location descriptions | 48 |
| Records with missing coordinate information | 29 |
| Missing coordinate-related cells | 145 |
| Columns with more than 50% missing values | 0 |

## 5. Exploratory Data Analysis

### Yearly Crime Analysis

| Year | Crime Count |
|---|---:|
| 2012 | 2 |
| 2013 | 1 |
| 2014 | 1 |
| 2015 | 4 |
| 2016 | 490 |

The sample is heavily concentrated in 2016, so yearly comparisons should be interpreted cautiously.

### Top 10 Crime Categories

| Crime Category | Count | Percentage |
|---|---:|---:|
| Theft | 105 | 21.08% |
| Battery | 85 | 17.07% |
| Criminal Damage | 49 | 9.84% |
| Other Offense | 39 | 7.83% |
| Deceptive Practice | 38 | 7.63% |
| Assault | 35 | 7.03% |
| Narcotics | 32 | 6.43% |
| Robbery | 30 | 6.02% |
| Criminal Trespass | 17 | 3.41% |
| Motor Vehicle Theft | 16 | 3.21% |

### Arrest Analysis

| Metric | Result |
|---|---:|
| Total crimes | 498 |
| Total arrests | 124 |
| No arrests | 374 |
| Overall arrest percentage | 24.90% |

### Community Area Analysis

Crime records were joined with the community reference dataset.

- Community areas represented: 70
- Average crimes per community: 7.11

Top communities by recorded crime count:

| Community | Crime Count |
|---|---:|
| Austin | 34 |
| Humboldt Park | 20 |
| Near North Side | 20 |
| South Lawndale | 16 |
| Englewood | 16 |

### Month vs Day-of-Week Analysis

A heatmap was created to examine crime distribution across months and days of the week.

The available sample shows a high concentration of records in May, particularly on Wednesday and Tuesday.

## 6. Statistical Analysis

### NumPy Average

NumPy was used to calculate the average number of crimes across the 70 represented community areas.

**Result: 7.11 crimes per community area.**

### IQR-Based Outlier Detection

The Interquartile Range (IQR) method was used to identify communities with unusually high recorded crime counts.

| Metric | Value |
|---|---:|
| Q1 | 3 |
| Q3 | 9 |
| IQR | 6 |
| Lower Bound | -6 |
| Upper Bound | 18 |

Identified outlier communities:

- Austin: 34 incidents
- Humboldt Park: 20 incidents
- Near North Side: 20 incidents

### Correlation Analysis

Pandas `.corr()` was used to calculate correlations between numerical columns.

A correlation heatmap was generated to visualize relationships between numerical variables.

Correlation does not imply causation. Some strong correlations may occur because columns represent duplicate or closely related identifiers and geographic coordinates.

### Hourly Crime Analysis

Hourly crime distribution could not be calculated reliably because the available dataset contains dates without actual incident time information.

After datetime conversion, all records received the default hour value of 00:00. These values do not represent actual crime occurrence times.

## 7. Database Design and SQL Reporting

SQLite3 was used to store the main crime dataset and five reference datasets.

### Database Location

`database/crime_analysis.db`

### Database Tables

| Table Name | Records |
|---|---:|
| crime_records | 498 |
| community_reference | 77 |
| district_reference | 22 |
| beat_reference | 277 |
| ward_reference | 58 |
| iucr_reference | 410 |

### SQL Views

Three SQL views were created:

1. `vw_crime_yearly` – yearly crime counts, arrest counts, and arrest rates.
2. `vw_crime_by_category` – crime statistics grouped by IUCR code.
3. `vw_crime_by_category_named` – crime statistics grouped by descriptive crime category.

### SQL Reporting Queries

The SQL script includes:

- Total crime record count.
- Yearly crime summary.
- Top five crime categories with percentages.
- Top ten crime categories with arrest rates.
- Arrest and non-arrest counts.
- Arrest count per year.
- Domestic and non-domestic crime analysis.
- Top ten crime locations.

SQL queries are available in:

`database/crime_analysis.sql`

## 8. Visualizations

Generated charts are stored in the `reports/` directory and project root.

- Yearly crime distribution.
- Top ten crime categories.
- Month vs day-of-week crime heatmap.
- Community crime analysis.
- Community arrest rate.
- Correlation heatmap.
- Yearly crime visualization from SQLite.
- Top ten IUCR codes from SQLite.
- Descriptive crime category visualization from SQLite.

## 9. Project Screenshots

### Top 10 Crime Categories

![Top Crime Categories](reports/top_10_crime_categories.png)

### Month vs Day-of-Week Heatmap

![Crime Heatmap](reports/month_day_crime_heatmap.png)

### Correlation Heatmap

![Correlation Heatmap](reports/correlation_heatmap.png)

## 10. Project Structure

```text
Palantir_Project/
│
├── Chicago Datasets/
│   └── Original source CSV files
│
├── datasets/
│   ├── chicago_crime_dataset.csv
│   ├── chicago_crime_dataset_repaired.csv
│   ├── chicago_crime_cleaned.csv
│   └── Reference CSV files
│
├── database/
│   ├── crime_analysis.db
│   └── crime_analysis.sql
│
├── notebooks/
│   └── 01_environment_setup.ipynb
│
├── reports/
│   ├── correlation_heatmap.png
│   ├── month_day_crime_heatmap.png
│   ├── sqlite_crime_categories.png
│   ├── sqlite_named_crime_categories.png
│   ├── sqlite_yearly_crimes.png
│   └── top_10_crime_categories.png
│
├── community_arrest_rate.png
├── community_crime_analysis.png
├── README.md
└── requirements.txt
```

## 11. How to Run the Project

1. Open the project folder in JupyterLab.
2. Install the required Python libraries:

   ```bash
   pip install -r requirements.txt
   ```

3. Open `notebooks/01_environment_setup.ipynb`.
4. Execute the notebook cells in order.
5. Access the SQLite database at `database/crime_analysis.db`.
6. Review SQL queries in `database/crime_analysis.sql`.
7. View generated charts in the `reports/` directory.

## 12. Data Limitations

- The dataset contains only 498 records.
- 490 records belong to 2016, so yearly comparisons should be interpreted cautiously.
- The available date fields do not contain usable time-of-day information.
- Community crime counts are not population-adjusted crime rates.
- Some numerical columns represent identifiers or geographic coordinates, so their correlations should be interpreted carefully.
- Results describe the available sample and should not be treated as complete citywide crime statistics.

## 13. Conclusion

This project demonstrates data cleaning, exploratory data analysis, statistical techniques, data visualization, SQLite database integration, and SQL reporting using Python.

The analysis identifies frequently recorded crime categories, arrest patterns, community-level crime distributions, and statistical outliers within the available Chicago crime sample.

The findings are limited to the available sample and should not be interpreted as a complete representation of crime across Chicago.