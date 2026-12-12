CREATE DATABASE IF NOT EXISTS marketing_analysis;

USE marketing_analysis;

SELECT DATABASE();
USE marketing_analysis;

SHOW TABLES;

DESCRIBE marketing_campaign_dataset;
SELECT
    COUNT(*) AS total_records
FROM marketing_campaign_dataset;
SELECT
    SUM(Campaign_ID IS NULL) AS missing_campaign_id,
    SUM(Company IS NULL) AS missing_company,
    SUM(Campaign_Type IS NULL) AS missing_campaign_type,
    SUM(Target_Audience IS NULL) AS missing_target_audience,
    SUM(Duration IS NULL) AS missing_duration,
    SUM(Channel_Used IS NULL) AS missing_channel,
    SUM(Conversion_Rate IS NULL) AS missing_conversion_rate,
    SUM(Acquisition_Cost IS NULL) AS missing_acquisition_cost,
    SUM(ROI IS NULL) AS missing_roi,
    SUM(Location IS NULL) AS missing_location,
    SUM(Language IS NULL) AS missing_language,
    SUM(Clicks IS NULL) AS missing_clicks,
    SUM(Impressions IS NULL) AS missing_impressions,
    SUM(Engagement_Score IS NULL) AS missing_engagement,
    SUM(Customer_Segment IS NULL) AS missing_customer_segment,
    SUM(Date IS NULL) AS missing_date
FROM marketing_campaign_dataset;
SELECT
    Campaign_ID,
    COUNT(*) AS duplicate_count
FROM marketing_campaign_dataset
GROUP BY Campaign_ID
HAVING COUNT(*) > 1;
SELECT
    Campaign_Type,
    COUNT(*) AS total_campaigns,
    ROUND(AVG(Conversion_Rate), 4) AS average_conversion_rate,
    ROUND(AVG(ROI), 2) AS average_roi
FROM marketing_campaign_dataset
GROUP BY Campaign_Type
ORDER BY average_roi DESC;
SELECT
    Channel_Used,
    SUM(Impressions) AS total_impressions,
    SUM(Clicks) AS total_clicks,
    ROUND(AVG(Conversion_Rate), 4) AS average_conversion_rate,
    ROUND(AVG(ROI), 2) AS average_roi
FROM marketing_campaign_dataset
GROUP BY Channel_Used
ORDER BY total_clicks DESC;
SELECT
    Customer_Segment,
    COUNT(*) AS campaign_count,
    ROUND(AVG(Conversion_Rate), 4) AS average_conversion_rate,
    ROUND(AVG(Engagement_Score), 2) AS average_engagement
FROM marketing_campaign_dataset
GROUP BY Customer_Segment
ORDER BY average_conversion_rate DESC;
SELECT
    YEAR(STR_TO_DATE(Date, '%Y-%m-%d')) AS campaign_year,
    MONTH(STR_TO_DATE(Date, '%Y-%m-%d')) AS campaign_month,
    COUNT(*) AS campaign_count,
    ROUND(AVG(Conversion_Rate), 4) AS average_conversion_rate,
    ROUND(AVG(ROI), 2) AS average_roi
FROM marketing_campaign_dataset
GROUP BY campaign_year, campaign_month
ORDER BY campaign_year, campaign_month;