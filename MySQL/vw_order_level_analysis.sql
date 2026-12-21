CREATE 
    ALGORITHM = UNDEFINED 
    DEFINER = `root`@`localhost` 
    SQL SECURITY DEFINER
VIEW `delivery_risk_analysis`.`vw_order_level_analysis` AS
    SELECT 
        `o`.`order_id` AS `order_id`,
        `o`.`customer_id` AS `customer_id`,
        `c`.`customer_city` AS `customer_city`,
        `c`.`customer_state` AS `customer_state`,
        `o`.`order_status` AS `order_status`,
        `o`.`order_purchase_timestamp` AS `order_purchase_timestamp`,
        `o`.`order_delivered_carrier_date` AS `order_delivered_carrier_date`,
        `o`.`order_delivered_customer_date` AS `order_delivered_customer_date`,
        `o`.`order_estimated_delivery_date` AS `order_estimated_delivery_date`,
        `oi`.`total_items` AS `total_items`,
        `oi`.`total_price` AS `total_price`,
        `oi`.`total_freight` AS `total_freight`,
        `p`.`total_payment` AS `total_payment`,
        `r`.`average_review_score` AS `average_review_score`,
        `r`.`review_count` AS `review_count`
    FROM
        ((((`delivery_risk_analysis`.`orders` `o`
        LEFT JOIN `delivery_risk_analysis`.`customers` `c` ON ((`o`.`customer_id` = `c`.`customer_id`)))
        LEFT JOIN (SELECT 
            `delivery_risk_analysis`.`order_items`.`order_id` AS `order_id`,
                COUNT(0) AS `total_items`,
                SUM(`delivery_risk_analysis`.`order_items`.`price`) AS `total_price`,
                SUM(`delivery_risk_analysis`.`order_items`.`freight_value`) AS `total_freight`
        FROM
            `delivery_risk_analysis`.`order_items`
        GROUP BY `delivery_risk_analysis`.`order_items`.`order_id`) `oi` ON ((`o`.`order_id` = `oi`.`order_id`)))
        LEFT JOIN (SELECT 
            `delivery_risk_analysis`.`order_payments`.`order_id` AS `order_id`,
                SUM(`delivery_risk_analysis`.`order_payments`.`payment_value`) AS `total_payment`
        FROM
            `delivery_risk_analysis`.`order_payments`
        GROUP BY `delivery_risk_analysis`.`order_payments`.`order_id`) `p` ON ((`o`.`order_id` = `p`.`order_id`)))
        LEFT JOIN (SELECT 
            `delivery_risk_analysis`.`order_reviews`.`order_id` AS `order_id`,
                AVG(`delivery_risk_analysis`.`order_reviews`.`review_score`) AS `average_review_score`,
                COUNT(0) AS `review_count`
        FROM
            `delivery_risk_analysis`.`order_reviews`
        GROUP BY `delivery_risk_analysis`.`order_reviews`.`order_id`) `r` ON ((`o`.`order_id` = `r`.`order_id`)))