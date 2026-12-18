---------			1. How well is the business meeting its delivery commitments? 		-----


SELECT
    COALESCE("Delivery Status", 'TOTAL') AS delivery_status,
    COUNT(*) AS order_item_rows,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM public.supply_chain_orders),
        2
    ) AS percentage_of_rows
FROM public.supply_chain_orders
GROUP BY GROUPING SETS (
    ("Delivery Status"),
    ()
)
ORDER BY
    GROUPING("Delivery Status"),
    order_item_rows DESC;
	
--				Checking delivery status consistency per order 				--

SELECT
    "Order Id",
    COUNT(*) AS order_item_rows,
    COUNT(DISTINCT "Delivery Status") AS distinct_delivery_statuses
FROM public.supply_chain_orders
GROUP BY "Order Id"
HAVING COUNT(DISTINCT "Delivery Status") > 1
ORDER BY distinct_delivery_statuses DESC;


-- 				Checking for missing delivery statuses  				--

SELECT
    COUNT(*) AS total_item_rows,
    COUNT(*) FILTER (
        WHERE "Delivery Status" IS NULL
    ) AS rows_missing_delivery_status,
    COUNT(DISTINCT "Order Id") AS unique_orders
FROM public.supply_chain_orders;

--		Calculating order-level delivery KPI  	--


SELECT
    COUNT(DISTINCT "Order Id") AS total_orders,

    COUNT(DISTINCT "Order Id") FILTER (
        WHERE "Delivery Status" = 'Late delivery'
    ) AS late_orders,

    COUNT(DISTINCT "Order Id") FILTER (
        WHERE "Delivery Status" = 'Shipping canceled'
    ) AS canceled_orders,

    COUNT(DISTINCT "Order Id") FILTER (
        WHERE "Delivery Status" <> 'Shipping canceled'
    ) AS non_canceled_orders,

    ROUND(
        COUNT(DISTINCT "Order Id") FILTER (
            WHERE "Delivery Status" = 'Late delivery'
        ) * 100.0
        /
        NULLIF(
            COUNT(DISTINCT "Order Id") FILTER (
                WHERE "Delivery Status" <> 'Shipping canceled'
            ),
            0
        ),
        2
    ) AS late_delivery_rate_pct

FROM public.supply_chain_orders;

-- 			Answering the business question  		--

WITH order_status AS (
    SELECT
        "Order Id",
        MAX("Delivery Status") AS delivery_status
    FROM public.supply_chain_orders
    GROUP BY "Order Id"
)
SELECT
    delivery_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage_of_orders
FROM order_status
GROUP BY delivery_status
ORDER BY total_orders DESC;
