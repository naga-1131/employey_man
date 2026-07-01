<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>About Us - Employee Management System</title>

    <style>
        :root {
            --primary-color: #2563eb;
            --primary-hover: #1d4ed8;
            --bg-color: #f8fafc;
            --card-bg: #ffffff;
            --text-main: #1e293b;
            --text-muted: #64748b;
            --border-color: #e2e8f0;
        }

        body {
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
            background-color: var(--bg-color);
            color: var(--text-main);
            margin: 0;
            padding: 0;
            line-height: 1.6;
        }

        .welcome-bar {
            background: linear-gradient(135deg, #1e3a8a 0%, #2563eb 100%);
            color: white;
            text-align: center;
            padding: 40px 20px;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
        }

        .welcome-bar h2 {
            margin: 0;
            font-size: 2rem;
            font-weight: 700;
            letter-spacing: 0.5px;
        }

        nav {
            background-color: var(--card-bg);
            text-align: center;
            padding: 0;
            border-bottom: 1px solid var(--border-color);
            position: sticky;
            top: 0;
            z-index: 100;
        }

        nav .nav-container {
            max-width: 800px;
            margin: 0 auto;
            display: flex;
            justify-content: center;
            gap: 10px;
        }

        nav a {
            color: var(--text-muted);
            text-decoration: none;
            padding: 16px 20px;
            font-size: 15px;
            font-weight: 500;
            transition: all 0.3s ease;
            border-bottom: 3px solid transparent;
        }

        nav a:hover {
            color: var(--primary-color);
        }

        nav a.active {
            color: var(--primary-color);
            border-bottom-color: var(--primary-color);
            font-weight: 600;
        }

        .container {
            max-width: 740px;
            margin: 40px auto;
            background-color: var(--card-bg);
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.05), 0 4px 6px -4px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-color);
        }

        .container h2 {
            color: var(--text-main);
            font-size: 1.75rem;
            margin-top: 0;
            margin-bottom: 24px;
            position: relative;
            padding-bottom: 12px;
        }

        /* Subtle modern underline effect */
        .container h2::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 60px;
            height: 4px;
            background-color: var(--primary-color);
            border-radius: 2px;
        }

        .container p {
            font-size: 16px;
            color: var(--text-muted);
            margin-bottom: 20px;
        }

        .container strong {
            color: var(--text-main);
            font-weight: 600;
        }
    </style>
</head>

<body>

    <div class="welcome-bar">
        <h2>Employee Management System</h2>
    </div>

    <nav>
        <div class="nav-container">
            <a href="index">Home</a>
            <a href="register">Registration</a>
            <a href="login">Login</a>
            <a href="aboutus" class="active">About Us</a>
            <a href="contactus">Contact Us</a>
        </div>
    </nav>

    <div class="container">
        <h2>About Our System</h2>
        <p>
            Welcome to the <strong>Employee Management System</strong>. Our platform is engineered to streamline workspace workforce organization, seamlessly connecting enterprise administrative layers with team operations.
        </p>
        <p>
            Built using modern enterprise architectural practices with Spring Boot, Hibernate ORM, and secure relational database configurations, this application provides administrative control over profile creations, directory access security, and systematic records management.
        </p>
    </div>

</body>
</html>