<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gramin Bank - Secure Banking</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #003b95;
            --primary-dark: #002d70;
            --primary-light: #2a5cb6;
            --secondary: #eef3fa;
            --accent: #ff6b35;
            --text-dark: #333333;
            --text-light: #666666;
            --white: #ffffff;
            --shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            --radius: 12px;
            --transition: all 0.3s ease;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
        }

        body {
            background: linear-gradient(135deg, #f0f4f9 0%, #e6edf7 100%);
            color: var(--text-dark);
            line-height: 1.6;
            min-height: 100vh;
            overflow-x: hidden;
        }

        /* NAVBAR */
        .navbar {
            height: 70px;
            background: var(--primary);
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 5%;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .logo-icon {
            font-size: 24px;
            color: var(--white);
            background: var(--primary-light);
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .navbar h1 {
            color: var(--white);
            font-size: 26px;
            font-weight: 700;
            letter-spacing: 0.5px;
        }

        .nav-links {
            display: flex;
            gap: 20px;
        }

        .nav-links a {
            color: var(--white);
            text-decoration: none;
            font-weight: 500;
            padding: 8px 16px;
            border-radius: 50px;
            transition: var(--transition);
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .nav-links a:hover {
            background: rgba(255, 255, 255, 0.15);
            transform: translateY(-2px);
        }

        .nav-links .register-btn {
            background: var(--accent);
            padding: 8px 20px;
        }

        .nav-links .register-btn:hover {
            background: #e55a2b;
        }

        .mobile-menu-btn {
            display: none;
            background: none;
            border: none;
            color: white;
            font-size: 24px;
            cursor: pointer;
        }

        /* MAIN LAYOUT */
        .wrapper {
            display: grid;
            grid-template-columns: 1fr 1fr;
            min-height: calc(100vh - 70px);
        }

        /* LEFT PANEL - HERO */
        .left-panel {
            position: relative;
            overflow: hidden;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .hero-image {
            width: 100%;
            height: 100%;
            object-fit: cover;
            filter: brightness(0.9);
        }

        .hero-overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(to right, rgba(0, 59, 149, 0.85), rgba(0, 59, 149, 0.6));
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 0 10%;
            color: var(--white);
        }

        .hero-title {
            font-size: 42px;
            font-weight: 800;
            line-height: 1.2;
            margin-bottom: 20px;
        }

        .hero-subtitle {
            font-size: 18px;
            margin-bottom: 30px;
            opacity: 0.9;
            max-width: 500px;
        }

        .features {
            display: flex;
            flex-wrap: wrap;
            gap: 25px;
            margin-top: 30px;
        }

        .feature-item {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .feature-icon {
            background: rgba(255, 255, 255, 0.2);
            width: 45px;
            height: 45px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
        }

        /* RIGHT PANEL - LOGIN */
        .right-panel {
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px;
            background: var(--secondary);
        }

        .login-container {
            width: 100%;
            max-width: 450px;
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            overflow: hidden;
            transition: var(--transition);
        }

        .login-container:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12);
        }

        .login-header {
            background: var(--primary);
            color: var(--white);
            padding: 30px;
            text-align: center;
        }

        .login-header h2 {
            font-size: 28px;
            margin-bottom: 8px;
        }

        .login-header p {
            opacity: 0.9;
            font-size: 15px;
        }

        .login-body {
            padding: 35px 30px;
        }

        .input-group {
            margin-bottom: 22px;
            position: relative;
        }

        .input-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: var(--text-dark);
            font-size: 15px;
        }

        .input-icon {
            position: absolute;
            left: 15px;
            top: 40px;
            color: var(--primary);
            font-size: 18px;
        }

        .input-group input {
            width: 100%;
            padding: 15px 15px 15px 45px;
            border: 2px solid #e1e8f0;
            border-radius: 8px;
            font-size: 16px;
            transition: var(--transition);
            background: #f9fbfd;
        }

        .input-group input:focus {
            outline: none;
            border-color: var(--primary-light);
            background: var(--white);
            box-shadow: 0 0 0 3px rgba(0, 59, 149, 0.1);
        }

        .remember-forgot {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin: 20px 0 30px;
        }

        .remember {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 15px;
        }

        .forgot-password {
            color: var(--primary);
            text-decoration: none;
            font-weight: 500;
            font-size: 15px;
            transition: var(--transition);
        }

        .forgot-password:hover {
            color: var(--accent);
            text-decoration: underline;
        }

        .login-btn {
            width: 100%;
            padding: 16px;
            background: var(--primary);
            color: var(--white);
            border: none;
            border-radius: 8px;
            font-size: 17px;
            font-weight: 600;
            cursor: pointer;
            transition: var(--transition);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .login-btn:hover {
            background: var(--primary-dark);
            transform: translateY(-2px);
            box-shadow: 0 5px 12px rgba(0, 59, 149, 0.2);
        }

        .login-footer {
            text-align: center;
            margin-top: 30px;
            padding-top: 25px;
            border-top: 1px solid #e1e8f0;
            color: var(--text-light);
        }

        .register-link {
            color: var(--primary);
            font-weight: 600;
            text-decoration: none;
            margin-left: 5px;
            transition: var(--transition);
        }

        .register-link:hover {
            color: var(--accent);
            text-decoration: underline;
        }

        .error-message {
            background: #ffeaea;
            color: #d32f2f;
            padding: 12px 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 15px;
            display: flex;
            align-items: center;
            gap: 10px;
            border-left: 4px solid #d32f2f;
        }

        /* RESPONSIVE DESIGN */
        /* Tablet */
        @media (max-width: 1024px) {
            .wrapper {
                grid-template-columns: 1fr;
            }
            
            .left-panel {
                min-height: 400px;
            }
            
            .hero-title {
                font-size: 36px;
            }
            
            .right-panel {
                padding: 30px;
            }
            
            .nav-links a span {
                display: none;
            }
            
            .nav-links a {
                padding: 10px;
                font-size: 18px;
            }
        }

        /* Mobile Landscape */
        @media (max-width: 768px) {
            .navbar {
                padding: 0 20px;
                height: 65px;
            }
            
            .nav-links {
                display: none;
            }
            
            .mobile-menu-btn {
                display: block;
            }
            
            .mobile-menu {
                position: fixed;
                top: 65px;
                left: 0;
                width: 100%;
                background: var(--primary-dark);
                padding: 20px;
                display: flex;
                flex-direction: column;
                gap: 15px;
                transform: translateY(-100%);
                transition: transform 0.3s ease;
                z-index: 999;
                box-shadow: 0 5px 10px rgba(0,0,0,0.1);
            }
            
            .mobile-menu.active {
                transform: translateY(0);
            }
            
            .mobile-menu a {
                color: white;
                text-decoration: none;
                padding: 12px 20px;
                border-radius: 8px;
                display: flex;
                align-items: center;
                gap: 10px;
                font-weight: 500;
                transition: background 0.3s;
            }
            
            .mobile-menu a:hover {
                background: rgba(255, 255, 255, 0.1);
            }
            
            .hero-title {
                font-size: 30px;
            }
            
            .hero-subtitle {
                font-size: 16px;
            }
            
            .features {
                gap: 15px;
            }
            
            .feature-item {
                font-size: 14px;
            }
            
            .feature-icon {
                width: 40px;
                height: 40px;
                font-size: 16px;
            }
            
            .login-container {
                max-width: 100%;
            }
        }

        /* Mobile Portrait */
        @media (max-width: 480px) {
            .navbar h1 {
                font-size: 22px;
            }
            
            .logo-icon {
                width: 35px;
                height: 35px;
                font-size: 20px;
            }
            
            .left-panel {
                min-height: 350px;
            }
            
            .hero-overlay {
                padding: 0 20px;
            }
            
            .hero-title {
                font-size: 26px;
            }
            
            .hero-subtitle {
                font-size: 15px;
                margin-bottom: 20px;
            }
            
            .features {
                flex-direction: column;
                gap: 15px;
            }
            
            .right-panel {
                padding: 20px;
            }
            
            .login-header {
                padding: 25px 20px;
            }
            
            .login-header h2 {
                font-size: 24px;
            }
            
            .login-body {
                padding: 25px 20px;
            }
            
            .input-group input {
                padding: 14px 14px 14px 40px;
                font-size: 15px;
            }
            
            .remember-forgot {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
        }

        /* Extra Small Devices */
        @media (max-width: 360px) {
            .navbar {
                padding: 0 15px;
            }
            
            .hero-title {
                font-size: 22px;
            }
            
            .feature-item {
                font-size: 13px;
            }
            
            .login-header h2 {
                font-size: 22px;
            }
        }
    </style>
</head>
<body>
    <!-- NAVBAR -->
    <nav class="navbar">
        <div class="logo">
            <div class="logo-icon">
                <i class="fas fa-university"></i>
            </div>
            <h1>Gramin Bank</h1>
        </div>
        
        <div class="nav-links">
            <a href="#"><i class="fas fa-home"></i> <span>Home</span></a>
            <a href="#"><i class="fas fa-concierge-bell"></i> <span>Services</span></a>
            <a href="#"><i class="fas fa-headset"></i> <span>Support</span></a>
            <a href="Register.html" class="register-btn"><i class="fas fa-user-plus"></i> <span>Register</span></a>
        </div>
        
        <button class="mobile-menu-btn" id="mobileMenuBtn">
            <i class="fas fa-bars"></i>
        </button>
    </nav>

    <!-- MOBILE MENU (Hidden by default) -->
    <div class="mobile-menu" id="mobileMenu">
        <a href="#"><i class="fas fa-home"></i> Home</a>
        <a href="#"><i class="fas fa-concierge-bell"></i> Services</a>
        <a href="#"><i class="fas fa-headset"></i> Support</a>
        <a href="Register.html"><i class="fas fa-user-plus"></i> Register</a>
    </div>

    <!-- MAIN SPLIT UI -->
    <div class="wrapper">
        <!-- LEFT SIDE HERO -->
        <div class="left-panel">
            <img src="https://images.pexels.com/photos/4386374/pexels-photo-4386374.jpeg" alt="Modern Banking" class="hero-image">
            <div class="hero-overlay">
                <h1 class="hero-title">Smart, Secure & Fast Banking</h1>
                <p class="hero-subtitle">Trusted by millions of customers worldwide. Experience next-generation digital banking with top-tier security and innovative features.</p>
                
                <div class="features">
                    <div class="feature-item">
                        <div class="feature-icon">
                            <i class="fas fa-shield-alt"></i>
                        </div>
                        <div>
                            <strong>Bank-Level Security</strong>
                            <div style="font-size: 14px; opacity: 0.9;">256-bit encryption</div>
                        </div>
                    </div>
                    
                    <div class="feature-item">
                        <div class="feature-icon">
                            <i class="fas fa-bolt"></i>
                        </div>
                        <div>
                            <strong>Instant Transfers</strong>
                            <div style="font-size: 14px; opacity: 0.9;">24/7 real-time processing</div>
                        </div>
                    </div>
                    
                    <div class="feature-item">
                        <div class="feature-icon">
                            <i class="fas fa-handshake"></i>
                        </div>
                        <div>
                            <strong>Trusted Partner</strong>
                            <div style="font-size: 14px; opacity: 0.9;">Serving communities for 50+ years</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- RIGHT SIDE LOGIN -->
        <div class="right-panel">
            <div class="login-container">
                <div class="login-header">
                    <h2>Welcome Back</h2>
                    <p>Secure Internet Banking Access</p>
                </div>
                
                <div class="login-body">
                    <!-- Error message placeholder for JSP -->
                    <div class="error-message" id="errorMessage" style="display: none;">
                        <i class="fas fa-exclamation-circle"></i>
                        <span id="errorText"></span>
                    </div>
                    
                    <form action="login" method="post" id="loginForm">
                        <div class="input-group">
                            <label for="username"><i class="far fa-user"></i> Username</label>
                            <div class="input-icon">
                                <i class="fas fa-user"></i>
                            </div>
                            <input type="text" id="username" name="username" placeholder="Enter your username" required>
                        </div>
                        
                        <div class="input-group">
                            <label for="password"><i class="far fa-key"></i> Password</label>
                            <div class="input-icon">
                                <i class="fas fa-lock"></i>
                            </div>
                            <input type="password" id="password" name="userpassword" placeholder="Enter your password" required>
                        </div>
                        
                        <div class="remember-forgot">
                            <label class="remember">
                                <input type="checkbox" name="remember" value="yes">
                                <span>Remember me</span>
                            </label>
                            <a href="forgetpassword.jsp" class="forgot-password">Forgot Password?</a>
                        </div>
                        
                        <button type="submit" class="login-btn">
                            <i class="fas fa-sign-in-alt"></i> Login to Your Account
                        </button>
                    </form>
                    
                    <div class="login-footer">
                        <p>New to Gramin Bank? 
                            <a href="Register.html" class="register-link">Create an Account</a>
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Mobile menu toggle
        const mobileMenuBtn = document.getElementById('mobileMenuBtn');
        const mobileMenu = document.getElementById('mobileMenu');
        
        mobileMenuBtn.addEventListener('click', () => {
            mobileMenu.classList.toggle('active');
            // Change icon based on state
            const icon = mobileMenuBtn.querySelector('i');
            if (mobileMenu.classList.contains('active')) {
                icon.classList.remove('fa-bars');
                icon.classList.add('fa-times');
            } else {
                icon.classList.remove('fa-times');
                icon.classList.add('fa-bars');
            }
        });
        
        // Close mobile menu when clicking outside
        document.addEventListener('click', (e) => {
            if (!mobileMenu.contains(e.target) && !mobileMenuBtn.contains(e.target)) {
                mobileMenu.classList.remove('active');
                const icon = mobileMenuBtn.querySelector('i');
                icon.classList.remove('fa-times');
                icon.classList.add('fa-bars');
            }
        });
        
        // Form validation
        const loginForm = document.getElementById('loginForm');
        const errorMessage = document.getElementById('errorMessage');
        const errorText = document.getElementById('errorText');
        
        // Simulate JSP error message (in a real JSP environment, this would be server-side)
        // This simulates if there was an error message from the server
        const urlParams = new URLSearchParams(window.location.search);
        const errorParam = urlParams.get('error');
        
        if (errorParam) {
            errorText.textContent = decodeURIComponent(errorParam);
            errorMessage.style.display = 'flex';
        }
        
        loginForm.addEventListener('submit', (e) => {
            const username = document.getElementById('username').value;
            const password = document.getElementById('password').value;
            
            // Basic client-side validation
            if (username.trim() === '' || password.trim() === '') {
                e.preventDefault();
                errorText.textContent = 'Please fill in both username and password fields.';
                errorMessage.style.display = 'flex';
                return false;
            }
            
            // Simulate login process
            console.log('Logging in with:', {username, password});
        });
        
        // Add focus effects to inputs
        const inputs = document.querySelectorAll('input');
        inputs.forEach(input => {
            input.addEventListener('focus', function() {
                this.parentElement.classList.add('focused');
            });
            
            input.addEventListener('blur', function() {
                this.parentElement.classList.remove('focused');
            });
        });
    </script>
</body>
</html>