CREATE 
    ALGORITHM = UNDEFINED 
    DEFINER = `root`@`localhost` 
    SQL SECURITY DEFINER
VIEW `delivery_risk_analysis`.`vw_delivery_risk_analysis` AS
    SELECT 
        `delivery_risk_analysis`.`vw_order_level_analysis`.`order_id` AS `order_id`,
        `delivery_risk_analysis`.`vw_order_level_analysis`.`customer_id` AS `customer_id`,
        `delivery_risk_analysis`.`vw_order_level_analysis`.`customer_city` AS `customer_city`,
        `delivery_risk_analysis`.`vw_order_level_analysis`.`customer_state` AS `customer_state`,
        `delivery_risk_analysis`.`vw_order_level_analysis`.`order_status` AS `order_status`,
        `delivery_risk_analysis`.`vw_order_level_analysis`.`order_purchase_timestamp` AS `order_purchase_timestamp`,
        `delivery_risk_analysis`.`vw_order_level_analysis`.`order_delivered_carrier_date` AS `order_delivered_carrier_date`,
        `delivery_risk_analysis`.`vw_order_level_analysis`.`order_delivered_customer_date` AS `order_delivered_customer_date`,
        `delivery_risk_analysis`.`vw_order_level_analysis`.`order_estimated_delivery_date` AS `order_estimated_delivery_date`,
        `delivery_risk_analysis`.`vw_order_level_analysis`.`total_items` AS `total_items`,
        `delivery_risk_analysis`.`vw_order_level_analysis`.`total_price` AS `total_price`,
        `delivery_risk_analysis`.`vw_order_level_analysis`.`total_freight` AS `total_freight`,
        `delivery_risk_analysis`.`vw_order_level_analysis`.`total_payment` AS `total_payment`,
        `delivery_risk_analysis`.`vw_order_level_analysis`.`average_review_score` AS `average_review_score`,
        `delivery_risk_analysis`.`vw_order_level_analysis`.`review_count` AS `review_count`,
        (TO_DAYS(`delivery_risk_analysis`.`vw_order_level_analysis`.`order_delivered_customer_date`) - TO_DAYS(`delivery_risk_analysis`.`vw_order_level_analysis`.`order_purchase_timestamp`)) AS `actual_delivery_days`,
        (TO_DAYS(`delivery_risk_analysis`.`vw_order_level_analysis`.`order_delivered_customer_date`) - TO_DAYS(`delivery_risk_analysis`.`vw_order_level_analysis`.`order_estimated_delivery_date`)) AS `delay_days`,
        (CASE
            WHEN (`delivery_risk_analysis`.`vw_order_level_analysis`.`order_delivered_customer_date` IS NULL) THEN 'Not Delivered'
            WHEN (`delivery_risk_analysis`.`vw_order_level_analysis`.`order_delivered_customer_date` > `delivery_risk_analysis`.`vw_order_level_analysis`.`order_estimated_delivery_date`) THEN 'Late'
            ELSE 'On Time'
        END) AS `delivery_status`
    FROM
        `delivery_risk_analysis`.`vw_order_level_analysis`