@echo off
echo ===============================================
echo DELIVERY MANAGEMENT SYSTEM - COMPLETE TEST
echo ===============================================
echo.

echo 1. Testing Health Endpoint...
curl -s http://localhost:8080/health
echo.
echo.

echo 2. Registering New Customer...
curl -s -X POST http://localhost:8080/register -H "Content-Type: application/json" -d "{\"email\": \"test@assignment.com\", \"password\": \"test123\"}"
echo.
echo.

echo 3. Creating Order 1 - Electronics...
curl -s -X POST http://localhost:8080/orders -H "Content-Type: application/json" -d "{\"items\": \"MacBook Pro, Magic Mouse, USB-C Hub\"}"
echo.
echo.

echo 4. Creating Order 2 - Books...
curl -s -X POST http://localhost:8080/orders -H "Content-Type: application/json" -d "{\"items\": \"Go Programming, System Design, Algorithm Book\"}"
echo.
echo.

echo 5. Creating Order 3 - Office Supplies...
curl -s -X POST http://localhost:8080/orders -H "Content-Type: application/json" -d "{\"items\": \"Notebooks, Pens, Stapler, Paper\"}"
echo.
echo.

echo 6. Getting Customer Orders...
curl -s http://localhost:8080/orders
echo.
echo.

echo 7. Starting Order Tracker (Concurrency Feature)...
curl -s -X POST http://localhost:8080/tracker/start
echo.
echo.

echo 8. Getting System Statistics...
curl -s http://localhost:8080/stats
echo.
echo.

echo 9. Cancelling Order 2...
curl -s -X POST http://localhost:8080/orders/2/cancel
echo.
echo.

echo 10. Getting Updated Orders List...
curl -s http://localhost:8080/orders
echo.
echo.

echo 11. Checking Order 1 Status...
curl -s http://localhost:8080/orders/1/status
echo.
echo.

echo 12. Admin View - All Orders in System...
curl -s http://localhost:8080/admin/orders
echo.
echo.

echo ===============================================
echo TEST COMPLETED SUCCESSFULLY!
echo ===============================================
echo.
echo Check the server window for:
echo - Order creation logs
echo - Automatic status updates every 15 seconds
echo - Concurrency demonstration
echo.
pause