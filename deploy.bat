@echo off
echo Building Struts2 Hibernate Project...
call mvn clean package

if %ERRORLEVEL% EQU 0 (
    echo Build successful!
    echo.
    echo To deploy:
    echo 1. Copy target\struts2-hibernate-project.war to your Tomcat webapps directory
    echo 2. Start Tomcat server
    echo 3. Access: http://localhost:8080/struts2-hibernate-project/
    echo.
    echo Make sure MySQL is running and database is set up using database/schema.sql
) else (
    echo Build failed! Please check the error messages above.
)

pause
