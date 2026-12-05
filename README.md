# Telecom OTT & Video Streaming Consumption Analytics

![Python](https://img.shields.io/badge/Python-Pandas_%26_Matplotlib-3776AB?style=flat-square&logo=python&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Window_Functions_%26_CTEs-336791?style=flat-square&logo=postgresql&logoColor=white)
![Excel](https://img.shields.io/badge/Excel-Executive_Workbook-217346?style=flat-square&logo=microsoftexcel&logoColor=white)

Descriptive analytics and audience behavior study of **4,038 video streaming playback events** across **3,675 unique telecom households** (**1,691.1 total watch hours**), combining **SQL**, **Python**, **Excel**, and executive storytelling to drive content programming, Smart TV UX, and retention strategy.

![Top Genres and Regions](docs/img/streaming_kpis_overview.png)

## Executive KPI Summary

| Dimension | Key Finding | Strategic Implication |
|---|---|---|
| **Active Audience** | **3,675 unique customers** (4,038 events · 1.10 events/user) | Broad reach with low monthly depth — high upside for autoplay & episodic retention. |
| **Leading Genres** | **Serie-Telenovela** (449.3 hrs, 26.6%) & **Serie-Drama** (334.1 hrs, 19.8%) | Episodic telenovelas and dramas drive 46.4% of total platform watch time. |
| **Device Behavior** | **98.1% Smart TV** · **99.78% single-device** (only 8 multi-device users) | Strictly living-room consumption; Smart TV app speed and HD quality govern churn. |
| **Regional Affinity** | **CDMX** (33.9%) & **Monterrey** (11.6%); North favors Action/Western, Center favors Telenovelas | Geo-personalized home-screen carousels can lift discovery and session depth. |
| **Temporal Pattern** | **52% of screentime** occurs Fri–Sun (peak Sun Mar 3: 145.2 hrs) | Schedule flagship premieres and episode drops on Fridays at 18:00. |
| **Top Titles** | *El Señor de los Cielos* (100.3 hrs) & *El gallo de oro* (91.3 hrs) | Multi-season tentpole series anchor catalog retention. |
| **Recurrence** | **91.9% Light Users** (1 active day/month) · 7.9% Medium (2–3 days) | Prime opportunity for automated "next episode" nudges and loyalty triggers. |
| **Completion & Audio** | **84.1% avg completion** in series · **54.2% Spanish audio preference** | Neutral Spanish dubbing is critical for converting English-language catalog. |

![Daily Consumption Trend](docs/img/daily_consumption_trend.png)

## Repository Structure

```text
├── sql/
│   └── video_analytics_queries.sql       # 7 production SQL queries (CTEs & Window Functions)
├── src/
│   └── analyze_streaming.py              # Reproducible Python EDA script
├── data/
│   └── video_consumption_clean.csv       # 4,038 playback records (March 2024)
├── reports/
│   ├── Analisis_Consumo_Video.xlsx       # Full KPI dashboard & analytical workbook
│   └── Presentacion_Ejecutiva_Consumo_Video.pdf  # Executive slide deck
└── docs/img/                             # Analytical charts
```

## Author

**Wembley Emmanuel Ibarra Tepato** · Data Science, BI & Quantitative Analytics
