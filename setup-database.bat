@echo off
echo ========================================
echo LogMaster - Database Setup
echo ========================================
echo.
echo Ce script va creer la base de donnees logmaster_db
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
echo Execution du script SQL...
echo.

"%MYSQL_PATH%" -u root -e "source schema.sql"

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo Base de donnees creee avec succes!
    echo ========================================
    echo.
    echo Vous pouvez maintenant:
    echo 1. Compiler le projet: mvn clean package
    echo 2. Deployer sur Tomcat
    echo 3. Acceder a http://localhost:8081/logmaster_jee_war_exploded/
    echo.
) else (
    echo.
    echo ========================================
    echo ERREUR lors de la creation de la BDD
    echo ========================================
    echo.
    echo Verifiez que:
    echo - XAMPP MySQL est demarre
    echo - Le fichier schema.sql existe
    echo.
)

pause

