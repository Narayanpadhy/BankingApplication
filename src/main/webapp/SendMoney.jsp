<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Send Money - Gramin Bank</title>

<!-- Font Awesome Icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
    /* ======= GLOBAL RESET & BASE STYLES ======= */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }
    
    :root {
        --primary-color: #667eea;
        --primary-dark: #764ba2;
        --secondary-color: #4CAF50;
        --danger-color: #d63031;
        --warning-color: #f39c12;
        --text-dark: #333;
        --text-light: #666;
        --border-color: #e1e1e1;
        --background-light: #f8f9fa;
        --shadow-light: rgba(0, 0, 0, 0.1);
        --shadow-medium: rgba(0, 0, 0, 0.2);
        --border-radius: 12px;
        --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
    }
    
    body {
        font-family: 'Segoe UI', 'Roboto', Arial, sans-serif;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 20px;
        color: var(--text-dark);
        background-image: 
            radial-gradient(circle at 20% 30%, rgba(255, 255, 255, 0.1) 0%, transparent 20%),
            radial-gradient(circle at 80% 70%, rgba(255, 255, 255, 0.1) 0%, transparent 20%);
    }
    
    /* ======= MAIN CONTAINER ======= */
    .container {
        background: white;
        padding: 40px;
        border-radius: var(--border-radius);
        box-shadow: 0 15px 40px var(--shadow-medium);
        width: 100%;
        max-width: 500px;
        animation: fadeInUp 0.6s ease-out;
        position: relative;
        overflow: hidden;
        border: 1px solid rgba(255, 255, 255, 0.2);
    }
    
    /* Decorative border top */
    .container::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        height: 4px;
        background: linear-gradient(90deg, var(--primary-color), var(--primary-dark));
        z-index: 1;
    }
    
    @keyframes fadeInUp {
        from { 
            opacity: 0; 
            transform: translateY(30px) scale(0.95); 
        }
        to { 
            opacity: 1; 
            transform: translateY(0) scale(1); 
        }
    }
    
    /* ======= HEADER ======= */
    .header {
        text-align: center;
        margin-bottom: 35px;
        position: relative;
    }
    
    .header-icon {
        width: 70px;
        height: 70px;
        background: linear-gradient(135deg, var(--primary-color), var(--primary-dark));
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 20px;
        color: white;
        font-size: 28px;
        box-shadow: 0 8px 20px rgba(102, 126, 234, 0.3);
        animation: pulse 2s infinite ease-in-out;
    }
    
    @keyframes pulse {
        0%, 100% { transform: scale(1); }
        50% { transform: scale(1.05); }
    }
    
    h2 {
        color: var(--text-dark);
        margin-bottom: 8px;
        font-size: 28px;
        font-weight: 700;
    }
    
    .subtitle {
        color: var(--text-light);
        font-size: 14px;
        margin-bottom: 10px;
    }
    
    /* ======= MESSAGE STYLES ======= */
    .message {
        padding: 18px 20px;
        margin-bottom: 25px;
        border-radius: 10px;
        text-align: center;
        font-weight: 600;
        animation: slideIn 0.5s ease;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 12px;
        border: 2px solid transparent;
    }
    
    @keyframes slideIn {
        from { 
            opacity: 0; 
            transform: translateX(-30px); 
        }
        to { 
            opacity: 1; 
            transform: translateX(0); 
        }
    }
    
    .error {
        background: linear-gradient(135deg, #ffe6e6, #ffcccc);
        color: var(--danger-color);
        border-color: rgba(214, 48, 49, 0.2);
    }
    
    .success {
        background: linear-gradient(135deg, #e6ffe6, #ccffcc);
        color: var(--secondary-color);
        border-color: rgba(0, 184, 148, 0.2);
    }
    
    .message i {
        font-size: 20px;
    }
    
    /* ======= FORM STYLES ======= */
    .form-group {
        margin-bottom: 25px;
        position: relative;
    }
    
    .form-group label {
        display: flex;
        align-items: center;
        gap: 8px;
        margin-bottom: 10px;
        font-weight: 600;
        color: var(--text-dark);
        font-size: 15px;
    }
    
    .form-group label i {
        color: var(--primary-color);
        width: 20px;
    }
    
    .input-with-icon {
        position: relative;
    }
    
    .input-with-icon i {
        position: absolute;
        left: 15px;
        top: 50%;
        transform: translateY(-50%);
        color: var(--text-light);
        font-size: 18px;
        pointer-events: none;
    }
    
    input[type="text"],
    input[type="number"] {
        width: 100%;
        padding: 16px 16px 16px 45px;
        border: 2px solid var(--border-color);
        border-radius: 10px;
        font-size: 16px;
        transition: var(--transition);
        background: var(--background-light);
        color: var(--text-dark);
    }
    
    input[type="text"]:focus,
    input[type="number"]:focus {
        border-color: var(--primary-color);
        outline: none;
        box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.15);
        background: white;
    }
    
    /* Amount input styling */
    .amount-container {
        position: relative;
    }
    
    .currency-symbol {
        position: absolute;
        left: 45px;
        top: 50%;
        transform: translateY(-50%);
        font-weight: bold;
        color: var(--text-dark);
        font-size: 16px;
        pointer-events: none;
        z-index: 2;
    }
    
    #sendingmoney {
        padding-left: 60px;
    }
    
    /* Remove number input arrows */
    input[type="number"]::-webkit-inner-spin-button,
    input[type="number"]::-webkit-outer-spin-button {
        -webkit-appearance: none;
        margin: 0;
    }
    
    input[type="number"] {
        -moz-appearance: textfield;
    }
    
    /* ======= BUTTON STYLES ======= */
    .btn {
        width: 100%;
        padding: 18px;
        background: linear-gradient(135deg, var(--primary-color) 0%, var(--primary-dark) 100%);
        color: white;
        border: none;
        border-radius: 10px;
        font-size: 17px;
        font-weight: 700;
        cursor: pointer;
        transition: var(--transition);
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
        margin-top: 10px;
        position: relative;
        overflow: hidden;
    }
    
    .btn::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
        transition: left 0.7s ease;
    }
    
    .btn:hover {
        transform: translateY(-3px);
        box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
    }
    
    .btn:hover::before {
        left: 100%;
    }
    
    /* ======= BACK LINK ======= */
    .back-link {
        display: block;
        text-align: center;
        margin-top: 25px;
        color: var(--primary-color);
        text-decoration: none;
        font-weight: 600;
        padding: 12px;
        border-radius: 8px;
        transition: var(--transition);
        border: 2px solid transparent;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
    }
    
    .back-link:hover {
        color: var(--primary-dark);
        background: rgba(102, 126, 234, 0.1);
        border-color: rgba(102, 126, 234, 0.2);
        text-decoration: none;
    }
    
    /* ======= ADDITIONAL FEATURES ======= */
    .info-box {
        background: rgba(102, 126, 234, 0.08);
        border-left: 4px solid var(--primary-color);
        padding: 15px;
        border-radius: 8px;
        margin-bottom: 25px;
        font-size: 14px;
        color: var(--text-light);
        display: flex;
        align-items: flex-start;
        gap: 10px;
    }
    
    .info-box i {
        color: var(--primary-color);
        margin-top: 2px;
    }
    
    .form-footer {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-top: 20px;
        font-size: 14px;
        color: var(--text-light);
    }
    
    .secure-badge {
        display: flex;
        align-items: center;
        gap: 6px;
        color: var(--secondary-color);
        font-weight: 600;
    }
    
    /* ======= RESPONSIVE DESIGN ======= */
    
    /* Tablets and Small Laptops */
    @media (max-width: 768px) {
        .container {
            padding: 30px 25px;
            margin: 10px;
        }
        
        h2 {
            font-size: 26px;
        }
        
        .header-icon {
            width: 65px;
            height: 65px;
            font-size: 26px;
        }
        
        input[type="text"],
        input[type="number"] {
            padding: 14px 14px 14px 45px;
            font-size: 16px;
        }
        
        .btn {
            padding: 16px;
            font-size: 16px;
        }
    }
    
    /* Mobile Devices */
    @media (max-width: 576px) {
        body {
            padding: 15px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        
        .container {
            padding: 25px 20px;
            border-radius: 10px;
        }
        
        h2 {
            font-size: 24px;
            margin-bottom: 6px;
        }
        
        .header-icon {
            width: 60px;
            height: 60px;
            font-size: 24px;
            margin-bottom: 15px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .message {
            padding: 15px;
            font-size: 14px;
        }
        
        input[type="text"],
        input[type="number"] {
            padding: 14px 14px 14px 45px;
            font-size: 16px;
        }
        
        .currency-symbol {
            left: 45px;
            font-size: 16px;
        }
        
        .btn {
            padding: 16px;
            font-size: 16px;
        }
        
        .back-link {
            padding: 10px;
            font-size: 15px;
        }
        
        .form-footer {
            flex-direction: column;
            gap: 10px;
            align-items: flex-start;
        }
    }
    
    /* Small Mobile Devices */
    @media (max-width: 480px) {
        body {
            padding: 12px;
        }
        
        .container {
            padding: 22px 18px;
        }
        
        h2 {
            font-size: 22px;
        }
        
        .header-icon {
            width: 55px;
            height: 55px;
            font-size: 22px;
        }
        
        input[type="text"],
        input[type="number"] {
            padding: 13px 13px 13px 42px;
            font-size: 15px;
        }
        
        .input-with-icon i {
            left: 13px;
            font-size: 16px;
        }
        
        .currency-symbol {
            left: 42px;
            font-size: 15px;
        }
        
        #sendingmoney {
            padding-left: 55px;
        }
        
        .btn {
            padding: 15px;
            font-size: 15px;
        }
        
        .message {
            padding: 14px;
            font-size: 13px;
        }
    }
    
    /* Extra Small Devices */
    @media (max-width: 360px) {
        .container {
            padding: 20px 15px;
        }
        
        h2 {
            font-size: 20px;
        }
        
        .header-icon {
            width: 50px;
            height: 50px;
            font-size: 20px;
        }
        
        input[type="text"],
        input[type="number"] {
            padding: 12px 12px 12px 40px;
            font-size: 14px;
        }
        
        .input-with-icon i {
            left: 12px;
            font-size: 15px;
        }
        
        .currency-symbol {
            left: 40px;
            font-size: 14px;
        }
        
        .btn {
            padding: 14px;
            font-size: 14px;
        }
    }
    
    /* Landscape Mode */
    @media (max-height: 600px) and (orientation: landscape) {
        body {
            padding: 10px;
            align-items: flex-start;
        }
        
        .container {
            margin: 20px auto;
            max-width: 500px;
        }
        
        .header-icon {
            width: 50px;
            height: 50px;
            font-size: 20px;
            margin-bottom: 15px;
        }
        
        h2 {
            font-size: 22px;
            margin-bottom: 5px;
        }
    }
    
    /* Dark Mode Support */
    @media (prefers-color-scheme: dark) {
        :root {
            --text-dark: #ffffff;
            --text-light: #b0b0b0;
            --border-color: #444;
            --background-light: #2d2d2d;
        }
        
        .container {
            background: #1e1e1e;
            border-color: rgba(255, 255, 255, 0.1);
        }
        
        input[type="text"],
        input[type="number"] {
            background: #2d2d2d;
            color: #ffffff;
            border-color: #444;
        }
        
        input[type="text"]:focus,
        input[type="number"]:focus {
            background: #333;
        }
        
        .info-box {
            background: rgba(102, 126, 234, 0.15);
        }
        
        .back-link:hover {
            background: rgba(102, 126, 234, 0.2);
        }
    }
    
    /* Reduced Motion */
    @media (prefers-reduced-motion: reduce) {
        .container, .message, .header-icon,
        .btn, .btn::before {
            animation: none !important;
            transition: none !important;
        }
        
        .btn:hover {
            transform: none !important;
        }
    }
</style>
</head>
<body>
    <div class="container">
        <div class="header">
            <div class="header-icon">
                <i class="fas fa-paper-plane"></i>
            </div>
            <h2>Send Money</h2>
            <p class="subtitle">Quick and secure money transfer</p>
        </div>
        
        <%
            String errorMessage = (String) request.getAttribute("msg");
            String successMessage = (String) request.getAttribute("moneytransfer");
            
            if(errorMessage != null){
        %>
                <div class="message error">
                    <i class="fas fa-exclamation-circle"></i>
                    <%= errorMessage %>
                </div>
        <%
            } else if(successMessage != null){
        %>
                <div class="message success">
                    <i class="fas fa-check-circle"></i>
                    <%= successMessage %>
                </div>
        <%
            }
        %>
        
        <!-- Info Box -->
        <div class="info-box">
            <i class="fas fa-info-circle"></i>
            <span>You can send money using account number or registered mobile number</span>
        </div>
        
        <form action="sendmoney" method="post" id="sendMoneyForm">
            <div class="form-group">
                <label for="sendingmoneyaccount">
                    <i class="fas fa-user"></i>
                    Recipient Details
                </label>
                <div class="input-with-icon">
                    <i class="fas fa-address-card"></i>
                    <input type="text" 
                           id="sendingmoneyaccount" 
                           name="sendingmoneyaccount" 
                           placeholder="Enter account number or mobile number"
                           required
                           autocomplete="off">
                </div>
            </div>
            
            <div class="form-group">
                <label for="sendingmoney">
                    <i class="fas fa-rupee-sign"></i>
                    Amount
                </label>
                <div class="input-with-icon amount-container">
                    <i class="fas fa-money-bill-wave"></i>
                    <span class="currency-symbol">₹</span>
                    <input type="number" 
                           id="sendingmoney" 
                           name="sendingmoney" 
                           placeholder="0.00"
                           min="1"
                           step="0.01"
                           required
                           autocomplete="off">
                </div>
            </div>
            
            <div class="form-group">
                <label for="description">
                    <i class="fas fa-comment-alt"></i>
                    Description
                </label>
                <div class="input-with-icon">
                    <i class="fas fa-sticky-note"></i>
                    <input type="text" 
                           id="description" 
                           name="description" 
                           placeholder="Add a note (e.g., For dinner, Rent, etc.)"
                           required
                           autocomplete="off">
                </div>
            </div>
            
            <button type="submit" class="btn">
                <i class="fas fa-paper-plane"></i>
                Send Money Now
            </button>
        </form>
        
        <div class="form-footer">
            <div class="secure-badge">
                <i class="fas fa-lock"></i>
                <span>Secure & Encrypted</span>
            </div>
            <div class="timestamp">
                <i class="fas fa-clock"></i>
                <span>Instant Transfer</span>
            </div>
        </div>
        
        <a href="Dashboard" class="back-link">
            <i class="fas fa-arrow-left"></i>
            Back to Dashboard
        </a>
    </div>

    <script>
        // Form validation and enhancement
        document.addEventListener('DOMContentLoaded', function() {
            const form = document.getElementById('sendMoneyForm');
            const amountInput = document.getElementById('sendingmoney');
            
            // Format amount on blur
            amountInput.addEventListener('blur', function() {
                if (this.value && parseFloat(this.value) > 0) {
                    this.value = parseFloat(this.value).toFixed(2);
                }
            });
            
            // Prevent form submission if amount is too small
            form.addEventListener('submit', function(e) {
                const amount = parseFloat(amountInput.value);
                if (amount < 1) {
                    e.preventDefault();
                    alert('Minimum transfer amount is ₹1');
                    amountInput.focus();
                    return false;
                }
                
                // Add loading state
                const submitBtn = this.querySelector('button[type="submit"]');
                if (submitBtn) {
                    submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Processing...';
                    submitBtn.disabled = true;
                }
            });
            
            // Add input mask for account number (optional)
            const accountInput = document.getElementById('sendingmoneyaccount');
            accountInput.addEventListener('input', function() {
                this.value = this.value.replace(/[^0-9]/g, '');
            });
            
            // Add keyboard shortcuts
            document.addEventListener('keydown', function(e) {
                if (e.ctrlKey && e.key === 'Enter') {
                    form.submit();
                }
                
                if (e.key === 'Escape') {
                    window.location.href = 'Dashboard';
                }
            });
        });
    </script>
</body>
</html>