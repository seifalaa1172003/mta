Project Drive Link
https://drive.google.com/drive/folders/121kMxMPmwHwhiFNhdblt-DhoSjTZ99fy?usp=sharing

Team members 
Seif Elden Alaa Abdel Hakim
Abdelrahman Magdy
Shahd Shabaan Ismail
Fatma Al Zahraa
Mohammed Ayed

Instructor
Mohamed Ahmed

# 🚇 NYC MTA Daily Ridership & Transit Recovery Analytics

An interactive **Power BI** analytics solution and executive insights report evaluating daily ridership performance across the seven major transit modes operated by the **Metropolitan Transportation Authority (MTA)**, benchmarked against pre-pandemic baseline figures.

Designed with a custom **NYC Transit Sunset Theme**, this project uncovers structural mobility shifts in New York City—from mid-week commuter peaks and hybrid work fare migration to weekend leisure rebounds and mode-level recovery forecasts.

---

## 📊 Executive Summary & Key Findings

While vehicular crossings and paratransit services have achieved near-total or full recovery relative to pre-pandemic baselines, core heavy-rail and commuter rail networks exhibit permanent structural shifts driven by hybrid work schedules and evolving travel habits.

### Recovery Rate by Transit Mode

| Transit Mode | Pre-Pandemic Baseline Recovery | Key Behavioral Driver |
| :--- | :---: | :--- |
| **Bridges & Tunnels** | **~100%** | Rapid rebound in private vehicle usage and regional commercial freight |
| **Access-A-Ride** | **90% – 95%** | Sustained reliance on door-to-door paratransit for medical and accessible travel |
| **MTA Buses** | **70% – 75%** | Strong outer-borough localized demand with lower sensitivity to office schedules |
| **NYC Subway** | **65% – 70%** | Largest absolute passenger volume driver; anchored by major multi-modal hubs |
| **LIRR & Metro-North** | **60% – 65%** | Gradual rebound due to high concentration of white-collar hybrid commuters |
| **Staten Island Railway (SIR)** | **Tracked in Model** | Monitored alongside regional rail and feeder transit corridors |

### Core Analytical Insights
* **Mid-Week Peak Concentration:** Weekday ridership peaks sharply on **Tuesday, Wednesday, and Thursday**, while **Monday and Friday** volumes drop by **15% to 25%** due to hybrid telework patterns.
* **Weekend Mobility Rebound:** Saturdays and Sundays show a substantially higher recovery percentage relative to pre-pandemic weekend baselines than weekday rush hours, propelled by leisure, dining, and major city events (e.g., NYC Marathon, summer beach travel, holiday attractions).
* **Commuter Rail & Fare Product Migration:** Riders have shifted away from 30-day unlimited passes toward flexible 10-trip tickets, single-ride purchases, and **OMNY** contactless fare capping, alongside rising reverse-commute and intra-suburban trips.

---

## 🖥️ Dashboard Architecture

The Power BI report (`.pbix`) consists of **7 interactive pages** built at `1920x1080` resolution with custom navigation, dynamic slicers (`Year`, `Quarter`, `Month Name`, and `Transportation`), and cross-filtering:

1. **Home (Landing Page):** Custom visual cover with a 2x2 `PageNavigator` grid providing direct access to core analytical views.
2. **Executive Dashboard:** High-level KPI cards tracking mode-specific recovery rates, **Total Network Recovery**, and **Total Estimated Ridership**, paired with a Recovery Funnel chart, Pre-Pandemic Treemap, Ridership Waterfall breakdown, Day-of-Week distribution, and historical trend lines.
3. **Urban Transit System Dashboard:** Dedicated operational summary with KPI cards, monthly performance tables, and multi-year trend comparisons.
4. **Regional Rail Network Dashboard:** Deep-dive multi-year and quarterly breakdown across transit modes with hierarchical date drill-downs (`Year` → `Quarter` → `Month`).
5. **Forecast Dashboarding (`Future Expectations`):** Individual time-series trend lines for all 7 transit modes equipped with Power BI's built-in **10-period predictive forecasting** at a **95% confidence interval**.
6. **Bridges and Tunnels Info (Drillthrough Page):** Dedicated drillthrough view comparing pre-pandemic vs. current toll volumes, percentage share pie charts, and day-of-week traffic patterns.
7. **Top-Bottom Transport (Custom Tooltip):** Dynamic hover tooltip card surfacing the highest- and lowest-performing transit modes for any filtered slice.



## 🧱 Data Model & Technical Implementation

* **Schema Design:** Star schema centered around `Fact MTA Ridership` connected to a dedicated `Dim Date` calendar dimension (`Year`, `Quarter`, `Month Name`, `Day Name`, and Date Hierarchy) plus a centralized `MeasuresTable`.
* **DAX Engineering:** Custom measures calculating total estimated ridership, pre-pandemic baseline totals, mode-specific recovery percentages, total network recovery, and dynamic top/bottom mode rankings.
* **Custom UI/UX Theme:** Styled using `NYC_Transit_Sunset_Theme.json`—combining dark slate containers (`#121820` / `#1C2530`) with warm sunset amber/gold (`#E8A85C` / `#FFC412`) and cool transit steel-blue (`#82A0B2` / `#3A5A68`) accents.

---

## 🎯 Strategic Recommendations

1. **Dynamic Scheduling & Capacity Alignment:** Increase train and bus service density during **Tuesday–Thursday** peak windows while expanding off-peak weekend frequencies on high-demand trunk lines to capture leisure demand.
2. **First/Last-Mile Integration:** Synchronize outer-borough feeder bus schedules with real-time subway arrivals and expand micro-mobility hubs (bike-share/scooters) at LIRR and Metro-North terminals.
3. **Hybrid Fare Modernization:** Introduce flexible 3-day or multi-day commuter bundles alongside off-peak fare incentives on Mondays, Fridays, and weekends to balance network load.

---
## 📈 Key Performance Indicators (KPIs)

All visuals and executive scorecards are powered by explicit DAX measures tracking current ridership volume, pre-pandemic baselines, recovery percentages, and dynamic mode rankings:

| KPI Category | KPI / DAX Measure | Description & Analytical Purpose | Benchmark / Output |
| :--- | :--- | :--- | :---: |
| **Network Totals** | **Total Estimated Ridership** | Cumulative post-pandemic passenger and vehicle volume across all 7 MTA modes | Dynamic (by filter) |
| **Network Totals** | **Total Network Recovery (%)** | Ratio of `Total Estimated Ridership` to `Total Rides Pre-Pandemic` across the entire MTA network | System-wide % |
| **Mode Recovery** | **Bridges and Tunnels Recovery** | Vehicular toll crossing volume vs. pre-pandemic baseline | **~100%** |
| **Mode Recovery** | **Access-A-Ride Recovery** | ADA door-to-door paratransit trips vs. pre-pandemic baseline | **90% – 95%** |
| **Mode Recovery** | **Buses Recovery** | MTA local/express bus ridership vs. pre-pandemic baseline | **70% – 75%** |
| **Mode Recovery** | **Subway Recovery** | NYC Subway ridership vs. pre-pandemic baseline | **65% – 70%** |
| **Mode Recovery** | **LIRR & Metro-North Recovery** | Commuter rail ridership vs. pre-pandemic baselines | **60% – 65%** |
| **Mode Recovery** | **Staten Island Railway Recovery** | SIR rail ridership vs. pre-pandemic baseline | Tracked in Model |
| **Baseline Comparison** | **Current vs. Pre-Pandemic Volume** | Mode-level total ridership compared against historical pre-2020 baselines (`Subways`, `Buses`, `LIRR`, `Metro-North`, `Access-A-Ride`, `SIR`, `Bridges & Tunnels`) | Volume Delta |
| **Dynamic Ranking** | **Top & Bottom Transportation** | Hover-tooltip KPIs identifying the highest- and lowest-volume transit modes for any selected Year, Month, or Day | Mode Name |

## 📁 Repository Structure

```text
├── MTA_Cleand_Data.xlsx                        # Cleaned and structured MTA daily ridership dataset
├── MTA_Final_Project-1.pbix                    # Complete Power BI Desktop report & data model
├── MTA Daily Ridership Insights Report.docx    # Full executive analytics report & recommendations
└── README.md                                   # Project documentation
