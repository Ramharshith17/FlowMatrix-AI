-- ====================================================================
-- KPI CALCULATIONS & VIEW DEFINITIONS
-- ====================================================================
USE logistics_db;

-- --------------------------------------------------------------------
-- VIEW 1: Courier Score Card View
-- Formula: (On_Time_Pct * 0.50) + ((1 - Delay_Rate) * 100 * 0.30) + (Avg_Rating / 5 * 100 * 0.20)
-- --------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_courier_scorecard AS
SELECT 
    delivery_partner,
    COUNT(*) AS total_shipments,
    ROUND(AVG(on_time_flag) * 100, 2) AS on_time_pct,
    ROUND((1 - AVG(on_time_flag)) * 100, 2) AS delay_rate_pct,
    ROUND(AVG(CASE WHEN delay_hours > 0 THEN delay_hours ELSE NULL END), 2) AS avg_delay_hours,
    ROUND(AVG(customer_rating), 2) AS avg_customer_rating,
    ROUND(
        (AVG(on_time_flag) * 100 * 0.50) + 
        (AVG(on_time_flag) * 100 * 0.30) + 
        ((AVG(customer_rating) / 5.0) * 100 * 0.20), 
        1
    ) AS courier_score,
    CASE 
        WHEN ((AVG(on_time_flag) * 100 * 0.50) + (AVG(on_time_flag) * 100 * 0.30) + ((AVG(customer_rating) / 5.0) * 100 * 0.20)) >= 85 THEN 'Excellent'
        WHEN ((AVG(on_time_flag) * 100 * 0.50) + (AVG(on_time_flag) * 100 * 0.30) + ((AVG(customer_rating) / 5.0) * 100 * 0.20)) >= 70 THEN 'Good'
        WHEN ((AVG(on_time_flag) * 100 * 0.50) + (AVG(on_time_flag) * 100 * 0.30) + ((AVG(customer_rating) / 5.0) * 100 * 0.20)) >= 55 THEN 'Monitor'
        ELSE 'Critical'
    END AS status
FROM deliveries
GROUP BY delivery_partner;

-- --------------------------------------------------------------------
-- VIEW 2: Operational Bottleneck Heatmap View
-- --------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_regional_bottlenecks AS
SELECT 
    region,
    delivery_mode,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN on_time_flag = 0 THEN 1 ELSE 0 END) AS delayed_orders,
    ROUND((1 - AVG(on_time_flag)) * 100, 2) AS delay_rate_pct,
    ROUND(AVG(CASE WHEN delay_hours > 0 THEN delay_hours ELSE NULL END), 2) AS avg_delay_duration_hrs
FROM deliveries
GROUP BY region, delivery_mode;
