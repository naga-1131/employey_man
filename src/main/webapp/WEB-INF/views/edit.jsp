<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Employee Management System - Edit Profile</title>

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

        .container, .section-content {
            max-width: 800px;
            margin: 30px auto;
            background-color: #ffffff;
            padding: 30px;
            border: 1px solid #ccc;
            display: none;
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

        .gender {
            display: flex;
            justify-content: space-around;
            margin-top: 5px;
        }

        .gender label {
            font-weight: normal;
            margin-top: 0;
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
        <h2>Welcome <%= session.getAttribute("email") %></h2>

        <h1 style="text-align: center; margin-top: 10px;">Edit Employee</h1>

        <% if(request.getAttribute("status") != null){ %>
            <h3 style="color:red; text-align:center;"><%= request.getAttribute("status") %></h3>
        <% } %>

        <form action="edituser" method="get">

            <label>Id</label>
            <input type="number" name="id" value='<%= request.getParameter("id") %>' readonly />

            <label>Name</label>
            <input type="text" name="name" value='<%= request.getParameter("name") %>' required/>

            <label>Email</label>
            <input type="text" name="email" value='<%= request.getParameter("email") %>' required/>

            <label>Password</label>
            <input type="text" name="password" value='<%= request.getParameter("password") %>' readonly/>

            <label>Age</label>
            <input type="text" name="age" value='<%= request.getParameter("age") %>' required/>

            <label>Gender</label>
            <div class="gender">
                <% String currentGender = request.getParameter("gender"); %>
                <label>
                    <input type="radio" name="gender" value="male" required 
                    <%= "male".equalsIgnoreCase(currentGender) ? "checked" : "" %>> Male
                </label>
                <label>
                    <input type="radio" name="gender" value="female" required 
                    <%= "female".equalsIgnoreCase(currentGender) ? "checked" : "" %>> Female
                </label>
                <label>
                    <input type="radio" name="gender" value="others" required 
                    <%= "others".equalsIgnoreCase(currentGender) ? "checked" : "" %>> Others
                </label>
            </div>

            <label>Mobile</label>
            <input type="text" name="mobile" value='<%= request.getParameter("mobile") %>' required/>

            <label>Department</label>
            <input type="text" name="department" value='<%= request.getParameter("department") %>' required/>

            <label>Address</label>
            <textarea name="address" rows="3" required><%= request.getParameter("address") %></textarea>

            <button type="submit">Update Employee</button>
        </form>
    </div>

    <div id="registration" class="container"></div>
    <div id="login" class="container"></div>
    <div id="admin" class="section-content"></div>
    <div id="about" class="section-content"></div>
    <div id="contact" class="section-content"></div>

    <script>
        function showSection(sectionId) {
            const sections = ["home", "registration", "login", "admin", "about", "contact"];

            sections.forEach(id => {
                const element = document.getElementById(id);
                if(element) {
                    element.style.display = (id === sectionId) ? "block" : "none";
                }
            });
        }

        showSection('home');
    </script>

</body>
</html>