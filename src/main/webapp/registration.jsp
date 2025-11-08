<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Registration</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            margin: 0;
            padding: 20px;
            min-height: 100vh;
        }
        .container {
            max-width: 600px;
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
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #555;
        }
        input[type="text"], input[type="email"], input[type="password"], select {
            width: 100%;
            padding: 12px;
            border: 2px solid #ddd;
            border-radius: 5px;
            font-size: 16px;
            transition: border-color 0.3s ease;
            box-sizing: border-box;
        }
        input[type="text"]:focus, input[type="email"]:focus, input[type="password"]:focus, select:focus {
            outline: none;
            border-color: #667eea;
        }
        .error {
            color: #e74c3c;
            font-size: 14px;
            margin-top: 5px;
        }
        .btn {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 25px;
            cursor: pointer;
            font-size: 16px;
            transition: transform 0.3s ease;
            width: 100%;
        }
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }
        .back-link {
            text-align: center;
            margin-top: 20px;
        }
        .back-link a {
            color: #667eea;
            text-decoration: none;
        }
        .back-link a:hover {
            text-decoration: underline;
        }
        .loading {
            display: none;
            color: #667eea;
            font-style: italic;
        }
    </style>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
</head>
<body>
    <div class="container">
        <h1>User Registration</h1>
        
        <s:form action="register" method="post" theme="simple">
            <div class="form-group">
                <label for="user.name">Name *</label>
                <s:textfield name="user.name" id="user.name" placeholder="Enter your full name" />
                <s:fielderror fieldName="user.name" cssClass="error" />
            </div>
            
            <div class="form-group">
                <label for="user.email">Email *</label>
                <s:textfield name="user.email" id="user.email" placeholder="Enter your email address" />
                <s:fielderror fieldName="user.email" cssClass="error" />
            </div>
            
            <div class="form-group">
                <label for="user.password">Password *</label>
                <s:password name="user.password" id="user.password" placeholder="Enter your password" />
                <s:fielderror fieldName="user.password" cssClass="error" />
            </div>
            
            <div class="form-group">
                <label for="user.gender">Gender</label>
                <s:select name="user.gender" id="user.gender" 
                    list="#{'MALE':'Male', 'FEMALE':'Female', 'OTHER':'Other'}" 
                    headerKey="" headerValue="Select Gender" />
            </div>
            
            <div class="form-group">
                <label for="countrySelect">Country *</label>
                <select name="user.country.countryId" id="countrySelect" onchange="loadProvinces()">
                    <option value="">Select Country</option>
                    <s:iterator value="countries">
                        <option value="<s:property value='countryId'/>"><s:property value="name"/></option>
                    </s:iterator>
                </select>
                <s:fielderror fieldName="user.country" cssClass="error" />
            </div>
            
            <div class="form-group">
                <label for="provinceSelect">Province *</label>
                <select name="user.province.provinceId" id="provinceSelect">
                    <option value="">Select Province</option>
                </select>
                <div id="loading" class="loading">Loading provinces...</div>
                <s:fielderror fieldName="user.province" cssClass="error" />
            </div>
            
            <s:submit value="Register" cssClass="btn" />
        </s:form>
        
        <div class="back-link">
            <a href="<s:url action='index'/>">← Back to Home</a>
        </div>
    </div>

    <script>
        function loadProvinces() {
            var countryId = document.getElementById('countrySelect').value;
            var provinceSelect = document.getElementById('provinceSelect');
            var loading = document.getElementById('loading');
            
            // Clear existing options
            provinceSelect.innerHTML = '<option value="">Select Province</option>';
            
            if (countryId === '') {
                return;
            }
            
            // Show loading
            loading.style.display = 'block';
            
            // Make AJAX request
            $.ajax({
                url: 'getProvinces',
                type: 'POST',
                data: { countryId: countryId },
                dataType: 'json',
                success: function(response) {
                    loading.style.display = 'none';
                    
                    if (response.provinces) {
                        $.each(response.provinces, function(index, province) {
                            var option = $('<option></option>')
                                .attr('value', province.provinceId)
                                .text(province.name);
                            provinceSelect.append(option);
                        });
                    } else if (response.errorMessage) {
                        alert('Error: ' + response.errorMessage);
                    }
                },
                error: function(xhr, status, error) {
                    loading.style.display = 'none';
                    alert('Error loading provinces: ' + error);
                }
            });
        }
        
        // Set selected values if form has validation errors
        $(document).ready(function() {
            <s:if test="user.country != null && user.country.countryId != null">
                $('#countrySelect').val('<s:property value="user.country.countryId"/>');
                loadProvinces();
            </s:if>
        });
    </script>
</body>
</html>
