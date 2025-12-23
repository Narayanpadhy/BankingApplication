<%@page import="com.achyuta.bean.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
<title>Edit Profile - Gramin Bank</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
    /* ===== CSS Variables ===== */
    :root {
        --primary: #0B57D0;
        --primary-dark: #094bb5;
        --primary-light: #4d7fdc;
        --secondary: #1e88e5;
        --accent: #42a5f5;
        --success: #28a745;
        --danger: #dc3545;
        --light-bg: #eef2f7;
        --card-bg: #ffffff;
        --text-dark: #1a1a1a;
        --text-light: #666666;
        --border: #d1d9e6;
        --shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
        --shadow-hover: 0 15px 40px rgba(0, 0, 0, 0.12);
        --radius: 12px;
        --radius-lg: 16px;
        --transition: all 0.3s ease;
    }

    /* ===== Base Styles ===== */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: var(--light-bg);
        color: var(--text-dark);
        line-height: 1.6;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 20px;
        background-image: radial-gradient(circle at 10% 20%, rgba(91, 173, 254, 0.05) 0%, rgba(91, 173, 254, 0.05) 20%, transparent 20%, transparent 100%), radial-gradient(circle at 90% 80%, rgba(91, 173, 254, 0.05) 0%, rgba(91, 173, 254, 0.05) 20%, transparent 20%, transparent 100%);
    }

    /* ===== Main Container ===== */
    .container {
        width: 100%;
        max-width: 520px;
        background: var(--card-bg);
        border-radius: var(--radius-lg);
        box-shadow: var(--shadow);
        overflow: hidden;
        animation: fadeInUp 0.5s ease-out;
    }

    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translateY(30px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    /* ===== Header Section ===== */
    .header {
        background: linear-gradient(135deg, var(--primary), var(--secondary));
        color: white;
        padding: 28px 30px;
        text-align: center;
        position: relative;
        overflow: hidden;
    }

    .header::before {
        content: "";
        position: absolute;
        top: -50%;
        right: -50%;
        width: 200px;
        height: 200px;
        background: rgba(255, 255, 255, 0.1);
        border-radius: 50%;
    }

    .header::after {
        content: "";
        position: absolute;
        bottom: -30%;
        left: -30%;
        width: 150px;
        height: 150px;
        background: rgba(255, 255, 255, 0.05);
        border-radius: 50%;
    }

    .header h2 {
        font-size: 1.8rem;
        font-weight: 700;
        margin-bottom: 10px;
        position: relative;
        z-index: 1;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 12px;
    }

    .header h2 i {
        font-size: 1.6rem;
    }

    .header p {
        font-size: 0.95rem;
        opacity: 0.9;
        position: relative;
        z-index: 1;
    }

    /* ===== Profile Picture Section ===== */
    .profile-pic-section {
        text-align: center;
        padding: 20px 0 10px;
        position: relative;
    }

    .profile-pic {
        width: 100px;
        height: 100px;
        border-radius: 50%;
        background: linear-gradient(135deg, var(--primary-light), var(--accent));
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 15px;
        color: white;
        font-size: 2.5rem;
        box-shadow: 0 5px 15px rgba(11, 87, 208, 0.3);
        border: 4px solid white;
        position: relative;
    }

    .profile-pic i {
        animation: bounce 2s infinite;
    }

    @keyframes bounce {
        0%, 100% { transform: translateY(0); }
        50% { transform: translateY(-5px); }
    }

    /* ===== Form Styles ===== */
    .form-content {
        padding: 30px;
    }

    .form-group {
        margin-bottom: 24px;
        position: relative;
    }

    .form-group label {
        display: block;
        margin-bottom: 10px;
        font-weight: 600;
        color: var(--text-dark);
        font-size: 0.95rem;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .form-group label i {
        color: var(--primary);
        font-size: 0.9rem;
        width: 20px;
    }

    .input-container {
        position: relative;
    }

    .form-control {
        width: 100%;
        padding: 16px 18px 16px 45px;
        border: 2px solid var(--border);
        border-radius: 10px;
        font-size: 1rem;
        font-family: inherit;
        background: #fcfdfe;
        transition: var(--transition);
        color: var(--text-dark);
    }

    .form-control:focus {
        outline: none;
        border-color: var(--accent);
        background: white;
        box-shadow: 0 0 0 4px rgba(66, 165, 245, 0.1);
    }

    .form-control::placeholder {
        color: #aaa;
    }

    .form-control[readonly] {
        background: #f5f7fa;
        color: var(--text-light);
        cursor: not-allowed;
        border-color: #e0e6f0;
    }

    .input-icon {
        position: absolute;
        left: 18px;
        top: 50%;
        transform: translateY(-50%);
        color: var(--primary-light);
        font-size: 1rem;
        z-index: 2;
    }

    .readonly-badge {
        position: absolute;
        right: 15px;
        top: 50%;
        transform: translateY(-50%);
        background: #e8f0fe;
        color: var(--primary);
        font-size: 0.75rem;
        padding: 3px 10px;
        border-radius: 20px;
        font-weight: 600;
    }

    /* ===== Submit Button ===== */
    .submit-btn {
        width: 100%;
        padding: 18px;
        background: linear-gradient(135deg, var(--primary), var(--secondary));
        border: none;
        color: white;
        border-radius: 10px;
        font-size: 1.1rem;
        font-weight: 600;
        cursor: pointer;
        transition: var(--transition);
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 12px;
        letter-spacing: 0.5px;
        margin-top: 10px;
        position: relative;
        overflow: hidden;
    }

    .submit-btn::before {
        content: "";
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
        transition: 0.5s;
    }

    .submit-btn:hover {
        background: linear-gradient(135deg, var(--primary-dark), var(--primary));
        transform: translateY(-3px);
        box-shadow: var(--shadow-hover);
    }

    .submit-btn:hover::before {
        left: 100%;
    }

    .submit-btn:active {
        transform: translateY(-1px);
    }

    /* ===== Back Link ===== */
    .back-link {
        text-align: center;
        margin-top: 25px;
        padding-top: 25px;
        border-top: 1px solid var(--border);
    }

    .back-link a {
        color: var(--primary);
        text-decoration: none;
        font-weight: 600;
        font-size: 0.95rem;
        padding: 10px 20px;
        border-radius: 8px;
        background: #f0f5ff;
        transition: var(--transition);
        display: inline-flex;
        align-items: center;
        gap: 8px;
    }

    .back-link a:hover {
        background: var(--primary);
        color: white;
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(11, 87, 208, 0.2);
    }

    /* ===== RESPONSIVE BREAKPOINTS ===== */

    /* Tablet (768px and below) */
    @media (max-width: 768px) {
        body {
            padding: 15px;
        }
        
        .container {
            max-width: 100%;
        }
        
        .header {
            padding: 24px 25px;
        }
        
        .header h2 {
            font-size: 1.6rem;
        }
        
        .form-content {
            padding: 25px;
        }
        
        .profile-pic {
            width: 90px;
            height: 90px;
            font-size: 2.2rem;
        }
    }

    /* Mobile (480px and below) */
    @media (max-width: 480px) {
        body {
            padding: 10px;
        }
        
        .header {
            padding: 20px;
        }
        
        .header h2 {
            font-size: 1.4rem;
            flex-direction: column;
            gap: 8px;
        }
        
        .header p {
            font-size: 0.9rem;
        }
        
        .form-content {
            padding: 20px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-control {
            padding: 14px 16px 14px 42px;
            font-size: 0.95rem;
        }
        
        .input-icon {
            left: 16px;
            font-size: 0.9rem;
        }
        
        .profile-pic {
            width: 80px;
            height: 80px;
            font-size: 2rem;
        }
        
        .submit-btn {
            padding: 16px;
            font-size: 1rem;
        }
        
        .back-link a {
            padding: 10px 18px;
            font-size: 0.9rem;
        }
    }

    /* Small Mobile (360px and below) */
    @media (max-width: 360px) {
        .header h2 {
            font-size: 1.3rem;
        }
        
        .form-content {
            padding: 18px 15px;
        }
        
        .form-control {
            padding: 12px 14px 12px 40px;
        }
        
        .input-icon {
            left: 14px;
        }
        
        .readonly-badge {
            font-size: 0.7rem;
            padding: 2px 8px;
        }
        
        .submit-btn {
            padding: 14px;
        }
    }

    /* Landscape Mode */
    @media (max-height: 600px) and (orientation: landscape) {
        body {
            padding: 10px;
            align-items: flex-start;
            min-height: auto;
        }
        
        .container {
            margin: 20px 0;
        }
        
        .header {
            padding: 20px;
        }
        
        .form-content {
            padding: 20px;
        }
        
        .form-group {
            margin-bottom: 18px;
        }
        
        .form-control {
            padding: 12px 14px 12px 42px;
        }
        
        .profile-pic-section {
            padding: 15px 0 5px;
        }
        
        .profile-pic {
            width: 70px;
            height: 70px;
            font-size: 1.8rem;
            margin-bottom: 10px;
        }
    }
</style>
</head>

<body>

<%
    UserBean userData = (UserBean) request.getAttribute("userDetailsToUpdate");
    if (userData == null) {
        // Handle case when user data is not available
        response.sendRedirect("Dashboard.jsp");
        return;
    }
%>

<div class="container">
    <!-- Header Section -->
    <div class="header">
        <h2><i class="fas fa-user-edit"></i> Edit Your Profile</h2>
        <p>Update your personal information and contact details</p>
    </div>

    <!-- Profile Picture -->
    <div class="profile-pic-section">
        <div class="profile-pic">
            <i class="fas fa-user"></i>
        </div>
        <p style="color: var(--text-light); font-size: 0.9rem; margin-bottom: 10px;">
            Account Holder: <strong><%= userData.getFull_Name() %></strong>
        </p>
    </div>

    <!-- Edit Form -->
    <div class="form-content">
        <form action="updateuser" method="post" id="editProfileForm">
            
            <!-- Username (Readonly) -->
            <div class="form-group">
                <label for="username"><i class="fas fa-user-tag"></i> Username</label>
                <div class="input-container">
                    <i class="fas fa-user input-icon"></i>
                    <input type="text" 
                           id="username" 
                           name="username" 
                           class="form-control" 
                           value="<%= userData.getUserName() %>" 
                           readonly>
                    <span class="readonly-badge">Fixed</span>
                </div>
            </div>

            <!-- Account Number (Readonly) -->
            <div class="form-group">
                <label for="accnumber"><i class="fas fa-id-card"></i> Account Number</label>
                <div class="input-container">
                    <i class="fas fa-credit-card input-icon"></i>
                    <input type="text" 
                           id="accnumber" 
                           name="accnumber" 
                           class="form-control" 
                           value="<%= userData.getAccount_Number() %>" 
                           readonly>
                    <span class="readonly-badge">Cannot Change</span>
                </div>
            </div>

            <!-- Full Name -->
            <div class="form-group">
                <label for="fullname"><i class="fas fa-signature"></i> Full Name</label>
                <div class="input-container">
                    <i class="fas fa-user input-icon"></i>
                    <input type="text" 
                           id="fullname" 
                           name="fullname" 
                           class="form-control" 
                           value="<%= userData.getFull_Name() %>" 
                           required
                           pattern="[A-Za-z\s]{3,50}"
                           title="Full name must be 3-50 characters with letters and spaces only">
                </div>
                <div class="hint" style="font-size: 0.85rem; color: var(--text-light); margin-top: 5px;">
                    Enter your legal full name (3-50 characters)
                </div>
            </div>

            <!-- Email -->
            <div class="form-group">
                <label for="mail"><i class="fas fa-envelope"></i> Email Address</label>
                <div class="input-container">
                    <i class="fas fa-at input-icon"></i>
                    <input type="email" 
                           id="mail" 
                           name="mail" 
                           class="form-control" 
                           value="<%= userData.getEmail() %>" 
                           required
                           pattern="[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,}$"
                           title="Please enter a valid email address">
                </div>
            </div>

            <!-- Phone Number -->
            <div class="form-group">
                <label for="phone"><i class="fas fa-phone"></i> Phone Number</label>
                <div class="input-container">
                    <i class="fas fa-mobile-alt input-icon"></i>
                    <input type="tel" 
                           id="phone" 
                           name="phone" 
                           class="form-control" 
                           value="<%= userData.getPhone() %>" 
                           required
                           pattern="[0-9]{10}"
                           title="Please enter a valid 10-digit phone number"
                           maxlength="10">
                </div>
                <div class="hint" style="font-size: 0.85rem; color: var(--text-light); margin-top: 5px;">
                    10-digit mobile number without country code
                </div>
            </div>

            <!-- Hidden User ID -->
            <input type="hidden" name="userid" value="<%= userData.getUser_Id() %>">

            <!-- Submit Button -->
            <button type="submit" class="submit-btn">
                <i class="fas fa-save"></i> Save Changes
            </button>
        </form>

        <!-- Back Link -->
        <div class="back-link">
            <a href="Dashboard.jsp">
                <i class="fas fa-arrow-left"></i> Back to Dashboard
            </a>
        </div>
    </div>
</div>

<!-- JavaScript for Enhanced Functionality -->
<script>
    // Form Validation
    const editProfileForm = document.getElementById('editProfileForm');
    const fullnameInput = document.getElementById('fullname');
    const emailInput = document.getElementById('mail');
    const phoneInput = document.getElementById('phone');
    
    // Real-time validation for phone number
    phoneInput.addEventListener('input', function() {
        // Remove non-numeric characters
        this.value = this.value.replace(/[^0-9]/g, '');
        
        // Limit to 10 digits
        if (this.value.length > 10) {
            this.value = this.value.slice(0, 10);
        }
        
        // Visual feedback
        if (this.value.length === 10) {
            this.style.borderColor = 'var(--success)';
        } else {
            this.style.borderColor = '';
        }
    });
    
    // Real-time validation for full name
    fullnameInput.addEventListener('input', function() {
        const value = this.value.trim();
        
        // Check if name contains only letters and spaces
        const isValid = /^[A-Za-z\s]{3,50}$/.test(value);
        
        if (isValid) {
            this.style.borderColor = 'var(--success)';
        } else {
            this.style.borderColor = '';
        }
    });
    
    // Real-time validation for email
    emailInput.addEventListener('input', function() {
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        const isValid = emailRegex.test(this.value);
        
        if (isValid) {
            this.style.borderColor = 'var(--success)';
        } else {
            this.style.borderColor = '';
        }
    });
    
    // Form submission validation
    editProfileForm.addEventListener('submit', function(event) {
        let isValid = true;
        
        // Validate full name
        const fullname = fullnameInput.value.trim();
        if (fullname.length < 3 || fullname.length > 50) {
            fullnameInput.setCustomValidity('Full name must be between 3 and 50 characters');
            isValid = false;
        } else if (!/^[A-Za-z\s]+$/.test(fullname)) {
            fullnameInput.setCustomValidity('Full name can only contain letters and spaces');
            isValid = false;
        } else {
            fullnameInput.setCustomValidity('');
        }
        
        // Validate email
        const email = emailInput.value.trim();
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(email)) {
            emailInput.setCustomValidity('Please enter a valid email address');
            isValid = false;
        } else {
            emailInput.setCustomValidity('');
        }
        
        // Validate phone number
        const phone = phoneInput.value.trim();
        const phoneRegex = /^[0-9]{10}$/;
        if (!phoneRegex.test(phone)) {
            phoneInput.setCustomValidity('Phone number must be exactly 10 digits');
            isValid = false;
        } else {
            phoneInput.setCustomValidity('');
        }
        
        if (!isValid) {
            event.preventDefault();
            // Show validation messages
            fullnameInput.reportValidity();
            emailInput.reportValidity();
            phoneInput.reportValidity();
        } else {
            // Optional: Show confirmation message
            alert('Profile updated successfully!');
        }
    });
    
    // Initialize input validation on page load
    document.addEventListener('DOMContentLoaded', function() {
        // Trigger validation for existing values
        fullnameInput.dispatchEvent(new Event('input'));
        emailInput.dispatchEvent(new Event('input'));
        phoneInput.dispatchEvent(new Event('input'));
    });
</script>

</body>
</html>