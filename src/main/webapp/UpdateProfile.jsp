<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile Update - Gramin Bank</title>

    <style>
        /* ======= GLOBAL RESET & BASE STYLES ======= */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', 'Inter', 'Roboto', Arial, sans-serif;
        }

        :root {
            --primary-color: #0B57D0;
            --primary-dark: #0949b0;
            --primary-light: #e8f0fe;
            --success-color: #00802b;
            --success-light: #e3ffe6;
            --error-color: #cc0000;
            --error-light: #ffe5e5;
            --text-dark: #1a1a1a;
            --text-medium: #4a4a4a;
            --text-light: #666;
            --background-light: #f0f2f5;
            --background-white: #ffffff;
            --shadow-light: rgba(0, 0, 0, 0.08);
            --shadow-medium: rgba(0, 0, 0, 0.15);
            --shadow-dark: rgba(0, 0, 0, 0.25);
            --border-radius: 16px;
            --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        body {
            background: var(--background-light);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            color: var(--text-dark);
            background-image: 
                radial-gradient(circle at 10% 20%, rgba(11, 87, 208, 0.05) 0%, transparent 20%),
                radial-gradient(circle at 90% 80%, rgba(0, 128, 43, 0.05) 0%, transparent 20%);
        }

        /* ======= MAIN CONTAINER ======= */
        .container {
            width: 100%;
            max-width: 500px;
            margin: 0 auto;
        }

        /* ======= CARD STYLES ======= */
        .card {
            background: var(--background-white);
            border-radius: var(--border-radius);
            padding: 40px;
            box-shadow: 
                0 4px 6px var(--shadow-light),
                0 10px 40px var(--shadow-medium);
            text-align: center;
            position: relative;
            overflow: hidden;
            animation: cardAppear 0.8s ease-out;
            border: 1px solid rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(10px);
        }

        /* Card Background Decoration */
        .card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, var(--primary-color), var(--success-color));
            z-index: 1;
        }

        .card::after {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(11, 87, 208, 0.1) 0%, transparent 70%);
            z-index: 0;
            opacity: 0.3;
        }

        /* ======= ANIMATIONS ======= */
        @keyframes cardAppear {
            from {
                opacity: 0;
                transform: translateY(30px) scale(0.95);
            }
            to {
                opacity: 1;
                transform: translateY(0) scale(1);
            }
        }

        @keyframes iconPulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.1); }
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* ======= ICON STYLES ======= */
        .status-icon {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 25px;
            animation: iconPulse 2s ease-in-out infinite;
            position: relative;
            z-index: 2;
        }

        .success-icon {
            background: var(--success-light);
            color: var(--success-color);
            border: 3px solid var(--success-color);
        }

        .error-icon {
            background: var(--error-light);
            color: var(--error-color);
            border: 3px solid var(--error-color);
        }

        .status-icon i {
            font-size: 36px;
        }

        /* ======= MESSAGE STYLES ======= */
        .message-container {
            margin-bottom: 35px;
            position: relative;
            z-index: 2;
            animation: fadeIn 0.6s ease-out 0.3s both;
        }

        .message-title {
            font-size: 1.8rem;
            font-weight: 700;
            margin-bottom: 15px;
            color: var(--text-dark);
        }

        .message-content {
            font-size: 1.1rem;
            line-height: 1.6;
            color: var(--text-medium);
            padding: 0 10px;
        }

        .msg-success, .msg-error {
            padding: 25px;
            border-radius: 12px;
            font-size: 1.1rem;
            font-weight: 600;
            line-height: 1.5;
            margin-bottom: 25px;
            animation: fadeIn 0.5s ease-out;
            position: relative;
            z-index: 2;
            border: 2px solid transparent;
            box-shadow: 0 4px 12px var(--shadow-light);
        }

        .msg-success {
            background: var(--success-light);
            color: var(--success-color);
            border-color: rgba(0, 128, 43, 0.2);
            background-image: linear-gradient(135deg, rgba(255, 255, 255, 0.9) 0%, var(--success-light) 100%);
        }

        .msg-error {
            background: var(--error-light);
            color: var(--error-color);
            border-color: rgba(204, 0, 0, 0.2);
            background-image: linear-gradient(135deg, rgba(255, 255, 255, 0.9) 0%, var(--error-light) 100%);
        }

        .msg-success::before, .msg-error::before {
            content: '';
            position: absolute;
            left: 0;
            top: 0;
            bottom: 0;
            width: 6px;
            border-radius: 3px;
        }

        .msg-success::before {
            background: var(--success-color);
        }

        .msg-error::before {
            background: var(--error-color);
        }

        /* ======= ACTION BUTTONS ======= */
        .actions-container {
            position: relative;
            z-index: 2;
            animation: fadeIn 0.6s ease-out 0.5s both;
        }

        .button-group {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            justify-content: center;
            margin-top: 10px;
        }

        .action-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 16px 32px;
            font-size: 1rem;
            font-weight: 600;
            text-decoration: none;
            border-radius: 12px;
            border: 2px solid transparent;
            cursor: pointer;
            transition: var(--transition);
            min-width: 180px;
            position: relative;
            overflow: hidden;
        }

        .action-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.3), transparent);
            transition: left 0.7s ease;
        }

        .action-btn:hover::before {
            left: 100%;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--primary-dark) 100%);
            color: white;
            box-shadow: 0 4px 12px rgba(11, 87, 208, 0.25);
        }

        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(11, 87, 208, 0.35);
            background: linear-gradient(135deg, var(--primary-dark) 0%, #083a94 100%);
        }

        .btn-secondary {
            background: white;
            color: var(--primary-color);
            border-color: var(--primary-color);
            box-shadow: 0 4px 12px var(--shadow-light);
        }

        .btn-secondary:hover {
            background: var(--primary-light);
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(11, 87, 208, 0.2);
            border-color: var(--primary-dark);
        }

        .action-btn i {
            font-size: 1.1rem;
        }

        /* ======= RESPONSIVE DESIGN ======= */

        /* Large Tablets (769px to 1024px) */
        @media (max-width: 1024px) {
            .card {
                padding: 35px 30px;
            }
            
            .status-icon {
                width: 75px;
                height: 75px;
            }
            
            .status-icon i {
                font-size: 34px;
            }
        }

        /* Tablets (577px to 768px) */
        @media (max-width: 768px) {
            .card {
                padding: 30px 25px;
                max-width: 450px;
            }
            
            .message-title {
                font-size: 1.6rem;
            }
            
            .message-content {
                font-size: 1rem;
            }
            
            .action-btn {
                min-width: 160px;
                padding: 15px 28px;
            }
            
            .button-group {
                gap: 12px;
            }
        }

        /* Mobile Devices (481px to 576px) */
        @media (max-width: 576px) {
            body {
                padding: 15px;
                background-image: 
                    radial-gradient(circle at 5% 10%, rgba(11, 87, 208, 0.05) 0%, transparent 30%),
                    radial-gradient(circle at 95% 90%, rgba(0, 128, 43, 0.05) 0%, transparent 30%);
            }
            
            .card {
                padding: 25px 20px;
                max-width: 100%;
                border-radius: 14px;
            }
            
            .status-icon {
                width: 70px;
                height: 70px;
                margin-bottom: 20px;
            }
            
            .status-icon i {
                font-size: 32px;
            }
            
            .message-title {
                font-size: 1.5rem;
                margin-bottom: 12px;
            }
            
            .msg-success, .msg-error {
                padding: 20px;
                font-size: 1rem;
                margin-bottom: 20px;
            }
            
            .button-group {
                flex-direction: column;
                align-items: stretch;
                gap: 12px;
            }
            
            .action-btn {
                width: 100%;
                min-width: auto;
                padding: 16px 24px;
            }
        }

        /* Small Mobile Devices (up to 480px) */
        @media (max-width: 480px) {
            body {
                padding: 12px;
            }
            
            .card {
                padding: 22px 18px;
                border-radius: 12px;
            }
            
            .status-icon {
                width: 65px;
                height: 65px;
                margin-bottom: 18px;
            }
            
            .status-icon i {
                font-size: 30px;
            }
            
            .message-title {
                font-size: 1.4rem;
            }
            
            .message-content {
                font-size: 0.95rem;
                padding: 0;
            }
            
            .msg-success, .msg-error {
                padding: 18px;
                font-size: 0.95rem;
                margin-bottom: 18px;
            }
            
            .action-btn {
                padding: 15px 22px;
                font-size: 0.95rem;
            }
        }

        /* Extra Small Devices (up to 360px) */
        @media (max-width: 360px) {
            .card {
                padding: 20px 15px;
            }
            
            .status-icon {
                width: 60px;
                height: 60px;
            }
            
            .status-icon i {
                font-size: 28px;
            }
            
            .message-title {
                font-size: 1.3rem;
            }
            
            .msg-success, .msg-error {
                padding: 16px;
                font-size: 0.9rem;
            }
            
            .action-btn {
                padding: 14px 20px;
                font-size: 0.9rem;
            }
        }

        /* Landscape Mode for Mobile */
        @media (max-height: 600px) and (orientation: landscape) {
            body {
                padding: 10px;
                align-items: flex-start;
                min-height: auto;
            }
            
            .container {
                margin: 20px auto;
            }
            
            .card {
                padding: 25px;
                max-width: 500px;
            }
            
            .status-icon {
                width: 60px;
                height: 60px;
                margin-bottom: 15px;
            }
            
            .button-group {
                flex-direction: row;
                flex-wrap: wrap;
            }
            
            .action-btn {
                min-width: 140px;
                flex: 1;
            }
        }

        /* High Resolution Screens */
        @media (min-width: 1400px) {
            .container {
                max-width: 550px;
            }
            
            .card {
                padding: 45px;
            }
            
            .message-title {
                font-size: 2rem;
            }
        }

        /* Reduced Motion */
        @media (prefers-reduced-motion: reduce) {
            .card, .message-container, .actions-container,
            .msg-success, .msg-error, .status-icon,
            .action-btn::before {
                animation: none !important;
                transition: none !important;
            }
            
            .action-btn:hover {
                transform: none !important;
            }
        }

        /* Dark Mode Support */
        @media (prefers-color-scheme: dark) {
            :root {
                --background-light: #121212;
                --background-white: #1e1e1e;
                --text-dark: #ffffff;
                --text-medium: #e0e0e0;
                --text-light: #b0b0b0;
                --shadow-light: rgba(0, 0, 0, 0.3);
                --shadow-medium: rgba(0, 0, 0, 0.5);
                --primary-light: #2d3748;
            }
            
            .card {
                border-color: rgba(255, 255, 255, 0.1);
            }
            
            .btn-secondary {
                background: #2d3748;
                border-color: #4a5568;
                color: #e2e8f0;
            }
            
            .btn-secondary:hover {
                background: #4a5568;
            }
        }
    </style>

    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="container">
        <div class="card">
            <%
                String updated = (String) request.getAttribute("updateprofile");
                String notUpdated = (String) request.getAttribute("updateprofiledenied");

                if(updated != null){
            %>
            <div class="status-icon success-icon">
                <i class="fas fa-check-circle"></i>
            </div>
            <div class="message-container">
                <h2 class="message-title">Profile Updated Successfully</h2>
                <div class="msg-success">
                    <i class="fas fa-check-circle"></i> <%= updated %>
                </div>
            </div>
            <%
                } else if(notUpdated != null){
            %>
            <div class="status-icon error-icon">
                <i class="fas fa-exclamation-circle"></i>
            </div>
            <div class="message-container">
                <h2 class="message-title">Update Failed</h2>
                <div class="msg-error">
                    <i class="fas fa-exclamation-circle"></i> <%= notUpdated %>
                </div>
            </div>
            <%
                } else {
            %>
            <div class="status-icon">
                <i class="fas fa-info-circle" style="color: var(--primary-color);"></i>
            </div>
            <div class="message-container">
                <h2 class="message-title">Update Status</h2>
                <p class="message-content">No update information available.</p>
            </div>
            <%
                }
            %>

            <div class="actions-container">
                <div class="button-group">
                    <a href="ViewProfile.jsp" class="action-btn btn-primary">
                        <i class="fas fa-user-circle"></i> View Profile
                    </a>
                    <a href="Dashboard" class="action-btn btn-secondary">
                        <i class="fas fa-tachometer-alt"></i> Dashboard
                    </a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>