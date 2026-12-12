# Marketing Campaign Performance Analytics

## Project Overview
This project analyses marketing campaign performance using Power BI and MySQL. It explores campaign effectiveness across different campaign types, marketing channels, customer segments, and target audiences.

The goal is to understand how campaigns perform, monitor engagement, evaluate conversion rates, and assess return on investment (ROI).

## Objectives
- Evaluate campaign performance across different campaign types.
- Analyse impressions, clicks, and estimated conversions.
- Compare marketing channel effectiveness.
- Examine customer engagement and conversion rates.
- Assess campaign acquisition costs and ROI.
- Identify patterns that can support better marketing decisions.

## Tools and Technologies
- **Power BI:** Data visualisation and interactive dashboard development.
- **MySQL:** Data exploration, validation, and analysis.
- **Microsoft Excel / CSV:** Dataset storage and initial inspection.

## Dataset
The project uses a marketing campaign performance dataset containing campaign information and performance metrics.

Key fields include:
- Campaign ID
- Campaign Type
- Channel Used
- Customer Segment
- Target Audience
- Impressions
- Clicks
- Conversion Rate
- Engagement Score
- Acquisition Cost
- ROI
- Date

## Key Performance Indicators (KPIs)
The dashboard tracks:
- Total Campaigns
- Total Impressions
- Total Clicks
- Average Conversion Rate
- Average ROI
- Total Acquisition Cost

## Dashboard Features
The interactive Power BI dashboard includes:
- Marketing conversion funnel: Impressions → Clicks → Estimated Conversions.
- Campaign type performance analysis.
- ROI comparison across marketing channels.
- Customer engagement analysis.
- Acquisition cost comparison by channel.
- Conversion rate trends over time.
- Interactive filters for campaign type, channel, and target audience.

## SQL Analysis
MySQL is used to explore and analyse the dataset through queries covering:
- Dataset structure and record counts.
- Duplicate campaign ID checks.
- Campaign performance by type.
- Marketing channel performance.
- Customer segment analysis.
- Monthly campaign performance.

## Key Note
Estimated conversions are calculated using clicks multiplied by the recorded conversion rate. They are estimates, not independently recorded conversion counts.

## Project Structure
```text
Marketing-Campaign-Performance-Analytics/
│
├── Dashboard/
│   └── Marketing_Campaign_Performance_Analytics.pbix
│
├── Dataset/
│   └── marketing_campaign_dataset.csv
│
├── SQL Scripts/
│   └── Marketing_Campaign_Analysis.sql
│
├── SQL Screenshots/
│
└── README.md
```

## Conclusion
This project demonstrates the use of SQL for data analysis and Power BI for interactive reporting. It provides insights into campaign performance, customer engagement, conversion behaviour, and marketing ROI.

**Project Focus:** Marketing Analytics | SQL | Power BI | Data Visualisation
