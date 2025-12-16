@echo off
echo ========================================
echo LogMaster - Fix Database
echo ========================================
echo.
echo Ce script va corriger l'erreur "Unknown column 'ts'"
echo en recreant la table application_logs
echo.
echo IMPORTANT: Assurez-vous que XAMPP MySQL est demarre!
echo.
pause

SET MYSQL_PATH=C:\xampp\mysql\bin\mysql.exe

if not exist "%MYSQL_PATH%" (
    echo ERREUR: MySQL non trouve a %MYSQL_PATH%
    echo Veuillez verifier que XAMPP est installe
    pause
    exit /b 1
)

echo.
echo Application du correctif...
echo.

"%MYSQL_PATH%" -u root < fix-application-logs.sql

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo Correctif applique avec succes!
    echo ========================================
    echo.
    echo La table application_logs a ete recree avec le bon schema.
    echo Vous pouvez maintenant redemarrer votre application.
    echo.
) else (
    echo.
    echo ========================================
    echo ERREUR lors de l'application du correctif
    echo ========================================
    echo.
    echo Verifiez que:
    echo - XAMPP MySQL est demarre
    echo - Le fichier fix-application-logs.sql existe
    echo.
)

pause

