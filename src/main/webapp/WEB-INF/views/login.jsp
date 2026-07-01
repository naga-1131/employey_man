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

        input,
        select,
        textarea {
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

        .home-content {
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            color: #333;
        }
    </style>
</head>

<body>
    <div class="welcome-bar">
        <h2>WELCOME TO EMPLOYEE MANAGEMENT SYSTEM</h2>
    </div>

    <nav>
        <a href="index">Home</a>
        <a href="register">Registration</a>
        <a href="login">Login</a>
        <a href="aboutus">About Us</a>
        <a href="contactus">Contact Us</a>
    </nav>

    <div id="home" class="container">
        <form action="emplogin" method="get">
            <h1 style="text-align: center;">Login Page</h1>
            
            <% if(request.getAttribute("status") != null){ %>
                <h3 style="text-align: center; color: red;"><%=request.getAttribute("status")%></h3>
            <%} %>
            
            <% if(request.getAttribute("msg") != null){ %>
                <h3 style="text-align: center; color: green;"><%=request.getAttribute("msg")%></h3>
            <%} %>
            
            <label for="loginEmail">Email</label>
            <input type="text" name="email" id="loginEmail" required />

            <label for="loginPassword">Password</label>
            <input type="password" name="pass" id="loginPassword" required />

            <button type="submit">Login</button>
        </form>
    </div>
    
    <div id="registration" class="container"></div>
    <div id="login" class="container"></div>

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