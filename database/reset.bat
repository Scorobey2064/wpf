@echo off
chcp 65001 >nul

set PSQL="C:\Program Files\PostgreSQL\18\bin\psql.exe"
set DB_NAME=korobeinikov



%PSQL% -U postgres -c "SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = '%DB_NAME%';"

echo -------------------------
echo drop database
echo -------------------------

%PSQL% -U postgres -c "DROP DATABASE IF EXISTS %DB_NAME%;"

echo -------------------------
echo drop user app
echo -------------------------

%PSQL% -U postgres -c "DROP OWNED BY app;"
%PSQL% -U postgres -c "DROP ROLE IF EXISTS app;"

echo -----------------------
echo ready
echo ----------
pause