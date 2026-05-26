
  SELECT
      product_id,
      product_category_name AS product_category,
      product_name_lenght AS product_name_length,
      product_description_lenght AS product_description_length,
      product_photos_qty AS product_photos_quantity,
      product_weight_g AS product_weight_grams, 
      product_length_cm AS product_length_cm,
      product_height_cm AS product_height_cm,
      product_width_cm AS product_width_cm
  FROM {{ source('raw', 'products') }}
  WHERE product_id IS NOT NULL
