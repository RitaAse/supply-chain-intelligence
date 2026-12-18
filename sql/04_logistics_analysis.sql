---- 			04. Logistics analysis 	--
-- 			 Route performance analysis. 		--

-- 	Inspecting relevant columns  	--

SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'supply_chain_orders'
  AND (
      column_name ILIKE '%order city%'
      OR column_name ILIKE '%order country%'
      OR column_name ILIKE '%shipping%'
      OR column_name ILIKE '%latitude%'
      OR column_name ILIKE '%longitude%'
  )
ORDER BY column_name;


-- 	Order volume by DESTINATION COUNTRY 	--


SELECT
    "Market",
    "Order Country",
    COUNT(DISTINCT "Order Id") AS total_orders,

    ROUND(
        COUNT(DISTINCT "Order Id") * 100.0
        / SUM(COUNT(DISTINCT "Order Id")) OVER (),
        2
    ) AS percentage_of_orders

FROM public.supply_chain_orders

GROUP BY
    "Market",
    "Order Country"

ORDER BY
    total_orders DESC;


--  	Late order shares by COUNTRY 	--


SELECT
    "Market",
    "Order Country",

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
    "Order Country"

HAVING
    COUNT(DISTINCT "Order Id") >= 100

ORDER BY
    late_order_share_pct DESC;


-- 	Countries contributing the most late orders 	--


SELECT
    "Market",
    "Order Country",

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
    "Order Country"

HAVING
    COUNT(DISTINCT "Order Id") >= 100

ORDER BY
    late_orders DESC

LIMIT 10;


-- 		Monthly delivery performance trends 	--


SELECT
    DATE_TRUNC('month', order_datetime)::date AS order_month,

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

WHERE order_datetime IS NOT NULL

GROUP BY DATE_TRUNC('month', order_datetime)

ORDER BY order_month;


-- 	Comparing consecutive months  	--


WITH monthly_kpis AS (
    SELECT
        DATE_TRUNC('month', order_datetime)::date AS order_month,
        COUNT(DISTINCT "Order Id") AS total_orders,
        COUNT(DISTINCT "Order Id") FILTER (
            WHERE "Delivery Status" = 'Late delivery'
        ) AS late_orders,
        COUNT(DISTINCT "Order Id") FILTER (
            WHERE "Delivery Status" = 'Late delivery'
        ) * 100.0
        / COUNT(DISTINCT "Order Id") AS late_order_share_pct
    FROM public.supply_chain_orders
    WHERE order_datetime IS NOT NULL
    GROUP BY DATE_TRUNC('month', order_datetime)
),
monthly_comparison AS (
    SELECT
        *,
        LAG(late_order_share_pct) OVER (
            ORDER BY order_month
        ) AS previous_month_late_share_pct
    FROM monthly_kpis
)
SELECT
    order_month,
    total_orders,
    late_orders,
    ROUND(late_order_share_pct, 2) AS late_order_share_pct,
    ROUND(previous_month_late_share_pct, 2)
        AS previous_month_late_share_pct,
    ROUND(
        late_order_share_pct - previous_month_late_share_pct,
        2
    ) AS change_percentage_points
FROM monthly_comparison
ORDER BY order_month;
