<%@page import="java.util.Iterator"%>
<%@page import="com.achyuta.txn_bean.TransactionBean"%>
<%@page import="java.util.ArrayList"%>
<%@ page import="com.achyuta.bean.UserBean" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    UserBean user = (UserBean)session.getAttribute("userdetails");
    if(user == null){
        response.sendRedirect("index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Dashboard - Gramin Bank</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>

<style>
/* ===== GLOBAL RESET & VARIABLES ===== */
:root {
    --primary: #0d47a1;
    --primary-light: #1565c0;
    --primary-dark: #0a3a8a;
    --secondary: #1976d2;
    --accent: #2196f3;
    --success: #1a892f;
    --warning: #ff9800;
    --danger: #f44336;
    --light-bg: #f5f7fa;
    --card-bg: #ffffff;
    --text-dark: #2c3e50;
    --text-light: #546e7a;
    --border: #e0e0e0;
    --shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
    --shadow-hover: 0 8px 24px rgba(0, 0, 0, 0.15);
    --radius: 12px;
    --radius-lg: 16px;
    --transition: all 0.3s ease;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: "Inter", sans-serif;
    background: var(--light-bg);
    color: var(--text-dark);
    line-height: 1.5;
    min-height: 100vh;
    padding-bottom: 40px;
}

/* ===== NAVBAR ===== */
nav {
    background: var(--primary);
    padding: 16px 24px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    color: white;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
    position: sticky;
    top: 0;
    z-index: 1000;
    flex-wrap: wrap;
}

nav h2 {
    margin: 0;
    font-size: 22px;
    font-weight: 700;
    display: flex;
    align-items: center;
    gap: 10px;
}

nav h2 i {
    font-size: 24px;
}

.nav-links {
    display: flex;
    flex-wrap: wrap;
    gap: 10px;
    align-items: center;
}

.nav-links a {
    text-decoration: none;
    color: white;
    padding: 10px 18px;
    border-radius: 8px;
    background: var(--primary-light);
    font-size: 14px;
    font-weight: 500;
    transition: var(--transition);
    display: flex;
    align-items: center;
    gap: 6px;
    white-space: nowrap;
}

.nav-links a:hover {
    background: var(--secondary);
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.25);
}

.nav-links a i {
    font-size: 16px;
}

/* ===== WELCOME CARD ===== */
.welcome-card {
    width: 92%;
    max-width: 1200px;
    margin: 30px auto;
    padding: 28px;
    background: linear-gradient(135deg, var(--card-bg) 0%, #e3f2fd 100%);
    border-radius: var(--radius-lg);
    box-shadow: var(--shadow);
    border-left: 6px solid var(--primary);
    animation: fadeIn 0.6s ease-out;
    position: relative;
    overflow: hidden;
}

.welcome-card::before {
    content: "";
    position: absolute;
    top: 0;
    right: 0;
    width: 120px;
    height: 120px;
    background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" fill="%230d47a1" opacity="0.05"><path d="M50,0 C77.614,0 100,22.386 100,50 C100,77.614 77.614,100 50,100 C22.386,100 0,77.614 0,50 C0,22.386 22.386,0 50,0 Z M50,10 C27.909,10 10,27.909 10,50 C10,72.091 27.909,90 50,90 C72.091,90 90,72.091 90,50 C90,27.909 72.091,10 50,10 Z"></path></svg>');
    background-size: contain;
}

@keyframes fadeIn {
    from {
        opacity: 0;
        transform: translateY(20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.welcome-card h3 {
    font-size: 22px;
    color: var(--primary);
    margin-bottom: 15px;
    display: flex;
    align-items: center;
    gap: 10px;
}

.welcome-card h3 i {
    color: var(--accent);
}

.welcome-details {
    font-size: 16px;
    line-height: 1.7;
    color: var(--text-dark);
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 15px;
}

.welcome-details div {
    padding: 12px 16px;
    background: rgba(255, 255, 255, 0.8);
    border-radius: 10px;
    border: 1px solid var(--border);
}

.welcome-details b {
    color: var(--primary-dark);
    font-weight: 600;
}

.balance-green {
    color: var(--success);
    font-weight: 700;
    font-size: 22px;
    display: inline-block;
    padding: 4px 12px;
    background: rgba(26, 137, 47, 0.1);
    border-radius: 8px;
    margin-top: 5px;
}

/* ===== ACTION CARDS ===== */
.action-container {
    width: 92%;
    max-width: 1200px;
    margin: 30px auto;
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 22px;
}

.action-card {
    background: var(--card-bg);
    padding: 28px 20px;
    border-radius: var(--radius-lg);
    text-align: center;
    color: var(--primary);
    font-size: 17px;
    font-weight: 600;
    box-shadow: var(--shadow);
    transition: var(--transition);
    cursor: pointer;
    text-decoration: none;
    border: 1px solid var(--border);
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    min-height: 140px;
}

.action-card:hover {
    transform: translateY(-8px);
    background: linear-gradient(135deg, #e3f2fd, #f0f8ff);
    box-shadow: var(--shadow-hover);
    color: var(--primary-dark);
    border-color: var(--accent);
}

.action-card i {
    font-size: 36px;
    margin-bottom: 15px;
    color: var(--primary-light);
    transition: var(--transition);
}

.action-card:hover i {
    color: var(--accent);
    transform: scale(1.1);
}

.action-card div {
    margin-top: 8px;
}

/* ===== TRANSACTION SECTION ===== */
.transaction-section {
    width: 92%;
    max-width: 1200px;
    margin: 40px auto 30px;
    background: var(--card-bg);
    border-radius: var(--radius-lg);
    box-shadow: var(--shadow);
    overflow: hidden;
    padding: 25px;
}

.transaction-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 25px;
    flex-wrap: wrap;
    gap: 15px;
}

.transaction-header h3 {
    font-size: 20px;
    color: var(--primary);
    display: flex;
    align-items: center;
    gap: 10px;
}

.transaction-header h3 i {
    color: var(--accent);
}

.view-all-link {
    color: var(--primary);
    text-decoration: none;
    font-weight: 500;
    padding: 8px 16px;
    border-radius: 8px;
    background: rgba(13, 71, 161, 0.1);
    transition: var(--transition);
    display: flex;
    align-items: center;
    gap: 8px;
}

.view-all-link:hover {
    background: rgba(13, 71, 161, 0.2);
}

/* ===== TRANSACTION TABLE ===== */
.table-container {
    overflow-x: auto;
    border-radius: 10px;
    border: 1px solid var(--border);
}

table {
    width: 100%;
    border-collapse: collapse;
    background: var(--card-bg);
    min-width: 800px;
}

table th {
    background: linear-gradient(to right, var(--primary), var(--primary-light));
    color: white;
    font-weight: 600;
    padding: 16px 14px;
    text-align: left;
    font-size: 15px;
    position: sticky;
    top: 0;
}

table th:first-child {
    border-radius: 10px 0 0 0;
}

table th:last-child {
    border-radius: 0 10px 0 0;
}

table td {
    padding: 14px;
    border-bottom: 1px solid var(--border);
    color: var(--text-dark);
    font-size: 14px;
}

table tr {
    transition: var(--transition);
}

table tr:not(:first-child):hover {
    background: rgba(33, 150, 243, 0.05);
}

table tr:nth-child(even) {
    background: #f9fafc;
}

.status-success {
    color: var(--success);
    font-weight: 600;
    background: rgba(26, 137, 47, 0.1);
    padding: 4px 10px;
    border-radius: 20px;
    display: inline-block;
}

.status-pending {
    color: var(--warning);
    font-weight: 600;
    background: rgba(255, 152, 0, 0.1);
    padding: 4px 10px;
    border-radius: 20px;
    display: inline-block;
}

.status-failed {
    color: var(--danger);
    font-weight: 600;
    background: rgba(244, 67, 54, 0.1);
    padding: 4px 10px;
    border-radius: 20px;
    display: inline-block;
}

/* ===== NO TRANSACTIONS MESSAGE ===== */
.no-transactions {
    text-align: center;
    padding: 60px 20px;
    color: var(--text-light);
    background: #f9fafc;
    border-radius: 10px;
    border: 2px dashed var(--border);
    margin: 20px 0;
}

.no-transactions i {
    font-size: 48px;
    color: #b0bec5;
    margin-bottom: 20px;
}

.no-transactions h4 {
    font-size: 18px;
    margin-bottom: 10px;
    color: var(--text-dark);
}

/* ===== MOBILE MENU ===== */
.mobile-menu-btn {
    display: none;
    background: transparent;
    border: none;
    color: white;
    font-size: 24px;
    cursor: pointer;
    padding: 8px;
}

/* ===== RESPONSIVE DESIGN ===== */

/* Tablet (768px and below) */
@media (max-width: 768px) {
    nav {
        padding: 16px 20px;
    }
    
    nav h2 {
        font-size: 20px;
    }
    
    .nav-links {
        display: none;
        width: 100%;
        flex-direction: column;
        margin-top: 15px;
        gap: 8px;
    }
    
    .nav-links.show {
        display: flex;
    }
    
    .nav-links a {
        width: 100%;
        justify-content: center;
        padding: 14px;
    }
    
    .mobile-menu-btn {
        display: block;
    }
    
    .welcome-card {
        padding: 22px;
        margin: 20px auto;
    }
    
    .welcome-card h3 {
        font-size: 20px;
    }
    
    .welcome-details {
        grid-template-columns: 1fr;
    }
    
    .action-container {
        grid-template-columns: repeat(auto-fit, minmax(160px, 1fr));
        gap: 18px;
    }
    
    .action-card {
        padding: 22px 15px;
        min-height: 130px;
    }
    
    .action-card i {
        font-size: 32px;
    }
    
    .transaction-section {
        padding: 20px;
    }
    
    .transaction-header {
        flex-direction: column;
        align-items: flex-start;
    }
    
    table th, table td {
        padding: 12px 10px;
        font-size: 13px;
    }
}

/* Mobile (480px and below) */
@media (max-width: 480px) {
    nav {
        padding: 14px 16px;
    }
    
    nav h2 {
        font-size: 18px;
    }
    
    .welcome-card {
        padding: 20px;
        margin: 16px auto;
    }
    
    .welcome-card h3 {
        font-size: 18px;
    }
    
    .welcome-details {
        font-size: 15px;
    }
    
    .balance-green {
        font-size: 20px;
    }
    
    .action-container {
        grid-template-columns: repeat(2, 1fr);
        gap: 16px;
    }
    
    .action-card {
        padding: 20px 12px;
        min-height: 120px;
        font-size: 15px;
    }
    
    .action-card i {
        font-size: 28px;
        margin-bottom: 12px;
    }
    
    .transaction-section {
        padding: 18px 16px;
    }
    
    .transaction-header h3 {
        font-size: 18px;
    }
    
    .no-transactions {
        padding: 40px 16px;
    }
    
    .no-transactions i {
        font-size: 40px;
    }
    
    .no-transactions h4 {
        font-size: 16px;
    }
}

/* Small Mobile (360px and below) */
@media (max-width: 360px) {
    .action-container {
        grid-template-columns: 1fr;
    }
    
    .welcome-details div {
        padding: 10px 12px;
    }
    
    table th, table td {
        padding: 10px 8px;
        font-size: 12px;
    }
}
</style>
</head>

<body>

<!-- NAVBAR -->
<nav>
    <h2><i class="fas fa-university"></i> Gramin Bank</h2>
    
    <button class="mobile-menu-btn" id="mobileMenuBtn">
        <i class="fas fa-bars"></i>
    </button>
    
    <div class="nav-links" id="navLinks">
        <a href="Dashboard"><i class="fas fa-home"></i> Dashboard</a>
        <a href="ProfileView"><i class="fas fa-user"></i> Profile</a>
        <a href="HelpAndSupport.jsp"><i class="fas fa-question-circle"></i> Help</a>
        <a href="logout"><i class="fas fa-sign-out-alt"></i> Logout</a>
    </div>
</nav>

<!-- WELCOME CARD -->
<div class="welcome-card">
    <h3><i class="fas fa-hand-wave"></i> Welcome Back, <%= user.getFull_Name() %> </h3>
    
    <div class="welcome-details">
        <div>
            <i class="fas fa-id-card"></i> Account Number: <b><%= user.getAccount_Number() %></b>
        </div>
        <div>
            <i class="fas fa-wallet"></i> Current Balance: <span class="balance-green">₹ <%= user.getBalance() %></span>
        </div>
        
    </div>
</div>

<!-- ACTION BUTTON CARDS -->
<div class="action-container">
    <a class="action-card" href="ProfileView">
        <i class="fas fa-user-circle"></i>
        <div>View Profile</div>
    </a>
    
    <a class="action-card" href="SendMoney.jsp">
        <i class="fas fa-money-bill-transfer"></i>
        <div>Send Money</div>
    </a>
    
    <a class="action-card" href="transactions">
        <i class="fas fa-receipt"></i>
        <div>Transactions</div>
    </a>
    
    <a class="action-card" href="ApplyLoan.jsp">
        <i class="fas fa-landmark"></i>
        <div>Apply Loan</div>
    </a>
</div>

<!-- TRANSACTION SECTION -->
<div class="transaction-section">
    <div class="transaction-header">
        <h3><i class="fas fa-history"></i> Recent Transactions</h3>
        <a href="transactions" class="view-all-link">
            <i class="fas fa-external-link-alt"></i> View All
        </a>
    </div>
    
    <%
        ArrayList<TransactionBean> bean = (ArrayList<TransactionBean>)request.getAttribute("recent_txn");
        if(bean == null || bean.size() == 0){
    %>
        <div class="no-transactions">
            <i class="fas fa-exchange-alt"></i>
            <h4>No Recent Transactions</h4>
            <p>You haven't made any transactions yet. Start by sending money to someone!</p>
        </div>
    <%
        } else {
    %>
        <div class="table-container">
            <table border="0">
                <tr>
                    <th>SENDER ACCOUNT_NUMBER</th>
                    <th>RECEIVER ACCOUNT_NUMBER</th>
                    <th>AMOUNT</th>
                    <th>TXN_TYPE</th>
                    <th>DESCRIPTION</th>
                    <th>STATUS</th>
                    <th>TXN_DATE</th>
                </tr>
                <%
                    Iterator<TransactionBean> txn_bean = bean.iterator();
                    while(txn_bean.hasNext()){
                        TransactionBean txn = txn_bean.next();
                        String statusClass = "";
                        if(txn.getStatus() != null) {
                            if(txn.getStatus().toLowerCase().contains("success")) {
                                statusClass = "status-success";
                            } else if(txn.getStatus().toLowerCase().contains("pending")) {
                                statusClass = "status-pending";
                            } else if(txn.getStatus().toLowerCase().contains("fail")) {
                                statusClass = "status-failed";
                            }
                        }
                %>
                <tr>
                    <td><%= txn.getSenderAccount() %></td>
                    <td><%= txn.getReceiverAccount() %></td>
                    <td><b>₹ <%= txn.getAmount() %></b></td>
                    <td><%= txn.getTxn_Type() %></td>
                    <td><%= txn.getDescription() %></td>
                    <td><span class="<%= statusClass %>"><%= txn.getStatus() %></span></td>
                    <td><%= txn.getTxn_date() %></td>
                </tr>
                <%
                    }
                %>
            </table>
        </div>
    <%
        }
    %>
</div>

<script>
// Mobile menu toggle
const mobileMenuBtn = document.getElementById('mobileMenuBtn');
const navLinks = document.getElementById('navLinks');

mobileMenuBtn.addEventListener('click', function() {
    navLinks.classList.toggle('show');
    
    // Change icon
    const icon = mobileMenuBtn.querySelector('i');
    if (navLinks.classList.contains('show')) {
        icon.classList.remove('fa-bars');
        icon.classList.add('fa-times');
    } else {
        icon.classList.remove('fa-times');
        icon.classList.add('fa-bars');
    }
});

// Close menu when clicking outside
document.addEventListener('click', function(event) {
    if (!navLinks.contains(event.target) && !mobileMenuBtn.contains(event.target)) {
        navLinks.classList.remove('show');
        const icon = mobileMenuBtn.querySelector('i');
        icon.classList.remove('fa-times');
        icon.classList.add('fa-bars');
    }
});

// Add animation to action cards on page load
document.addEventListener('DOMContentLoaded', function() {
    const actionCards = document.querySelectorAll('.action-card');
    actionCards.forEach((card, index) => {
        card.style.animationDelay = `${index * 0.1}s`;
    });
});
</script>

</body>
</html>