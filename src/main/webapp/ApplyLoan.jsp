<%@page import="com.achyuta.bean.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
<title>Loan Application - Gramin Bank</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
    /* ===== CSS Variables ===== */
    :root {
        --primary: #3f4c6b;
        --primary-dark: #2e3a50;
        --primary-light: #606c88;
        --secondary: #4a6fa5;
        --accent: #5d7eb6;
        --success: #28a745;
        --danger: #dc3545;
        --warning: #ffc107;
        --light-bg: #f8f9fa;
        --card-bg: #ffffff;
        --text-dark: #2c3e50;
        --text-light: #6c757d;
        --border: #dee2e6;
        --shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        --shadow-hover: 0 15px 40px rgba(0, 0, 0, 0.15);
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
        background: linear-gradient(135deg, var(--primary), var(--primary-light));
        color: var(--text-dark);
        line-height: 1.6;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 20px;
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
        padding: 25px 30px;
        text-align: center;
        position: relative;
    }

    .header h2 {
        font-size: 1.8rem;
        font-weight: 700;
        margin-bottom: 5px;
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
        margin-top: 8px;
    }

    /* ===== Content Area ===== */
    .content {
        padding: 30px;
    }

    /* ===== Message Boxes ===== */
    .message-box {
        padding: 18px;
        border-radius: 10px;
        margin-bottom: 25px;
        display: flex;
        align-items: center;
        gap: 15px;
        animation: slideIn 0.4s ease-out;
        border-left: 5px solid transparent;
    }

    @keyframes slideIn {
        from {
            opacity: 0;
            transform: translateX(-20px);
        }
        to {
            opacity: 1;
            transform: translateX(0);
        }
    }

    .message-box.error {
        background: #ffeaea;
        color: var(--danger);
        border-left-color: var(--danger);
    }

    .message-box.success {
        background: #eaffea;
        color: var(--success);
        border-left-color: var(--success);
    }

    .message-box i {
        font-size: 1.3rem;
        flex-shrink: 0;
    }

    .message-content {
        flex: 1;
    }

    .message-content strong {
        display: block;
        margin-bottom: 5px;
        font-size: 1.05rem;
    }

    /* ===== Form Styles ===== */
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
    }

    .form-control {
        width: 100%;
        padding: 16px 18px;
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
        box-shadow: 0 0 0 4px rgba(93, 126, 182, 0.1);
    }

    .form-control::placeholder {
        color: #aaa;
    }

    /* Remove number spinner */
    input[type=number]::-webkit-inner-spin-button,
    input[type=number]::-webkit-outer-spin-button {
        -webkit-appearance: none;
        margin: 0;
    }

    input[type=number] {
        -moz-appearance: textfield;
    }

    /* Select dropdown styling */
    select.form-control {
        appearance: none;
        background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='%233f4c6b' viewBox='0 0 16 16'%3E%3Cpath d='M7.247 11.14 2.451 5.658C1.885 5.013 2.345 4 3.204 4h9.592a1 1 0 0 1 .753 1.659l-4.796 5.48a1 1 0 0 1-1.506 0z'/%3E%3C/svg%3E");
        background-repeat: no-repeat;
        background-position: right 18px center;
        background-size: 16px;
        padding-right: 45px;
    }

    /* ===== Loan Type Options ===== */
    .loan-options {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(120px, 1fr));
        gap: 12px;
        margin-top: 10px;
    }

    .loan-option {
        display: flex;
        flex-direction: column;
        align-items: center;
        padding: 15px 10px;
        border: 2px solid var(--border);
        border-radius: 10px;
        background: white;
        cursor: pointer;
        transition: var(--transition);
        text-align: center;
    }

    .loan-option:hover {
        border-color: var(--accent);
        background: #f8faff;
        transform: translateY(-3px);
    }

    .loan-option.selected {
        border-color: var(--primary);
        background: #eef2ff;
        box-shadow: 0 5px 15px rgba(63, 76, 107, 0.1);
    }

    .loan-option i {
        font-size: 1.8rem;
        margin-bottom: 10px;
        color: var(--primary);
    }

    .loan-option span {
        font-size: 0.9rem;
        font-weight: 600;
        color: var(--text-dark);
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
    }

    .submit-btn:hover {
        background: linear-gradient(135deg, var(--primary-dark), var(--primary));
        transform: translateY(-3px);
        box-shadow: var(--shadow-hover);
    }

    .submit-btn:active {
        transform: translateY(-1px);
    }

    /* ===== Navigation Links ===== */
    .nav-links {
        display: flex;
        justify-content: center;
        gap: 25px;
        margin-top: 30px;
        padding-top: 25px;
        border-top: 1px solid var(--border);
        flex-wrap: wrap;
    }

    .nav-link {
        color: var(--primary);
        text-decoration: none;
        font-weight: 600;
        font-size: 0.95rem;
        padding: 10px 18px;
        border-radius: 8px;
        background: #f0f4ff;
        transition: var(--transition);
        display: flex;
        align-items: center;
        gap: 8px;
        white-space: nowrap;
    }

    .nav-link:hover {
        background: var(--primary);
        color: white;
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(63, 76, 107, 0.2);
    }

    .nav-link i {
        font-size: 0.9rem;
    }

    /* ===== Loan Calculator Info ===== */
    .loan-info {
        background: #f8f9ff;
        border-radius: 10px;
        padding: 20px;
        margin-top: 30px;
        border-left: 4px solid var(--accent);
    }

    .loan-info h4 {
        color: var(--primary);
        margin-bottom: 12px;
        font-size: 1.1rem;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .loan-info ul {
        list-style: none;
        padding-left: 0;
    }

    .loan-info li {
        padding: 8px 0;
        display: flex;
        align-items: center;
        gap: 10px;
        font-size: 0.9rem;
        color: var(--text-light);
    }

    .loan-info li i {
        color: var(--success);
        font-size: 0.8rem;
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
            padding: 20px 25px;
        }
        
        .header h2 {
            font-size: 1.6rem;
        }
        
        .content {
            padding: 25px;
        }
        
        .loan-options {
            grid-template-columns: repeat(2, 1fr);
        }
        
        .nav-links {
            gap: 15px;
        }
        
        .nav-link {
            padding: 10px 15px;
            font-size: 0.9rem;
        }
    }

    /* Mobile (480px and below) */
    @media (max-width: 480px) {
        body {
            padding: 10px;
        }
        
        .header {
            padding: 18px 20px;
        }
        
        .header h2 {
            font-size: 1.4rem;
            flex-direction: column;
            gap: 8px;
        }
        
        .content {
            padding: 20px;
        }
        
        .message-box {
            padding: 15px;
            flex-direction: column;
            text-align: center;
            gap: 10px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-control {
            padding: 14px 16px;
            font-size: 0.95rem;
        }
        
        .loan-options {
            grid-template-columns: 1fr;
        }
        
        .loan-option {
            padding: 12px;
        }
        
        .submit-btn {
            padding: 16px;
            font-size: 1rem;
        }
        
        .nav-links {
            flex-direction: column;
            align-items: center;
            gap: 12px;
        }
        
        .nav-link {
            width: 100%;
            justify-content: center;
        }
    }

    /* Small Mobile (360px and below) */
    @media (max-width: 360px) {
        .header h2 {
            font-size: 1.3rem;
        }
        
        .header p {
            font-size: 0.85rem;
        }
        
        .content {
            padding: 18px 15px;
        }
        
        .form-control {
            padding: 12px 14px;
        }
        
        .loan-option i {
            font-size: 1.6rem;
        }
        
        .loan-option span {
            font-size: 0.85rem;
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
            padding: 15px 20px;
        }
        
        .content {
            padding: 20px;
        }
        
        .form-group {
            margin-bottom: 18px;
        }
        
        .form-control {
            padding: 12px 14px;
        }
    }
</style>
</head>

<body>

<div class="container">
    <!-- Header -->
    <div class="header">
        <h2><i class="fas fa-hand-holding-usd"></i> Loan Application</h2>
        <p>Apply for a loan with competitive interest rates</p>
    </div>

    <!-- Content -->
    <div class="content">
        <%
            String approved = (String) request.getAttribute("loan");
            String notApproved = (String) request.getAttribute("notapproved");
            UserBean bean = (UserBean) session.getAttribute("userdetails");
        %>

        <!-- Error Message -->
        <% if(notApproved != null){ %>
            <div class="message-box error">
                <i class="fas fa-exclamation-circle"></i>
                <div class="message-content">
                    <strong>Application Not Approved</strong>
                    <%= notApproved %>
                </div>
            </div>
        <% } %>

        <!-- Success Message -->
        <% if(approved != null){ %>
            <div class="message-box success">
                <i class="fas fa-check-circle"></i>
                <div class="message-content">
                    <strong>Congratulations, <%= bean.getFull_Name() %>!</strong>
                    <%= approved %>
                </div>
            </div>
        <% } %>

        <!-- Loan Application Form -->
        <form action="loan" method="post" id="loanForm">
            
            <!-- Loan Amount -->
            <div class="form-group">
                <label for="loanamount"><i class="fas fa-rupee-sign"></i> Loan Amount (₹)</label>
                <input type="number" 
                       id="loanamount" 
                       name="loanamount" 
                       class="form-control" 
                       placeholder="Enter loan amount (e.g., 50000)" 
                       required
                       min="1000"
                       max="10000000">
                <div class="amount-hint" style="font-size: 0.85rem; color: var(--text-light); margin-top: 5px;">
                    Minimum: ₹1,000 | Maximum: ₹1,00,00,000
                </div>
            </div>

            <!-- Loan Type -->
            <div class="form-group">
                <label><i class="fas fa-list-alt"></i> Loan Type</label>
                <div class="loan-options" id="loanTypeOptions">
                    <div class="loan-option" data-value="homeloan">
                        <i class="fas fa-home"></i>
                        <span>Home Loan</span>
                    </div>
                    <div class="loan-option" data-value="educationloan">
                        <i class="fas fa-graduation-cap"></i>
                        <span>Education Loan</span>
                    </div>
                    <div class="loan-option" data-value="goldloan">
                        <i class="fas fa-gem"></i>
                        <span>Gold Loan</span>
                    </div>
                    <div class="loan-option" data-value="personalloan">
                        <i class="fas fa-user"></i>
                        <span>Personal Loan</span>
                    </div>
                </div>
                <select name="selectloantype" id="selectloantype" class="form-control" required style="display: none;">
                    <option value="" disabled selected>Select Loan Type</option>
                    <option value="homeloan">Home Loan</option>
                    <option value="educationloan">Education Loan</option>
                    <option value="goldloan">Gold Loan</option>
                    <option value="personalloan">Personal Loan</option>
                </select>
            </div>

            <!-- Duration -->
            <div class="form-group">
                <label for="description"><i class="fas fa-calendar-alt"></i> Duration (Months)</label>
                <input type="number" 
                       id="description" 
                       name="description" 
                       class="form-control" 
                       placeholder="Enter loan duration in months (e.g., 36)" 
                       required
                       min="6"
                       max="360">
                <div class="duration-hint" style="font-size: 0.85rem; color: var(--text-light); margin-top: 5px;">
                    6 months minimum, 30 years maximum (360 months)
                </div>
            </div>

            <!-- Loan Information -->
            <div class="loan-info">
                <h4><i class="fas fa-info-circle"></i> Loan Details</h4>
                <ul>
                    <li><i class="fas fa-check"></i> Home Loan: Interest rate starts from 8.5%</li>
                    <li><i class="fas fa-check"></i> Education Loan: Interest rate starts from 7.5%</li>
                    <li><i class="fas fa-check"></i> Gold Loan: Interest rate starts from 9%</li>
                    <li><i class="fas fa-check"></i> Processing time: 3-7 working days</li>
                </ul>
            </div>

            <!-- Submit Button -->
            <button type="submit" class="submit-btn">
                <i class="fas fa-paper-plane"></i> Submit Loan Request
            </button>
        </form>

        <!-- Navigation Links -->
        <div class="nav-links">
            <a href="viewloan" class="nav-link">
                <i class="fas fa-eye"></i> View My Loans
            </a>
            <a href="Dashboard.jsp" class="nav-link">
                <i class="fas fa-tachometer-alt"></i> Dashboard
            </a>
            <a href="ProfileView" class="nav-link">
                <i class="fas fa-user"></i> My Profile
            </a>
        </div>
    </div>
</div>

<!-- JavaScript for Enhanced Functionality -->
<script>
    // Loan Type Selection
    const loanOptions = document.querySelectorAll('.loan-option');
    const loanTypeSelect = document.getElementById('selectloantype');
    
    loanOptions.forEach(option => {
        option.addEventListener('click', function() {
            // Remove selected class from all options
            loanOptions.forEach(opt => opt.classList.remove('selected'));
            
            // Add selected class to clicked option
            this.classList.add('selected');
            
            // Update hidden select value
            const value = this.getAttribute('data-value');
            loanTypeSelect.value = value;
            
            // Validate the select
            loanTypeSelect.setCustomValidity('');
        });
    });
    
    // Form Validation
    const loanForm = document.getElementById('loanForm');
    const loanAmount = document.getElementById('loanamount');
    const loanDuration = document.getElementById('description');
    
    loanForm.addEventListener('submit', function(event) {
        let isValid = true;
        
        // Validate loan amount
        if (loanAmount.value < 1000) {
            loanAmount.setCustomValidity('Minimum loan amount is ₹1,000');
            isValid = false;
        } else if (loanAmount.value > 10000000) {
            loanAmount.setCustomValidity('Maximum loan amount is ₹1,00,00,000');
            isValid = false;
        } else {
            loanAmount.setCustomValidity('');
        }
        
        // Validate loan duration
        if (loanDuration.value < 6) {
            loanDuration.setCustomValidity('Minimum loan duration is 6 months');
            isValid = false;
        } else if (loanDuration.value > 360) {
            loanDuration.setCustomValidity('Maximum loan duration is 360 months (30 years)');
            isValid = false;
        } else {
            loanDuration.setCustomValidity('');
        }
        
        // Validate loan type
        if (!loanTypeSelect.value) {
            loanTypeSelect.setCustomValidity('Please select a loan type');
            isValid = false;
            // Highlight loan type options
            loanOptions.forEach(opt => opt.style.borderColor = 'var(--danger)');
        } else {
            loanTypeSelect.setCustomValidity('');
            loanOptions.forEach(opt => opt.style.borderColor = '');
        }
        
        if (!isValid) {
            event.preventDefault();
            // Show validation messages
            loanAmount.reportValidity();
            loanDuration.reportValidity();
            loanTypeSelect.reportValidity();
        }
    });
    
    // Real-time validation feedback
    loanAmount.addEventListener('input', function() {
        const value = parseInt(this.value);
        if (value < 1000) {
            this.style.borderColor = 'var(--danger)';
        } else if (value > 10000000) {
            this.style.borderColor = 'var(--warning)';
        } else {
            this.style.borderColor = '';
        }
    });
    
    loanDuration.addEventListener('input', function() {
        const value = parseInt(this.value);
        if (value < 6 || value > 360) {
            this.style.borderColor = 'var(--danger)';
        } else {
            this.style.borderColor = '';
        }
    });
    
    // Initialize first loan option as selected if none selected
    document.addEventListener('DOMContentLoaded', function() {
        if (!loanTypeSelect.value && loanOptions.length > 0) {
            loanOptions[0].click();
        }
    });
</script>

</body>
</html>