<%@page import="com.achyuta.bean.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Profile - Gramin Bank</title>

    <style>
        /* ======= GLOBAL RESET & BASE STYLES ======= */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', 'Roboto', Arial, sans-serif;
        }

        :root {
            --primary-color: #2d6cdf;
            --primary-dark: #1b4bb8;
            --secondary-color: #4CAF50;
            --text-dark: #222;
            --text-medium: #444;
            --text-light: #666;
            --border-color: #e0e0e0;
            --background-light: #f8fafc;
            --background-white: #ffffff;
            --shadow-light: rgba(0, 0, 0, 0.08);
            --shadow-medium: rgba(0, 0, 0, 0.12);
        }

        body {
            background: linear-gradient(135deg, #f2f6f9 0%, #e9eff5 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            color: var(--text-dark);
        }

        /* ======= PROFILE CONTAINER ======= */
        .profile-container {
            width: 100%;
            max-width: 800px;
            margin: 0 auto;
        }

        /* ======= PROFILE CARD ======= */
        .profile-card {
            background: var(--background-white);
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 10px 40px var(--shadow-medium);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .profile-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 50px var(--shadow-medium);
        }

        /* ======= CARD HEADER ======= */
        .card-header {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--primary-dark) 100%);
            padding: 40px 30px;
            color: white;
            text-align: center;
            position: relative;
        }

        .header-content {
            max-width: 600px;
            margin: 0 auto;
        }

        .user-avatar {
            width: 100px;
            height: 100px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            border: 4px solid rgba(255, 255, 255, 0.3);
        }

        .user-avatar i {
            font-size: 40px;
            color: white;
        }

        .card-header h1 {
            font-size: 2.2rem;
            margin-bottom: 10px;
            font-weight: 700;
        }

        .card-header p {
            font-size: 1.1rem;
            opacity: 0.9;
            margin-bottom: 5px;
        }

        .account-type {
            display: inline-block;
            background: rgba(255, 255, 255, 0.2);
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 0.9rem;
            margin-top: 10px;
        }

        /* ======= CARD BODY ======= */
        .card-body {
            padding: 40px 30px;
        }

        /* ======= PROFILE GRID ======= */
        .profile-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
        }

        /* ======= PROFILE FIELD ======= */
        .profile-field {
            background: var(--background-light);
            padding: 25px;
            border-radius: 12px;
            border-left: 4px solid var(--primary-color);
            transition: all 0.3s ease;
        }

        .profile-field:hover {
            background: #f0f7ff;
            transform: translateX(5px);
        }

        .field-label {
            font-size: 0.9rem;
            color: var(--text-light);
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 8px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .field-label i {
            font-size: 1rem;
        }

        .field-value {
            font-size: 1.4rem;
            font-weight: 600;
            color: var(--text-dark);
            word-break: break-word;
        }

        .field-value.balance {
            color: var(--secondary-color);
            font-size: 1.6rem;
        }

        /* ======= BUTTONS SECTION ======= */
        .actions-section {
            margin-top: 50px;
            padding-top: 30px;
            border-top: 1px solid var(--border-color);
            text-align: center;
        }

        .btn-group {
            display: flex;
            gap: 15px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 16px 32px;
            font-size: 1rem;
            font-weight: 600;
            text-decoration: none;
            border-radius: 12px;
            border: none;
            cursor: pointer;
            transition: all 0.3s ease;
            min-width: 180px;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--primary-dark) 100%);
            color: white;
        }

        .btn-primary:hover {
            background: linear-gradient(135deg, var(--primary-dark) 0%, #0d3a8c 100%);
            transform: translateY(-3px);
            box-shadow: 0 7px 20px rgba(45, 108, 223, 0.3);
        }

        .btn-secondary {
            background: var(--background-light);
            color: var(--text-dark);
            border: 2px solid var(--border-color);
        }

        .btn-secondary:hover {
            background: white;
            border-color: var(--primary-color);
            color: var(--primary-color);
            transform: translateY(-3px);
        }

        /* ======= ERROR/LOGIN MESSAGE ======= */
        .message-container {
            background: white;
            border-radius: 20px;
            padding: 60px 40px;
            text-align: center;
            box-shadow: 0 10px 40px var(--shadow-medium);
            max-width: 500px;
            margin: 0 auto;
        }

        .error-message {
            color: #dc3545;
            font-size: 1.5rem;
            margin-bottom: 30px;
        }

        .login-btn {
            display: inline-block;
            background: var(--primary-color);
            color: white;
            padding: 15px 40px;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 600;
            font-size: 1.1rem;
            transition: all 0.3s ease;
        }

        .login-btn:hover {
            background: var(--primary-dark);
            transform: translateY(-3px);
            box-shadow: 0 7px 20px rgba(45, 108, 223, 0.3);
        }

        /* ======= RESPONSIVE DESIGN ======= */

        /* Large Tablets and Small Laptops (769px to 1024px) */
        @media (max-width: 1024px) {
            .profile-grid {
                grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                gap: 20px;
            }
            
            .card-header {
                padding: 30px 25px;
            }
            
            .card-body {
                padding: 30px 25px;
            }
        }

        /* Tablets (577px to 768px) */
        @media (max-width: 768px) {
            .profile-grid {
                grid-template-columns: 1fr;
                gap: 20px;
            }
            
            .card-header h1 {
                font-size: 1.8rem;
            }
            
            .user-avatar {
                width: 80px;
                height: 80px;
            }
            
            .user-avatar i {
                font-size: 32px;
            }
            
            .btn {
                min-width: 160px;
                padding: 14px 28px;
            }
            
            .btn-group {
                flex-direction: column;
                align-items: center;
            }
            
            .btn {
                width: 100%;
                max-width: 300px;
            }
        }

        /* Mobile Devices (481px to 576px) */
        @media (max-width: 576px) {
            body {
                padding: 15px;
            }
            
            .profile-container {
                max-width: 100%;
            }
            
            .card-header {
                padding: 25px 20px;
            }
            
            .card-header h1 {
                font-size: 1.6rem;
            }
            
            .card-header p {
                font-size: 1rem;
            }
            
            .card-body {
                padding: 25px 20px;
            }
            
            .profile-field {
                padding: 20px;
            }
            
            .field-value {
                font-size: 1.2rem;
            }
            
            .field-value.balance {
                font-size: 1.4rem;
            }
            
            .actions-section {
                margin-top: 40px;
                padding-top: 25px;
            }
        }

        /* Small Mobile Devices (up to 480px) */
        @media (max-width: 480px) {
            body {
                padding: 10px;
            }
            
            .card-header {
                padding: 20px 15px;
            }
            
            .card-header h1 {
                font-size: 1.4rem;
            }
            
            .user-avatar {
                width: 70px;
                height: 70px;
                margin-bottom: 15px;
            }
            
            .user-avatar i {
                font-size: 28px;
            }
            
            .card-body {
                padding: 20px 15px;
            }
            
            .profile-field {
                padding: 18px;
            }
            
            .field-label {
                font-size: 0.85rem;
            }
            
            .field-value {
                font-size: 1.1rem;
            }
            
            .btn {
                padding: 14px 20px;
                font-size: 0.95rem;
                min-width: auto;
                width: 100%;
            }
            
            .message-container {
                padding: 40px 20px;
            }
            
            .error-message {
                font-size: 1.3rem;
            }
        }

        /* Extra Small Devices (up to 360px) */
        @media (max-width: 360px) {
            .card-header h1 {
                font-size: 1.3rem;
            }
            
            .field-value {
                font-size: 1rem;
            }
            
            .btn {
                padding: 12px 18px;
                font-size: 0.9rem;
            }
        }

        /* Landscape Mode for Mobile */
        @media (max-height: 600px) and (orientation: landscape) {
            body {
                padding: 10px;
                align-items: flex-start;
            }
            
            .profile-container {
                margin: 20px auto;
            }
            
            .card-header {
                padding: 20px;
            }
            
            .user-avatar {
                width: 60px;
                height: 60px;
                margin-bottom: 10px;
            }
        }

        /* High Resolution Screens */
        @media (min-width: 1400px) {
            .profile-container {
                max-width: 900px;
            }
            
            .profile-grid {
                grid-template-columns: repeat(2, 1fr);
                gap: 30px;
            }
        }

        /* Print Styles */
        @media print {
            .profile-card {
                box-shadow: none;
                border: 1px solid #ddd;
            }
            
            .btn-group {
                display: none;
            }
        }

        /* Icon Styles */
        .icon {
            display: inline-block;
            width: 24px;
            height: 24px;
            background-size: contain;
            background-repeat: no-repeat;
            background-position: center;
        }
    </style>

    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="profile-container">
        <%
            UserBean userData = (UserBean) session.getAttribute("userdetails");
            if(userData == null){
                request.setAttribute("msg", "Login First");
        %>
        
        <div class="message-container">
            <div class="error-message">
                <i class="fas fa-exclamation-triangle"></i> Please Login First
            </div>
            <p style="color: var(--text-medium); margin-bottom: 30px;">
                You need to be logged in to view your profile.
            </p>
            <a href="login.jsp" class="login-btn">
                <i class="fas fa-sign-in-alt"></i> Go to Login
            </a>
        </div>

        <%
            } else {
        %>

        <div class="profile-card">
            <!-- Card Header -->
            <div class="card-header">
                <div class="user-avatar">
                    <i class="fas fa-user-circle"></i>
                </div>
                <div class="header-content">
                    <h1><%= userData.getFull_Name() %></h1>
                    <p><%= userData.getEmail() %></p>
                    <p>Account: <%= userData.getAccount_Number() %></p>
                    <div class="account-type">
                        <i class="fas fa-star"></i> Premium Banking Customer
                    </div>
                </div>
            </div>

            <!-- Card Body -->
            <div class="card-body">
                <div class="profile-grid">
                    <!-- Personal Information -->
                    <div class="profile-field">
                        <div class="field-label">
                            <i class="fas fa-user"></i> Full Name
                        </div>
                        <div class="field-value"><%= userData.getFull_Name() %></div>
                    </div>

                    <div class="profile-field">
                        <div class="field-label">
                            <i class="fas fa-user-tag"></i> Username
                        </div>
                        <div class="field-value"><%= userData.getUserName() %></div>
                    </div>

                    <!-- Account Information -->
                    <div class="profile-field">
                        <div class="field-label">
                            <i class="fas fa-wallet"></i> Account Balance
                        </div>
                        <div class="field-value balance">₹ <%= String.format("%,.2f", userData.getBalance()) %></div>
                    </div>

                    <div class="profile-field">
                        <div class="field-label">
                            <i class="fas fa-credit-card"></i> Account Number
                        </div>
                        <div class="field-value"><%= userData.getAccount_Number() %></div>
                    </div>

                    <!-- Contact Information -->
                    <div class="profile-field">
                        <div class="field-label">
                            <i class="fas fa-envelope"></i> Email Address
                        </div>
                        <div class="field-value"><%= userData.getEmail() %></div>
                    </div>

                    <div class="profile-field">
                        <div class="field-label">
                            <i class="fas fa-phone"></i> Phone Number
                        </div>
                        <div class="field-value"><%= userData.getPhone() %></div>
                    </div>
                </div>

                <!-- Action Buttons -->
                <div class="actions-section">
                    <div class="btn-group">
                        <a class="btn btn-secondary" href="Dashboard">
                            <i class="fas fa-arrow-left"></i> Back to Dashboard
                        </a>
                        <a class="btn btn-primary" href="edit?user_id=<%= userData.getUser_Id() %>">
                            <i class="fas fa-edit"></i> Edit Profile
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <%
            }
        %>
    </div>
</body>
</html>