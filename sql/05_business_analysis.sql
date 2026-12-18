---- 			05. Business analysis 	--
-- 			 Product category delivery analysis. 		--
-- 		Which product categories have the highest number of late orders, and which have the highest late-order share?  --

SELECT
    "Category Name" AS product_category,

    COUNT(DISTINCT "Order Id") AS total_orders,

    COUNT(DISTINCT "Order Id") FILTER (
        WHERE "Delivery Status" = 'Late delivery'
    ) AS late_orders,

    ROUND(
        COUNT(DISTINCT "Order Id") FILTER (
            WHERE "Delivery Status" = 'Late delivery'
        ) * 100.0
        / COUNT(DISTINCT "Order Id"),
        2
    ) AS late_order_share_pct

FROM public.supply_chain_orders

GROUP BY "Category Name"

ORDER BY late_order_share_pct DESC;


-- 	Checking if sales values repeat within an order 	--


SELECT
    "Order Id",
    COUNT(*) AS item_rows,
    COUNT(DISTINCT "Sales") AS distinct_sales_values,
    MIN("Sales") AS minimum_sales_value,
    MAX("Sales") AS maximum_sales_value
FROM public.supply_chain_orders
GROUP BY "Order Id"
HAVING COUNT(*) > 1
ORDER BY item_rows DESC
LIMIT 10;


-- 		Late-order performance by order value 	--


WITH order_values AS (
    SELECT
        "Order Id",
        SUM("Sales") AS order_value,
        MAX("Delivery Status") AS delivery_status
    FROM public.supply_chain_orders
    GROUP BY "Order Id"
),
value_groups AS (
    SELECT
        *,
        NTILE(4) OVER (ORDER BY order_value) AS value_quartile
    FROM order_values
)
SELECT
    value_quartile,
    CASE value_quartile
        WHEN 1 THEN 'Q1 - Lowest value'
        WHEN 2 THEN 'Q2 - Lower-middle value'
        WHEN 3 THEN 'Q3 - Upper-middle value'
        WHEN 4 THEN 'Q4 - Highest value'
    END AS order_value_group,
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (
        WHERE delivery_status = 'Late delivery'
    ) AS late_orders,
    ROUND(
        COUNT(*) FILTER (
            WHERE delivery_status = 'Late delivery'
        ) * 100.0 / COUNT(*),
        2
    ) AS late_order_share_pct
FROM value_groups
GROUP BY value_quartile
ORDER BY value_quartile;


-- 	Customer analysis 		--
-- 		Does recorded late-order performance differ between Consumer, Corporate and Home Office customers? --


SELECT
    "Customer Segment" AS customer_segment,

    COUNT(DISTINCT "Order Id") AS total_orders,

    COUNT(DISTINCT "Order Id") FILTER (
        WHERE "Delivery Status" = 'Late delivery'
    ) AS late_orders,

    ROUND(
        COUNT(DISTINCT "Order Id") FILTER (
            WHERE "Delivery Status" = 'Late delivery'
        ) * 100.0
        / COUNT(DISTINCT "Order Id"),
        2
    ) AS late_order_share_pct

FROM public.supply_chain_orders

GROUP BY "Customer Segment"

ORDER BY late_order_share_pct DESC;
