<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.mits.model.Emp" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Employee Management System - Profile</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }

        .welcome-bar {
            background-color: #333;
            color: white;
            text-align: center;
            padding: 20px;
        }

        nav {
            background-color: #444;
            text-align: center;
            padding: 10px;
        }

        nav a {
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            font-size: 16px;
        }

        nav a:hover {
            background-color: #555;
            color: #fff;
        }

        .container,
        .section-content,
        .home-content {
            max-width: 800px;
            margin: 30px auto;
            background-color: #ffffff;
            padding: 30px;
            border: 1px solid #ccc;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background-color: white;
        }

        th, td {
            border: 1px solid #ccc;
            padding: 10px;
            text-align: left;
        }

        th {
            background-color: #f2f2f2;
        }
    </style>
</head>

<body>
    <div class="welcome-bar">
        <h2>WELCOME TO EMPLOYEE MANAGEMENT SYSTEM</h2>
    </div>

    <nav>
        <a href="employee">Home</a>
        <a href="findByEmail">View Profile</a>
        <a href="emplogout">Logout</a>
    </nav>

    <div id="home" class="container">
        <h2>Welcome to <%= session.getAttribute("email") %></h2>
        
        <table>
            <thead>
                <tr>
                    <th>Email</th>
                    <th>Name</th>
                    <th>Age</th>
                    <th>Gender</th>
                    <th>Mobile</th>
                    <th>Department</th>
                    <th>Address</th>
                </tr>
            </thead>
            <tbody>
                <% 
                    Emp emp = (Emp) request.getAttribute("employee");
                    if (emp != null) {
                %>
                <tr>
                    <td><%= emp.getEmail() %></td>
                    <td><%= emp.getName() %></td>
                    <td><%= emp.getAge() %></td>
                    <td><%= emp.getGender() %></td>
                    <td><%= emp.getMobile() %></td>
                    <td><%= emp.getDepartment() %></td>
                    <td><%= emp.getAddress() %></td>
                </tr>
                <% } else { %>
                <tr>
                    <td>${employee.email}</td>
                    <td>${employee.name}</td>
                    <td>${employee.age}</td>
                    <td>${employee.gender}</td>
                    <td>${employee.mobile}</td>
                    <td>${employee.department}</td>
                    <td>${employee.address}</td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>

    <div id="registration" class="container"></div>
    <div id="login" class="container"></div>
    <div id="admin" class="section-content"></div>
    <div id="about" class="section-content"></div>
    <div id="contact" class="section-content"></div>

    <script>
        document.addEventListener("DOMContentLoaded", function() {
            document.querySelectorAll('.container, .section-content').forEach(div => {
                if (div.innerHTML.trim() === '') {
                    div.style.display = 'none';
                }
            });
        });
    </script>
</body>

</html>