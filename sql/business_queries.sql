-- ====================================================================
-- LOGISTICS DELIVERY DELAY & COURIER PERFORMANCE ANALYTICS
-- SQL Business Analysis Library (MySQL / ANSI SQL Compatible)
-- Database: logistics_db
-- Target Table: deliveries (featured_logistics.csv)
-- ====================================================================

CREATE DATABASE IF NOT EXISTS logistics_db;
USE logistics_db;

-- --------------------------------------------------------------------
-- TABLE DDL SCHEMA DEFINITION
-- --------------------------------------------------------------------
DROP TABLE IF EXISTS deliveries;
CREATE TABLE deliveries (
    delivery_id INT PRIMARY KEY,
    delivery_partner VARCHAR(50),
    vehicle_type VARCHAR(50),
    package_type VARCHAR(50),
    delivery_mode VARCHAR(50),
    region VARCHAR(50),
    weather_condition VARCHAR(50),
    distance_km DECIMAL(8, 2),
    package_weight_kg DECIMAL(8, 2),
    delivery_time_hours INT,
    expected_time_hours INT,
    delayed VARCHAR(10),
    delivery_rating INT,
    delay_status VARCHAR(20),
    customer_rating INT,
    delay_hours INT,
    on_time_flag INT,
    risk_category VARCHAR(20),
    delay_reason VARCHAR(100),
    month_num INT,
    month_name VARCHAR(10)
);

-- ====================================================================
-- PHASE 5: BUSINESS QUESTIONS SQL QUERIES
-- ====================================================================

-- --------------------------------------------------------------------
-- QUERY 1: Overall Logistics Performance KPIs (Executive Summary)
-- Business Question 1: What is the overall on-time delivery rate across all 25,000 orders?
-- --------------------------------------------------------------------
SELECT 
    COUNT(*) AS total_orders,
    SUM(on_time_flag) AS on_time_orders,
    COUNT(*) - SUM(on_time_flag) AS delayed_orders,
    ROUND(SUM(on_time_flag) / COUNT(*) * 100, 2) AS on_time_delivery_pct,
    ROUND((1 - (SUM(on_time_flag) / COUNT(*))) * 100, 2) AS overall_delay_pct,
    ROUND(AVG(CASE WHEN delay_hours > 0 THEN delay_hours ELSE NULL END), 2) AS avg_delay_hours,
    ROUND(AVG(customer_rating), 2) AS avg_customer_rating
FROM deliveries;

-- --------------------------------------------------------------------
-- QUERY 2: Courier Performance Rankings & SLA Compliance
-- Business Question 2: Which courier/delivery partner has the highest delay rate?
-- --------------------------------------------------------------------
SELECT 
    delivery_partner,
    COUNT(*) AS total_orders,
    SUM(on_time_flag) AS on_time_orders,
    COUNT(*) - SUM(on_time_flag) AS delayed_orders,
    ROUND(AVG(on_time_flag) * 100, 2) AS on_time_pct,
    ROUND((1 - AVG(on_time_flag)) * 100, 2) AS delay_rate_pct,
    ROUND(AVG(CASE WHEN delay_hours > 0 THEN delay_hours ELSE NULL END), 2) AS avg_delay_hours,
    ROUND(AVG(customer_rating), 2) AS avg_customer_rating,
    DENSE_RANK() OVER (ORDER BY AVG(on_time_flag) DESC) AS rank_by_on_time
FROM deliveries
GROUP BY delivery_partner
ORDER BY delay_rate_pct ASC;

-- --------------------------------------------------------------------
-- QUERY 3: Regional Performance & Delivery Bottlenecks
-- Business Question 3: Which region has the worst delivery performance?
-- --------------------------------------------------------------------
SELECT 
    region,
    COUNT(*) AS total_orders,
    SUM(on_time_flag) AS on_time_orders,
    COUNT(*) - SUM(on_time_flag) AS delayed_orders,
    ROUND(AVG(on_time_flag) * 100, 2) AS on_time_pct,
    ROUND((1 - AVG(on_time_flag)) * 100, 2) AS delay_rate_pct,
    ROUND(AVG(CASE WHEN delay_hours > 0 THEN delay_hours ELSE NULL END), 2) AS avg_delay_hours,
    ROUND(AVG(customer_rating), 2) AS avg_customer_rating
FROM deliveries
GROUP BY region
ORDER BY delay_rate_pct DESC;

-- --------------------------------------------------------------------
-- QUERY 4: Weather Impact on Delivery Delays
-- Business Question 4: Does weather condition impact delay rate? Which weather causes most delays?
-- --------------------------------------------------------------------
SELECT 
    weather_condition,
    COUNT(*) AS total_shipments,
    ROUND(AVG(on_time_flag) * 100, 2) AS on_time_pct,
    ROUND((1 - AVG(on_time_flag)) * 100, 2) AS delay_rate_pct,
    ROUND(AVG(CASE WHEN delay_hours > 0 THEN delay_hours ELSE NULL END), 2) AS avg_delay_hours,
    ROUND(AVG(distance_km), 1) AS avg_distance_km
FROM deliveries
GROUP BY weather_condition
ORDER BY delay_rate_pct DESC;

-- --------------------------------------------------------------------
-- QUERY 5: Delivery Mode Efficiency & SLA Violation
-- Business Question 5: Which delivery mode (Standard, Express, Same Day) has the most delays?
-- --------------------------------------------------------------------
SELECT 
    delivery_mode,
    COUNT(*) AS total_orders,
    ROUND(AVG(on_time_flag) * 100, 2) AS on_time_pct,
    ROUND((1 - AVG(on_time_flag)) * 100, 2) AS delay_rate_pct,
    ROUND(AVG(CASE WHEN delay_hours > 0 THEN delay_hours ELSE NULL END), 2) AS avg_delay_hours,
    ROUND(AVG(expected_time_hours), 2) AS avg_expected_sla_hours,
    ROUND(AVG(delivery_time_hours), 2) AS avg_actual_delivery_hours
FROM deliveries
GROUP BY delivery_mode
ORDER BY delay_rate_pct DESC;

-- --------------------------------------------------------------------
-- QUERY 6: Monthly Performance Trend (Seasonality & Tracking)
-- Business Question 6: Has delivery performance improved or worsened month by month?
-- --------------------------------------------------------------------
SELECT 
    month_num,
    month_name,
    COUNT(*) AS total_orders,
    ROUND(AVG(on_time_flag) * 100, 2) AS on_time_pct,
    ROUND((1 - AVG(on_time_flag)) * 100, 2) AS delay_rate_pct,
    ROUND(AVG(CASE WHEN delay_hours > 0 THEN delay_hours ELSE NULL END), 2) AS avg_delay_hours
FROM deliveries
GROUP BY month_num, month_name
ORDER BY month_num ASC;

-- --------------------------------------------------------------------
-- QUERY 7: High-Risk Courier × Region Combinations
-- Business Question 7: Which courier-region combination is the highest risk?
-- --------------------------------------------------------------------
SELECT 
    delivery_partner,
    region,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN on_time_flag = 0 THEN 1 ELSE 0 END) AS delayed_orders,
    ROUND((1 - AVG(on_time_flag)) * 100, 2) AS delay_rate_pct,
    ROUND(AVG(CASE WHEN delay_hours > 0 THEN delay_hours ELSE NULL END), 2) AS avg_delay_hours,
    ROUND(AVG(customer_rating), 2) AS avg_rating
FROM deliveries
GROUP BY delivery_partner, region
HAVING COUNT(*) >= 100
ORDER BY delay_rate_pct DESC
LIMIT 10;

-- --------------------------------------------------------------------
-- QUERY 8: Root Cause Delay Reason Breakdown
-- --------------------------------------------------------------------
SELECT 
    delay_reason,
    COUNT(*) AS incident_count,
    ROUND(COUNT(*) / (SELECT COUNT(*) FROM deliveries WHERE on_time_flag = 0) * 100, 2) AS pct_of_total_delays,
    ROUND(AVG(CASE WHEN delay_hours > 0 THEN delay_hours ELSE NULL END), 2) AS avg_delay_hours
FROM deliveries
WHERE on_time_flag = 0
GROUP BY delay_reason
ORDER BY incident_count DESC;

-- --------------------------------------------------------------------
-- QUERY 9: Vehicle Type Performance and Delivery Efficiency
-- --------------------------------------------------------------------
SELECT 
    vehicle_type,
    COUNT(*) AS total_deliveries,
    ROUND(AVG(on_time_flag) * 100, 2) AS on_time_pct,
    ROUND((1 - AVG(on_time_flag)) * 100, 2) AS delay_rate_pct,
    ROUND(AVG(distance_km), 2) AS avg_distance_km,
    ROUND(AVG(CASE WHEN delay_hours > 0 THEN delay_hours ELSE NULL END), 2) AS avg_delay_hours
FROM deliveries
GROUP BY vehicle_type
ORDER BY delay_rate_pct DESC;

-- --------------------------------------------------------------------
-- QUERY 10: High-Value Package Category & Region Matrix
-- --------------------------------------------------------------------
SELECT 
    package_type,
    region,
    COUNT(*) AS shipment_volume,
    ROUND((1 - AVG(on_time_flag)) * 100, 2) AS delay_rate_pct,
    ROUND(AVG(customer_rating), 2) AS avg_rating
FROM deliveries
GROUP BY package_type, region
ORDER BY delay_rate_pct DESC;
