
  SELECT
      order_id,
      customer_id,
      order_status,
      order_purchase_timestamp::timestamp      AS purchased_at,
      order_approved_at::timestamp             AS approved_at,
      order_delivered_carrier_date::timestamp  AS delivered_to_carrier_at,
      order_delivered_customer_date::timestamp AS delivered_to_customer_at,
      order_estimated_delivery_date::timestamp AS estimated_delivery_at
  FROM {{ source('raw', 'orders') }}
  WHERE order_id IS NOT NULL