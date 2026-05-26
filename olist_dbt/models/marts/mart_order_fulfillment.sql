SELECT
      seller_state,
      AVG(
          EXTRACT(EPOCH FROM (delivered_to_customer_at - purchased_at)) / 86400
      ) AS avg_delivery_days
  FROM {{ ref('int_orders_enriched') }}
  WHERE delivered_to_customer_at IS NOT NULL
  AND purchased_at IS NOT NULL
  GROUP BY seller_state
  ORDER BY avg_delivery_days