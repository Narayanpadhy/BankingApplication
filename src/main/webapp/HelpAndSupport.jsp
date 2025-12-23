<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Help & Support</title>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">

<style>
    body {
        font-family: 'Inter', sans-serif;
        background: #f4f6f8;
        margin: 0;
        padding: 0;
    }

    .container {
        max-width: 700px;
        background: white;
        margin: 50px auto;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }

    h1 {
        text-align: center;
        color: #333;
    }

    .section {
        margin-top: 20px;
        padding: 15px;
        background: #fafafa;
        border-left: 4px solid #0073e6;
        border-radius: 8px;
    }

    .section h3 {
        margin-bottom: 8px;
        color: #0073e6;
    }

    a.button {
        display: inline-block;
        margin-top: 25px;
        padding: 10px 20px;
        background: #0073e6;
        color: white;
        border-radius: 6px;
        text-decoration: none;
        font-weight: 600;
    }

    a.button:hover {
        background: #005fc4;
    }
</style>
</head>
<body>

<div class="container">
    <h1>Help & Support</h1>

    <div class="section">
        <h3>🔑 Forgot Password</h3>
        <p>If you forgot your password, use the “Forgot Password” option on the Login page to reset it.</p>
    </div>

    <div class="section">
        <h3>📞 Contact Support</h3>
        <p>Email: <b>support@yourapp.com</b><br>
           Phone: <b>+91 9876543210</b></p>
    </div>

    <div class="section">
        <h3>🧑‍💻 Account Issues</h3>
        <p>If your profile is not updating or session logs out unexpectedly, please clear your browser cache and try again.</p>
    </div>

    <div class="section">
        <h3>💬 FAQ</h3>
        <p><b>Q:</b> Why am I getting logged out?<br>
           <b>A:</b> Your session may have expired. Login again to continue.</p>

        <p><b>Q:</b> Profile shows <i>null</i>?<br>
           <b>A:</b> It means data wasn’t passed properly. Try updating again.</p>
    </div>

    <center>
        <a class="button" href="Dashboard">Go to Dashboard</a>
    </center>
</div>

</body>
</html>
