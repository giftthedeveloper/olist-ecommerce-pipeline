
  SELECT
      seller_id,
      seller_zip_code_prefix AS seller_zip_code,
      seller_city,
      seller_state
  FROM {{ source('raw', 'sellers') }}
  WHERE seller_id IS NOT NULL
