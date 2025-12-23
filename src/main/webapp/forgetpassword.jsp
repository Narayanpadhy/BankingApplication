<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Forgot Password - Gramin Bank</title>
    <style>
        /* ===== RESET & BASE STYLES ===== */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f0f4f9;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        /* ===== MAIN CONTAINER ===== */
        .container {
            display: flex;
            width: 100%;
            max-width: 1200px;
            min-height: 90vh;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
        }

        /* ===== LEFT SIDE - IMAGE SECTION ===== */
        .image-section {
            flex: 1;
            background: linear-gradient(rgba(0, 59, 149, 0.8), rgba(0, 59, 149, 0.6)), 
                        url('https://images.pexels.com/photos/4386374/pexels-photo-4386374.jpeg') 
                        no-repeat center center/cover;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px;
            position: relative;
        }

        .image-content {
            color: white;
            text-align: center;
            max-width: 500px;
        }

        .image-content h1 {
            font-size: 2.8rem;
            font-weight: 700;
            margin-bottom: 20px;
            line-height: 1.2;
            text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.3);
        }

        .image-content p {
            font-size: 1.2rem;
            opacity: 0.9;
            line-height: 1.6;
        }

        .bank-logo {
            position: absolute;
            top: 30px;
            left: 30px;
            font-size: 1.5rem;
            font-weight: bold;
            color: white;
        }

        /* ===== RIGHT SIDE - FORM SECTION ===== */
        .form-section {
            flex: 1;
            background: white;
            padding: 40px 50px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .form-container {
            max-width: 450px;
            width: 100%;
            margin: 0 auto;
        }

        .form-header {
            margin-bottom: 30px;
        }

        .form-header h2 {
            color: #003b95;
            font-size: 2.2rem;
            margin-bottom: 10px;
            font-weight: 700;
        }

        .form-header p {
            color: #666;
            font-size: 1rem;
            line-height: 1.5;
        }

        /* ===== FORM STYLES ===== */
        .form-group {
            margin-bottom: 25px;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 600;
            font-size: 0.95rem;
        }

        .form-input {
            width: 100%;
            padding: 16px 20px;
            border: 2px solid #e1e5eb;
            border-radius: 12px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: #f8fafc;
        }

        .form-input:focus {
            outline: none;
            border-color: #003b95;
            background: white;
            box-shadow: 0 0 0 3px rgba(0, 59, 149, 0.1);
        }

        .form-input::placeholder {
            color: #999;
        }

        /* ===== ERROR MESSAGE ===== */
        .error-message {
            background: #ffecec;
            color: #d32f2f;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 25px;
            border-left: 4px solid #d32f2f;
            font-weight: 600;
            text-align: left;
        }

        /* ===== SUBMIT BUTTON ===== */
        .submit-btn {
            width: 100%;
            padding: 18px;
            background: linear-gradient(135deg, #003b95 0%, #002d70 100%);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 10px;
        }

        .submit-btn:hover {
            background: linear-gradient(135deg, #002d70 0%, #001f4d 100%);
            transform: translateY(-2px);
            box-shadow: 0 7px 15px rgba(0, 59, 149, 0.2);
        }

        .submit-btn:active {
            transform: translateY(0);
        }

        /* ===== FOOTER LINKS ===== */
        .form-footer {
            margin-top: 30px;
            text-align: center;
            color: #666;
        }

        .form-footer a {
            color: #003b95;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s ease;
        }

        .form-footer a:hover {
            color: #002d70;
            text-decoration: underline;
        }

        /* ===== RESPONSIVE DESIGN ===== */
        
        /* Tablet Devices (768px to 1024px) */
        @media (max-width: 1024px) {
            .container {
                max-width: 95%;
                min-height: auto;
            }
            
            .image-content h1 {
                font-size: 2.2rem;
            }
            
            .form-section {
                padding: 30px 40px;
            }
        }

        /* Small Tablets (600px to 768px) */
        @media (max-width: 768px) {
            .container {
                flex-direction: column;
                min-height: auto;
            }
            
            .image-section {
                padding: 40px 20px;
                min-height: 300px;
            }
            
            .image-content h1 {
                font-size: 2rem;
            }
            
            .form-section {
                padding: 40px 30px;
            }
            
            .form-container {
                max-width: 100%;
            }
        }

        /* Mobile Devices (480px to 600px) */
        @media (max-width: 600px) {
            body {
                padding: 15px;
            }
            
            .container {
                border-radius: 15px;
            }
            
            .image-section {
                min-height: 250px;
                padding: 30px 15px;
            }
            
            .image-content h1 {
                font-size: 1.8rem;
                margin-bottom: 15px;
            }
            
            .image-content p {
                font-size: 1rem;
            }
            
            .form-section {
                padding: 30px 20px;
            }
            
            .form-header h2 {
                font-size: 1.8rem;
            }
            
            .form-input {
                padding: 14px 18px;
            }
            
            .submit-btn {
                padding: 16px;
                font-size: 1rem;
            }
        }

        /* Small Mobile Devices (up to 480px) */
        @media (max-width: 480px) {
            body {
                padding: 10px;
            }
            
            .container {
                border-radius: 12px;
            }
            
            .image-section {
                min-height: 200px;
                padding: 20px 15px;
            }
            
            .image-content h1 {
                font-size: 1.5rem;
            }
            
            .bank-logo {
                top: 20px;
                left: 20px;
                font-size: 1.2rem;
            }
            
            .form-section {
                padding: 25px 15px;
            }
            
            .form-header {
                margin-bottom: 20px;
            }
            
            .form-header h2 {
                font-size: 1.5rem;
            }
            
            .form-header p {
                font-size: 0.9rem;
            }
            
            .form-group {
                margin-bottom: 20px;
            }
            
            .form-input {
                padding: 12px 16px;
                font-size: 0.95rem;
            }
            
            .submit-btn {
                padding: 15px;
            }
            
            .form-footer {
                font-size: 0.9rem;
            }
        }

        /* Very Small Devices (up to 320px) */
        @media (max-width: 320px) {
            .image-content h1 {
                font-size: 1.3rem;
            }
            
            .form-header h2 {
                font-size: 1.3rem;
            }
            
            .form-input {
                padding: 10px 14px;
            }
        }

        /* Landscape Mode for Mobile */
        @media (max-height: 600px) and (orientation: landscape) {
            .container {
                min-height: auto;
                margin: 20px 0;
            }
            
            .image-section {
                min-height: 200px;
            }
            
            body {
                padding: 10px;
            }
        }

        /* High Resolution Displays */
        @media (min-width: 1400px) {
            .container {
                max-width: 1300px;
            }
            
            .form-container {
                max-width: 500px;
            }
            
            .image-content h1 {
                font-size: 3.2rem;
            }
        }

        /* Print Styles */
        @media print {
            .container {
                box-shadow: none;
                border: 1px solid #ddd;
            }
            
            .submit-btn {
                background: #003b95 !important;
                -webkit-print-color-adjust: exact;
                print-color-adjust: exact;
            }
        }
    </style>
</head>
<body>
    <!-- ===== MAIN CONTAINER ===== -->
    <div class="container">
        
        <!-- ===== LEFT IMAGE SECTION ===== -->
        <div class="image-section">
            <div class="bank-logo">Gramin Bank</div>
            <div class="image-content">
                <h1>Reset Password Securely</h1>
                <p>Smart & Trusted Banking Solutions for Everyone</p>
            </div>
        </div>
        
        <!-- ===== RIGHT FORM SECTION ===== -->
        <div class="form-section">
            <div class="form-container">
                <div class="form-header">
                    <h2>Create New Password</h2>
                    <p>Enter your username and create a new secure password for your account.</p>
                </div>
                
                <!-- ===== JSP ERROR MESSAGE ===== -->
                <% 
                    String message = (String) request.getAttribute("msg");
                    if(message != null){ 
                %>
                    <div class="error-message">
                        <%= message %>
                    </div>
                <% } %>
                
                <!-- ===== PASSWORD RESET FORM ===== -->
                <form action="passwordupdate" method="post">
                    <div class="form-group">
                        <label class="form-label">Username</label>
                        <input type="text" 
                               name="username" 
                               class="form-input" 
                               placeholder="Enter your username" 
                               required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">New Password</label>
                        <input type="password" 
                               name="newpassword" 
                               class="form-input" 
                               placeholder="Enter new password" 
                               required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Confirm Password</label>
                        <input type="password" 
                               name="confirmpassword" 
                               class="form-input" 
                               placeholder="Confirm your password" 
                               required>
                    </div>
                    
                    <button type="submit" class="submit-btn" name="Submit">
                        Update Password
                    </button>
                </form>
                
                <!-- ===== FORM FOOTER ===== -->
                <div class="form-footer">
                    <p>Remember your password? <a href="index.jsp">Sign In</a></p>
                </div>
            </div>
        </div>
    </div>
</body>
</html>