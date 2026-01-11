@echo off
echo ========================================
echo   Cofre Network Fix - Firewall Rules
echo ========================================
echo.
echo Adding firewall rules for Laravel backend...
echo.

REM Add inbound rule for port 8000
netsh advfirewall firewall add rule name="Cofre Backend Port 8000" dir=in action=allow protocol=TCP localport=8000

REM Add inbound rule for PHP
netsh advfirewall firewall add rule name="Cofre PHP Development" dir=in action=allow program="C:\php\php.exe" enable=yes

echo.
echo ========================================
echo   Firewall rules added successfully!
echo ========================================
echo.
echo Backend should now be accessible from mobile device.
echo Server URL: http://192.168.1.7:8000/api
echo.
pause
