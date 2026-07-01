<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Employee Management System</title>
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

        form {
            display: flex;
            flex-direction: column;
        }

        label {
            margin-top: 12px;
            font-weight: bold;
        }

        input, select, textarea {
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #aaa;
        }

        button {
            margin-top: 20px;
            padding: 12px;
            background-color: #333;
            color: white;
            border: none;
            font-size: 16px;
            cursor: pointer;
        }

        button:hover {
            background-color: #555;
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
        <a href="admin">Home</a>
        <a href="findAll">View Employees</a>
        <a href="search">Search Employee</a>
        <a href="emplogout">Logout</a>
    </nav>

    <div id="home" class="container">
        <h2>Welcome to <%=session.getAttribute("email")%></h2>
        <form action='search' method="get">
            <h1 style="text-align: center;">Search Employee Here</h1>
            <% if(request.getAttribute("status") != null){ %>
            		<h4 style="text-align: center; color: red; margin-top: 10px;"><%=request.getAttribute("status")%> </h4>
            <%} %>
            <label for="loginEmail">Email</label>
            <input type="text" name="email" id="loginEmail" required />
            <button type="submit">Search</button>
        </form>

        <% if(request.getAttribute("employee") != null) { %>
            <div style="margin-top: 25px;">
                <h3 style="text-align: center; margin-bottom: 10px;">Employee Found:</h3>
                <table>
                    <thead>
                        <tr>
                            <th>Id</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Department</th>
                            <th>Mobile</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>${employee.id}</td>
                            <td>${employee.name}</td>
                            <td>${employee.email}</td>
                            <td>${employee.department}</td>
                            <td>${employee.mobile}</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        <% } %>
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