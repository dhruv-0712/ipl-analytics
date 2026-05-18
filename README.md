# 🏏 IPL Analytics Dashboard (2008–2024)

A complete end-to-end Data Analytics project analysing 17 seasons of Indian Premier League (IPL) data using Python, SQL, and Power BI.

---

## 📊 Dashboard Preview

![IPL Analytics Dashboard](dashboard/dashboard_screenshot.png)

---

## 🔍 Project Overview

This project analyses ball-by-ball and match-level IPL data from 2008 to 2024 to uncover performance trends, team dominance, player records, and strategic insights across 1,090 matches and 260,920 deliveries.

---

## 💡 Key Insights

- **Mumbai Indians** lead all-time with **144 wins** — most successful IPL franchise
- **Virat Kohli** is the highest run scorer with **8,014 runs** across 17 seasons
- **YS Chahal** leads wicket takers with **205 wickets** — only bowler to cross 200
- Teams winning toss and choosing to **field win 54% of matches** vs 46% when batting — chasing is the dominant IPL strategy
- Average runs per match grew from **309 in 2008 to 366 in 2024** — an 18% increase showing T20 cricket getting more aggressive
- **2024 is the highest scoring season ever** at 366 average runs per match
- Top 3 teams (MI, CSK, KKR) account for **38% of all IPL wins**

---

## 🛠️ Tools Used

| Tool | Purpose |
|---|---|
| Python (Pandas, Matplotlib, Seaborn) | Data cleaning, EDA, visualisations |
| SQL (MS SQL Server) | Business queries and database analysis |
| Power BI | Interactive dashboard with slicers |
| Jupyter Notebook | Analysis environment |
| GitHub | Version control and project hosting |

---

## 📁 Project Structure

```
ipl-analytics/
├── data/
│   ├── matches.csv          ← Match-level data (1,090 matches)
│   └── deliveries.csv       ← Ball-by-ball data (260,920 rows)
├── notebooks/
│   └── ipl_analysis.ipynb   ← Python analysis + charts
├── sql/
│   └── ipl_queries.sql      ← 9 business SQL queries
├── dashboard/
│   ├── ipl_dashboard.pbix         ← Power BI dashboard file
│   ├── dashboard_screenshot.png   ← Dashboard preview
│   ├── wins_by_team.png           ← Chart 1
│   ├── toss_impact.png            ← Chart 2
│   ├── top_batsmen.png            ← Chart 3
│   ├── top_bowlers.png            ← Chart 4
│   └── season_runs_trend.png      ← Chart 5
└── README.md
```

---

## 🐍 Python Analysis

**Data Cleaning:**
- Fixed season labelling error (2007/08 → 2008, 2009/10 → 2010)
- Standardised team names (Delhi Daredevils → Delhi Capitals etc.)
- Removed 5 no-result matches with missing winner values

**Analyses performed:**
1. All-time wins by team
2. Toss impact on match result
3. Top 10 run scorers
4. Top 10 wicket takers
5. Season-wise average runs per match trend

---

## 🗄️ SQL Queries

9 business queries written in MS SQL Server covering:

1. All-time wins by team
2. Toss decision win percentage
3. Top 10 run scorers
4. Top 10 wicket takers (excluding run outs)
5. Season-wise average runs per match
6. Most matches by venue
7. Win percentage by team
8. IPL title winners
9. Most wins per season by team (using RANK window function)

---

## 📈 Power BI Dashboard

Interactive dashboard featuring:
- **KPI Cards** — Total matches, seasons, teams
- **Bar Chart** — All-time wins by team
- **Line Chart** — Average runs per match by season
- **Table** — Top 10 run scorers
- **Season Slicer** — Filter all visuals by year
- **Team Slicer** — Filter all visuals by team

---

## 📦 Dataset

- **Source:** Kaggle — IPL Complete Dataset
- **Size:** 1,090 matches + 260,920 ball-by-ball deliveries
- **Coverage:** 2008–2024 (17 seasons)

---

## 👤 Author

**Dhruv Jain**
- LinkedIn: [linkedin.com/in/dhruvjain1507](https://www.linkedin.com/in/dhruvjain1507)
- GitHub: [github.com/dhruv-0712](https://github.com/dhruv-0712)
- Email: dhruvj.1504@gmail.com
