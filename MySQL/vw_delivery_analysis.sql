CREATE 
    ALGORITHM = UNDEFINED 
    DEFINER = `root`@`localhost` 
    SQL SECURITY DEFINER
VIEW `delivery_risk_analysis`.`vw_delivery_analysis` AS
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
        `oi`.`product_id` AS `product_id`,
        `oi`.`seller_id` AS `seller_id`,
        `oi`.`price` AS `price`,
        `oi`.`freight_value` AS `freight_value`
    FROM
        ((`delivery_risk_analysis`.`orders` `o`
        LEFT JOIN `delivery_risk_analysis`.`customers` `c` ON ((`o`.`customer_id` = `c`.`customer_id`)))
        LEFT JOIN `delivery_risk_analysis`.`order_items` `oi` ON ((`o`.`order_id` = `oi`.`order_id`)))