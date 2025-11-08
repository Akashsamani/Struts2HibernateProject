#!/bin/bash

echo "Building Struts2 Hibernate Project..."
mvn clean package

if [ $? -eq 0 ]; then
    echo "Build successful!"
    echo ""
    echo "To deploy:"
    echo "1. Copy target/struts2-hibernate-project.war to your Tomcat webapps directory"
    echo "2. Start Tomcat server"
    echo "3. Access: http://localhost:8080/struts2-hibernate-project/"
    echo ""
    echo "Make sure MySQL is running and database is set up using database/schema.sql"
else
    echo "Build failed! Please check the error messages above."
    exit 1
fi
