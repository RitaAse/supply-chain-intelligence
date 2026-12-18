SELECT version();

SELECT COUNT(*) AS total_rows
FROM supply_chain_orders;

-- 					Checking data type
SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'supply_chain_orders'
ORDER BY ordinal_position;

-- 				Checking date records
SELECT
    "order date (DateOrders)" AS order_date,
    "shipping date (DateOrders)" AS shipping_date
FROM public.supply_chain_orders
LIMIT 10;

-- 						Parsing dates stored as text using explicit formats.

SELECT
    "order date (DateOrders)" AS original_order_date,
    "order date (DateOrders)"::timestamp AS converted_order_date,

    "shipping date (DateOrders)" AS original_shipping_date,
    TO_TIMESTAMP(
        "shipping date (DateOrders)",
        'MM/DD/YYYY HH24:MI'
    )::timestamp AS converted_shipping_date

FROM public.supply_chain_orders
LIMIT 10;

-- 					Creating properly typed date columns

ALTER TABLE public.supply_chain_orders
ADD COLUMN order_datetime TIMESTAMP,
ADD COLUMN shipping_datetime TIMESTAMP;

-- 			Defining newly added columns

UPDATE public.supply_chain_orders
SET
    order_datetime = "order date (DateOrders)"::timestamp,
    shipping_datetime = TO_TIMESTAMP(
        "shipping date (DateOrders)",
        'MM/DD/YYYY HH24:MI'
    )::timestamp;
-- 

SELECT
    COUNT(*) AS total_rows,
    COUNT(order_datetime) AS populated_order_dates,
    COUNT(shipping_datetime) AS populated_shipping_dates
FROM public.supply_chain_orders;


SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'supply_chain_orders'
  AND column_name IN ('order_datetime', 'shipping_datetime');


-- 			Validate order-item uniqueness
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT "Order Item Id") AS unique_order_items,
    COUNT(*) - COUNT(DISTINCT "Order Item Id") AS duplicate_item_rows
FROM public.supply_chain_orders;


--		Validating delivery delay fields

SELECT
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (
        WHERE shipping_delay_days =
              "Days for shipping (real)" -
              "Days for shipment (scheduled)"
    ) AS matching_delay_rows,
    COUNT(*) FILTER (
        WHERE shipping_delay_days <>
              "Days for shipping (real)" -
              "Days for shipment (scheduled)"
    ) AS mismatching_delay_rows
FROM public.supply_chain_orders;


--			Validating the binary flag
SELECT
    is_shipping_delayed,
    COUNT(*) AS row_count
FROM public.supply_chain_orders
GROUP BY is_shipping_delayed
ORDER BY is_shipping_delayed;