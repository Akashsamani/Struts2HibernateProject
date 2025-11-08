<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Registration System</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            margin: 0;
            padding: 0;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .container {
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            text-align: center;
            max-width: 500px;
            width: 100%;
        }
        h1 {
            color: #333;
            margin-bottom: 30px;
            font-size: 2.5em;
        }
        .btn {
            display: inline-block;
            padding: 12px 30px;
            margin: 10px;
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            text-decoration: none;
            border-radius: 25px;
            transition: transform 0.3s ease;
            font-size: 16px;
            border: none;
            cursor: pointer;
        }
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }
        .features {
            margin-top: 30px;
            text-align: left;
        }
        .feature {
            margin: 15px 0;
            padding: 10px;
            background: #f8f9fa;
            border-radius: 5px;
            border-left: 4px solid #667eea;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>User Registration System</h1>
        <p>Welcome to the User Registration System built with Struts2, Hibernate, and JSP.</p>
        
        <a href="<s:url action='showRegistrationForm'/>" class="btn">Register New User</a>
        <a href="<s:url action='listUsers'/>" class="btn">View All Users</a>
        
        <div class="features">
            <h3>Features:</h3>
            <div class="feature">
                <strong>Dynamic Country-Province Dropdowns:</strong> Select a country to automatically load its provinces
            </div>
            <div class="feature">
                <strong>Form Validation:</strong> Client-side and server-side validation
            </div>
            <div class="feature">
                <strong>AJAX Integration:</strong> Smooth user experience with dynamic content loading
            </div>
            <div class="feature">
                <strong>Database Integration:</strong> Persistent storage using Hibernate ORM
            </div>
        </div>
    </div>
</body>
</html>
