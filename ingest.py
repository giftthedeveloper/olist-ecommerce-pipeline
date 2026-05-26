import pandas as pd
from sqlalchemy import create_engine 

engine = create_engine("postgresql+psycopg2://olist_user:olist_password@localhost:5632/olist_db")
customers_data_df = pd.read_csv('./data/olist_customers_dataset.csv')
location_data_df = pd.read_csv('./data/olist_geolocation_dataset.csv')
order_items_df = pd.read_csv('./data/olist_order_items_dataset.csv')
order_payments_df = pd.read_csv('./data/olist_order_payments_dataset.csv')
order_reviews_df = pd.read_csv('./data/olist_order_reviews_dataset.csv')
orders_df = pd.read_csv('./data/olist_orders_dataset.csv')
products_df = pd.read_csv('./data/olist_products_dataset.csv')
sellers_df = pd.read_csv('./data/olist_sellers_dataset.csv')
product_category_name_translation_df = pd.read_csv('./data/product_category_name_translation.csv')


customers_data_df.to_sql("customers", con=engine, if_exists="replace")
location_data_df.to_sql("geolocation", con=engine, if_exists="replace")
order_items_df.to_sql("order_items", con=engine, if_exists="replace")
order_payments_df.to_sql("order_payments", con=engine, if_exists="replace")
order_reviews_df.to_sql("order_reviews", con=engine, if_exists="replace")
orders_df.to_sql("orders", con=engine, if_exists="replace")
products_df.to_sql("products", con=engine, if_exists="replace")
sellers_df.to_sql("sellers", con=engine, if_exists="replace")
product_category_name_translation_df.to_sql("product_category_translation", con=engine, if_exists="replace")
