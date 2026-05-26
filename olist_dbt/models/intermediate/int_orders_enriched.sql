SELECT
      o.order_id,
      o.customer_id,
      o.order_status,
      o.purchased_at,
      o.delivered_to_customer_at,
      o.estimated_delivery_at,
      oi.product_id,
      oi.seller_id,
      oi.price,
      oi.freight_value,
      s.seller_state
  FROM {{ ref('stg_orders') }} o
  JOIN {{ ref('stg_order_items') }} oi ON o.order_id = oi.order_id
  JOIN {{ ref('stg_sellers') }} s ON oi.seller_id = s.seller_id