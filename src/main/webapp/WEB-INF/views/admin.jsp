<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Admin Dashboard - Employee Management System</title>
    <style>
        :root {
            --primary-color: #2563eb;
            --primary-hover: #1d4ed8;
            --bg-color: #f8fafc;
            --card-bg: #ffffff;
            --text-main: #1e293b;
            --text-muted: #64748b;
            --border-color: #e2e8f0;
            --danger-color: #ef4444;
            --danger-hover: #dc2626;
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
            border-bottom: 1px solid var(--border-color);
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .nav-container {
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

        /* Active link state for the current dashboard page */
        nav a.nav-home {
            color: var(--primary-color);
            border-bottom-color: var(--primary-color);
            font-weight: 600;
        }

        /* Distinct look for logout action */
        nav a[href="emplogout"]:hover {
            color: var(--danger-color);
        }

        .container,
        .section-content,
        .home-content {
            max-width: 740px;
            margin: 40px auto;
            background-color: var(--card-bg);
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.05), 0 4px 6px -4px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-color);
            box-sizing: border-box;
        }

        /* Profile Welcome Card Styling */
        .admin-profile-card {
            text-align: center;
        }

        .admin-profile-card h2 {
            color: var(--text-main);
            font-size: 1.75rem;
            margin-top: 0;
            font-weight: 700;
        }

        .admin-email-badge {
            display: inline-block;
            margin-top: 12px;
            padding: 6px 16px;
            background-color: #eff6ff;
            color: var(--primary-color);
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.95rem;
            border: 1px solid #bfdbfe;
        }

        /* Universal Dynamic Form Styling */
        form {
            display: flex;
            flex-direction: column;
        }

        label {
            margin-top: 16px;
            font-weight: 600;
            font-size: 14px;
            color: var(--text-main);
        }

        input, select, textarea {
            padding: 12px;
            margin-top: 6px;
            border: 1px solid var(--border-color);
            border-radius: 6px;
            font-size: 15px;
            background-color: #f8fafc;
            color: var(--text-main);
            transition: all 0.2s ease;
        }

        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: var(--primary-color);
            background-color: #fff;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.15);
        }

        button {
            margin-top: 24px;
            padding: 14px;
            background-color: var(--primary-color);
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.2s ease;
        }

        button:hover {
            background-color: var(--primary-hover);
        }
    </style>
</head>

<body>
    <div class="welcome-bar">
        <h2>Employee Management System</h2>
    </div>

    <nav>
        <div class="nav-container">
            <a href="admin" class="nav-home">Home</a>
            <a href="findAll">View Employees</a>
            <a href="search">Search Employee</a>
            <a href="emplogout">Logout</a>
        </div>
    </nav>

    <div id="home" class="container admin-profile-card">
        <h2>Welcome to Admin Portal</h2>
        <span class="admin-email-badge"><%= session.getAttribute("email") %></span>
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