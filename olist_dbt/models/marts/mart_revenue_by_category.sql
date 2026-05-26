SELECT
      p.product_category AS product_category,
      SUM(i.price + i.freight_value) AS total_revenue
  FROM {{ ref('int_orders_enriched') }} i
  JOIN {{ ref('stg_products') }} p ON i.product_id = p.product_id
  WHERE p.product_category IS NOT NULL
  GROUP BY p.product_category
  ORDER BY total_revenue DESC