SELECT
      customer_id,
      COUNT(DISTINCT order_id) AS total_orders
  FROM {{ ref('stg_orders') }} 
  GROUP BY customer_id
  HAVING COUNT(DISTINCT order_id) > 1