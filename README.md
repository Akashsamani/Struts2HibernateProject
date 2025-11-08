# Struts2 Hibernate JSP Project

A Java web application built with Struts2, Hibernate, and JSP that demonstrates user registration with dynamic country-province cascading dropdowns.

## Features

- **User Registration Form** with validation
- **Dynamic Country-Province Dropdowns** using AJAX
- **Form Validation** (client-side and server-side)
- **Database Integration** using Hibernate ORM
- **Modern UI** with responsive design
- **User Management** with listing functionality

## Technologies Used

- **Java 8**
- **Struts2 2.5.30** - MVC framework
- **Hibernate 5.6.15** - ORM framework
- **JSP** - View technology
- **MySQL 8.0** - Database
- **Maven** - Build tool
- **jQuery** - AJAX functionality
- **Bootstrap-inspired CSS** - Styling

## Project Structure

```
Struts2HibernateProject/
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/example/
│   │   │       ├── action/          # Struts2 Action classes
│   │   │       ├── dao/             # Data Access Objects
│   │   │       ├── model/           # Hibernate Entity classes
│   │   │       └── util/            # Utility classes
│   │   ├── resources/
│   │   │   ├── hibernate.cfg.xml    # Hibernate configuration
│   │   │   ├── struts.xml           # Struts2 configuration
│   │   │   └── log4j.properties     # Logging configuration
│   │   └── webapp/
│   │       ├── WEB-INF/
│   │       │   └── web.xml          # Web application configuration
│   │       ├── index.jsp            # Home page
│   │       ├── registration.jsp     # User registration form
│   │       ├── success.jsp          # Success page
│   │       ├── userList.jsp         # User listing page
│   │       └── error.jsp            # Error page
│   └── test/
├── database/
│   └── schema.sql                   # Database schema and sample data
└── pom.xml                          # Maven configuration
```

## Database Schema

The application uses three main tables:

1. **countries** - Stores country information
2. **provinces** - Stores province/state information linked to countries
3. **users** - Stores user registration data

## Setup Instructions

### Prerequisites

- Java 8 or higher
- Maven 3.6 or higher
- MySQL 8.0 or higher
- Tomcat 9.0 or higher

### Database Setup

1. Create a MySQL database:
```sql
CREATE DATABASE user_registration;
```

2. Run the schema script:
```bash
mysql -u root -p user_registration < database/schema.sql
```

3. Update database credentials in `src/main/resources/hibernate.cfg.xml`:
```xml
<property name="hibernate.connection.username">your_username</property>
<property name="hibernate.connection.password">your_password</property>
```

### Build and Deploy

1. Clone or download the project
2. Navigate to the project directory
3. Build the project:
```bash
mvn clean package
```

4. Deploy the generated WAR file to your Tomcat server:
```bash
cp target/struts2-hibernate-project.war $TOMCAT_HOME/webapps/
```

5. Start Tomcat server
6. Access the application at: `http://localhost:8080/struts2-hibernate-project/`

## Usage

1. **Home Page**: Navigate to the application URL to see the home page
2. **Register User**: Click "Register New User" to access the registration form
3. **Dynamic Dropdowns**: 
   - Select a country from the dropdown
   - Provinces will automatically load based on the selected country
4. **Form Validation**: The form includes both client-side and server-side validation
5. **View Users**: Click "View All Users" to see all registered users

## Key Features Explained

### Cascading Dropdowns

The country-province cascading functionality is implemented using:

1. **AJAX Request**: When a country is selected, a jQuery AJAX request is sent to the `getProvinces` action
2. **Struts2 JSON Plugin**: Returns province data as JSON
3. **Dynamic Population**: JavaScript populates the province dropdown with the received data

### Form Validation

- **Client-side**: Basic validation using HTML5 attributes and JavaScript
- **Server-side**: Comprehensive validation using Struts2 validation framework
- **Field Errors**: Displayed inline with form fields

### Database Integration

- **Hibernate ORM**: Maps Java objects to database tables
- **Entity Relationships**: Proper mapping between User, Country, and Province entities
- **Transaction Management**: Automatic transaction handling

## Configuration Files

- **hibernate.cfg.xml**: Database connection and Hibernate settings
- **struts.xml**: Action mappings and result configurations
- **web.xml**: Web application configuration and filter mappings
- **pom.xml**: Maven dependencies and build configuration

## Troubleshooting

1. **Database Connection Issues**: Verify MySQL is running and credentials are correct
2. **ClassNotFoundException**: Ensure all dependencies are properly downloaded with `mvn clean install`
3. **AJAX Not Working**: Check browser console for JavaScript errors
4. **Validation Errors**: Ensure form data is properly bound to action properties

## Sample Data

The application comes with sample data for:
- **Countries**: Pakistan, India, United States, United Kingdom, Canada
- **Provinces**: Multiple provinces for each country (e.g., Sindh, KPK for Pakistan)

## License

This project is for educational purposes. Feel free to use and modify as needed.
