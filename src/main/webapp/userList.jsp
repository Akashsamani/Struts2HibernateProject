<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User List</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            margin: 0;
            padding: 20px;
            min-height: 100vh;
        }
        .container {
            max-width: 1000px;
            margin: 0 auto;
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
        }
        h1 {
            color: #333;
            text-align: center;
            margin-bottom: 30px;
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
        .back-link {
            text-align: center;
            margin-bottom: 30px;
        }
        .back-link a {
            color: #667eea;
            text-decoration: none;
        }
        .back-link a:hover {
            text-decoration: underline;
        }
        .user-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        .user-table th,
        .user-table td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        .user-table th {
            background-color: #f8f9fa;
            font-weight: bold;
            color: #333;
        }
        .user-table tr:hover {
            background-color: #f5f5f5;
        }
        .no-users {
            text-align: center;
            color: #666;
            font-style: italic;
            margin: 40px 0;
        }
        .error-message {
            background-color: #f8d7da;
            color: #721c24;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            border: 1px solid #f5c6cb;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Registered Users</h1>
        
        <div class="back-link">
            <a href="<s:url action='index'/>">← Back to Home</a>
            <a href="<s:url action='showRegistrationForm'/>" class="btn">Register New User</a>
        </div>
        
        <s:if test="errorMessage != null">
            <div class="error-message">
                <s:property value="errorMessage" />
            </div>
        </s:if>
        
        <s:if test="users != null && users.size() > 0">
            <table class="user-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Gender</th>
                        <th>Country</th>
                        <th>Province</th>
                        <th>Registration Date</th>
                    </tr>
                </thead>
                <tbody>
                    <s:iterator value="users" var="user">
                        <tr>
                            <td><s:property value="#user.userId" /></td>
                            <td><s:property value="#user.name" /></td>
                            <td><s:property value="#user.email" /></td>
                            <td><s:property value="#user.gender" /></td>
                            <td><s:property value="#user.country.name" /></td>
                            <td><s:property value="#user.province.name" /></td>
                            <td><s:date name="#user.createdDate" format="yyyy-MM-dd HH:mm" /></td>
                        </tr>
                    </s:iterator>
                </tbody>
            </table>
        </s:if>
        <s:else>
            <div class="no-users">
                No users registered yet. <a href="<s:url action='showRegistrationForm'/>">Register the first user</a>
            </div>
        </s:else>
    </div>
</body>
</html>
