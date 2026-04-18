\copy roles(id,name)
FROM 'C:/Docs/imports/roles.csv'
CSV HEADER;

\copy users(id,login,password_hash,full_name,role_id)
FROM 'C:/Docs/imports/users.csv'
CSV HEADER;

\copy categories(id,name)
FROM 'C:/Docs/imports/categories.csv'
CSV HEADER;

\copy manufacturers(id,name)
FROM 'C:/Docs/imports/manufacturers.csv'
CSV HEADER;

\copy suppliers(id,name)
FROM 'C:/Docs/imports/suppliers.csv'
CSV HEADER;

\copy pickup_points(id,address)
FROM 'C:/Docs/imports/pickup_points.csv'
CSV HEADER;

\copy products(
article,name,unit,price,category_id,manufacturer_id,
supplier_id,discount_percent,stock_quantity,description,photo_path)
FROM 'C:/Docs/imports/products.csv'
CSV HEADER;

\copy orders(
id,client_id,pickup_point_id,order_date,delivery_date,status,pickup_code)
FROM 'C:/Docs/imports/orders.csv'
CSV HEADER;

\copy order_items(order_id,product_article,quantity)
FROM 'C:/Docs/imports/order_items.csv'
CSV HEADER;