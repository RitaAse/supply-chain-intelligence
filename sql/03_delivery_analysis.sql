--- 0.3 Delivery analysis

---------			2: Where are delivery delays concentrated geographically?		-----


-- 		Understanding order volumen by MARKET 	--




SELECT
    "Market",
    COUNT(DISTINCT "Order Id") AS total_orders,
    ROUND(
        COUNT(DISTINCT "Order Id") * 100.0
        / SUM(COUNT(DISTINCT "Order Id")) OVER (),
        2
    ) AS percentage_of_orders
FROM public.supply_chain_orders
GROUP BY "Market"
ORDER BY total_orders DESC;

-- 			Late delivery rates by Market 	--

SELECT
    "Market",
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
    ) AS late_delivery_rate_pct
FROM public.supply_chain_orders
GROUP BY "Market"
ORDER BY late_delivery_rate_pct DESC;

-- 			Are there specific regions where late deliveries are more common? 		--

-- 		Order volume by REGION 	--

SELECT
    "Market",
    "Order Region",
    COUNT(DISTINCT "Order Id") AS total_orders,
    ROUND(
        COUNT(DISTINCT "Order Id") * 100.0
        / SUM(COUNT(DISTINCT "Order Id")) OVER (),
        2
    ) AS percentage_of_orders
FROM public.supply_chain_orders
GROUP BY
    "Market",
    "Order Region"
ORDER BY
    total_orders DESC;


-- 	Regions with the highest delivery rates 	--

SELECT
    "Market",
    "Order Region",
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

GROUP BY
    "Market",
    "Order Region"

ORDER BY
    late_order_share_pct DESC;

---- 	Delivery performance by SHIPPING MODE.  	----
-- 		Order volume by shipping mode  	 	--

SELECT
    "Shipping Mode",
    COUNT(DISTINCT "Order Id") AS total_orders,

    ROUND(
        COUNT(DISTINCT "Order Id") * 100.0
        / SUM(COUNT(DISTINCT "Order Id")) OVER (),
        2
    ) AS percentage_of_orders

FROM public.supply_chain_orders

GROUP BY
    "Shipping Mode"

ORDER BY
    total_orders DESC;


-- 		Late-delivery rates by shipping mode 		--

SELECT
    "Shipping Mode",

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

GROUP BY
    "Shipping Mode"

ORDER BY
    late_order_share_pct DESC;


-- 		Scheduled shipping days by mode 	--


SELECT
    "Shipping Mode",
    "Days for shipment (scheduled)" AS scheduled_shipping_days,
    COUNT(DISTINCT "Order Id") AS total_orders
FROM public.supply_chain_orders
GROUP BY
    "Shipping Mode",
    "Days for shipment (scheduled)"
ORDER BY
    "Shipping Mode",
    scheduled_shipping_days;

-- 		Comparing actual and scheduled shipping duration 	--

SELECT
    "Shipping Mode",

    COUNT(DISTINCT "Order Id") AS total_orders,

    COUNT(DISTINCT "Order Id") FILTER (
        WHERE "Days for shipping (real)"
            > "Days for shipment (scheduled)"
    ) AS orders_exceeding_schedule,

    ROUND(
        COUNT(DISTINCT "Order Id") FILTER (
            WHERE "Days for shipping (real)"
                > "Days for shipment (scheduled)"
        ) * 100.0
        / COUNT(DISTINCT "Order Id"),
        2
    ) AS schedule_exceedance_pct

FROM public.supply_chain_orders

GROUP BY
    "Shipping Mode"

ORDER BY
    schedule_exceedance_pct DESC;


-- 		Validating the First Class result 	--


SELECT
    "Days for shipping (real)" AS actual_shipping_days,
    "Days for shipment (scheduled)" AS scheduled_shipping_days,
    "Delivery Status",
    COUNT(DISTINCT "Order Id") AS total_orders
FROM public.supply_chain_orders
WHERE "Shipping Mode" = 'First Class'
GROUP BY
    "Days for shipping (real)",
    "Days for shipment (scheduled)",
    "Delivery Status"
ORDER BY
    actual_shipping_days,
    "Delivery Status";