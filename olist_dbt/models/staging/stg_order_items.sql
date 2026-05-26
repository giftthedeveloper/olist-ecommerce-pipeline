
  SELECT
      order_id,
      order_item_id,
      product_id,
      seller_id,
      shipping_limit_date::timestamp AS shipping_limit_at,
      price,
      freight_value
  FROM {{ source('raw', 'order_items') }}
  WHERE order_id IS NOT NULL
  
