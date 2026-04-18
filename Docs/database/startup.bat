@echo off
chcp 65001 >nul

echo Проверка psql
where psql >nul 2>nul
if %errorlevel% neq 0 (
    echo psql не найден в PATH
    pause
    exit /b
)

echo psql найден
echo.

echo Версия Postgre

psql --version

echo.

set /p BASE_PATH=Введите путь к папке с sql скриптами (C:\exam_20260411-main\database): 
set /p CSV_PATH=Введите путь к CSV папке (C:\exam_20260411-main\database\imports): 
set /p DB_PASS=Введите пароль postgres

set PSQL=psql
set DB_NAME=korobeinikov  

set PGPASSWORD=%DB_PASS%

echo ----------------------------------------------
echo create role and database
echo ----------------------------------------------

%PSQL% -U postgres -c "CREATE ROLE app WITH LOGIN PASSWORD '123456789' CREATEDB;"
%PSQL% -U postgres -c "DROP DATABASE IF EXISTS %DB_NAME%;"
%PSQL% -U postgres -c "CREATE DATABASE %DB_NAME% OWNER app;"
%PSQL% -U postgres -c "GRANT ALL PRIVILEGES ON DATABASE %DB_NAME% TO app;"
%PSQL% -U postgres -d %DB_NAME% -c "GRANT USAGE ON SCHEMA public TO app;"
%PSQL% -U postgres -d %DB_NAME% -c "GRANT CREATE ON SCHEMA public TO app;"
%PSQL% -U postgres -d %DB_NAME% -c "GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app;"
%PSQL% -U postgres -d %DB_NAME% -c "GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app;"
echo ----------------------------------------------
echo run sql tables
echo ----------------------------------------------
set PGPASSWORD=123456789
%PSQL% -U app -d %DB_NAME% -f "%BASE_PATH%\tables.sql"

echo ----------------------------------------------
echo import csv
echo ----------------------------------------------

%PSQL% -U app -d %DB_NAME% -c "\copy roles(id,name) FROM '%CSV_PATH%\roles.csv' CSV HEADER ENCODING 'UTF8';"
%PSQL% -U app -d %DB_NAME% -c "\copy users(id,login,password_hash,full_name,role_id) FROM '%CSV_PATH%\users.csv' CSV HEADER ENCODING 'UTF8';"
%PSQL% -U app -d %DB_NAME% -c "\copy categories(id,name) FROM '%CSV_PATH%\categories.csv' CSV HEADER ENCODING 'UTF8';"
%PSQL% -U app -d %DB_NAME% -c "\copy manufacturers(id,name) FROM '%CSV_PATH%\manufacturers.csv' CSV HEADER ENCODING 'UTF8';"
%PSQL% -U app -d %DB_NAME% -c "\copy suppliers(id,name) FROM '%CSV_PATH%\suppliers.csv' CSV HEADER ENCODING 'UTF8';"
%PSQL% -U app -d %DB_NAME% -c "\copy pickup_points(id,address) FROM '%CSV_PATH%\pickup_points.csv' CSV HEADER ENCODING 'UTF8';"
%PSQL% -U app -d %DB_NAME% -c "\copy products(article,name,unit,price,category_id,manufacturer_id,supplier_id,discount_percent,stock_quantity,description,photo_path) FROM '%CSV_PATH%\products.csv' CSV HEADER ENCODING 'UTF8';"
%PSQL% -U app -d %DB_NAME% -c "\copy orders(id,client_id,pickup_point_id,order_date,delivery_date,status,pickup_code) FROM '%CSV_PATH%\orders.csv' CSV HEADER ENCODING 'UTF8';"
%PSQL% -U app -d %DB_NAME% -c "\copy order_items(order_id,product_article,quantity) FROM '%CSV_PATH%\order_items.csv' CSV HEADER ENCODING 'UTF8';"

echo.
echo ----------------------------------------------
echo ready
echo ----------------------------------------------

pause