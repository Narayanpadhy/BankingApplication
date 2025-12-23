<%@page import="java.util.Iterator"%>
<%@page import="com.achyuta.loan_bean.LoanBean"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.achyuta.bean.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Loan History - Gramin Bank</title>

    <style>
        /* ======= GLOBAL RESET & BASE STYLES ======= */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', 'Inter', 'Roboto', Arial, sans-serif;
        }

        :root {
            --primary-color: #2d6cdf;
            --primary-dark: #1b4bb8;
            --primary-light: #e8f0fe;
            --success-color: #28a745;
            --pending-color: #ffc107;
            --rejected-color: #dc3545;
            --text-dark: #1a1a1a;
            --text-medium: #4a4a4a;
            --text-light: #666;
            --border-color: #e0e0e0;
            --background-light: #f4f7fa;
            --background-white: #ffffff;
            --shadow-light: rgba(0, 0, 0, 0.08);
            --shadow-medium: rgba(0, 0, 0, 0.12);
            --border-radius: 12px;
            --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        body {
            background: var(--background-light);
            min-height: 100vh;
            padding: 20px;
            color: var(--text-dark);
            background-image: 
                linear-gradient(135deg, rgba(45, 108, 223, 0.05) 0%, transparent 100%),
                linear-gradient(45deg, rgba(40, 167, 69, 0.03) 0%, transparent 100%);
        }

        /* ======= MAIN CONTAINER ======= */
        .main-container {
            width: 100%;
            max-width: 1300px;
            margin: 0 auto;
        }

        /* ======= CARD CONTAINER ======= */
        .dashboard-card {
            background: var(--background-white);
            border-radius: var(--border-radius);
            overflow: hidden;
            box-shadow: 0 10px 40px var(--shadow-medium);
            margin-bottom: 30px;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        /* ======= HEADER SECTION ======= */
        .card-header {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--primary-dark) 100%);
            padding: 35px 40px;
            color: white;
            position: relative;
            overflow: hidden;
        }

        .card-header::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255, 255, 255, 0.1) 0%, transparent 70%);
        }

        .header-content {
            position: relative;
            z-index: 2;
            text-align: center;
        }

        .welcome-message {
            font-size: 2.2rem;
            font-weight: 700;
            margin-bottom: 10px;
            line-height: 1.2;
        }

        .page-title {
            font-size: 1.1rem;
            opacity: 0.9;
            margin-bottom: 20px;
        }

        .stats-badge {
            display: inline-block;
            background: rgba(255, 255, 255, 0.2);
            padding: 8px 20px;
            border-radius: 20px;
            font-size: 0.95rem;
            font-weight: 600;
            backdrop-filter: blur(10px);
        }

        /* ======= TABLE CONTAINER ======= */
        .table-container {
            padding: 30px;
            overflow: hidden;
        }

        .no-loans-message {
            text-align: center;
            padding: 60px 20px;
            color: var(--text-medium);
        }

        .no-loans-message i {
            font-size: 60px;
            color: var(--primary-color);
            margin-bottom: 20px;
            opacity: 0.5;
        }

        /* ======= RESPONSIVE TABLE ======= */
        .table-responsive {
            width: 100%;
            overflow-x: auto;
            border-radius: 10px;
            border: 1px solid var(--border-color);
        }

        .loan-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 600px;
        }

        .loan-table thead {
            background: linear-gradient(135deg, var(--primary-light) 0%, #d8e3f7 100%);
        }

        .loan-table th {
            padding: 20px 15px;
            text-align: left;
            font-weight: 700;
            color: var(--text-dark);
            border-bottom: 2px solid var(--border-color);
            font-size: 0.95rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            white-space: nowrap;
        }

        .loan-table td {
            padding: 18px 15px;
            border-bottom: 1px solid var(--border-color);
            color: var(--text-medium);
            transition: var(--transition);
        }

        .loan-table tbody tr {
            transition: var(--transition);
        }

        .loan-table tbody tr:hover {
            background: rgba(45, 108, 223, 0.04);
            transform: translateX(5px);
        }

        /* ======= STATUS BADGES ======= */
        .status-badge {
            display: inline-block;
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .status-approved {
            background: rgba(40, 167, 69, 0.1);
            color: var(--success-color);
            border: 1px solid rgba(40, 167, 69, 0.3);
        }

        .status-pending {
            background: rgba(255, 193, 7, 0.1);
            color: var(--pending-color);
            border: 1px solid rgba(255, 193, 7, 0.3);
        }

        .status-rejected {
            background: rgba(220, 53, 69, 0.1);
            color: var(--rejected-color);
            border: 1px solid rgba(220, 53, 69, 0.3);
        }

        /* ======= AMOUNT STYLING ======= */
        .amount-cell {
            font-weight: 700;
            color: var(--primary-color);
            font-size: 1.05rem;
        }

        /* ======= ACTION BUTTONS ======= */
        .action-section {
            padding: 30px;
            text-align: center;
            border-top: 1px solid var(--border-color);
        }

        .action-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 16px 36px;
            font-size: 1rem;
            font-weight: 600;
            text-decoration: none;
            border-radius: var(--border-radius);
            border: none;
            cursor: pointer;
            transition: var(--transition);
            min-width: 220px;
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--primary-dark) 100%);
            color: white;
            box-shadow: 0 4px 15px rgba(45, 108, 223, 0.25);
        }

        .action-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(45, 108, 223, 0.35);
            background: linear-gradient(135deg, var(--primary-dark) 0%, #1646a5 100%);
        }

        .action-btn i {
            font-size: 1.1rem;
        }

        /* ======= RESPONSIVE DESIGN ======= */

        /* Large Tablets and Small Laptops (769px to 1024px) */
        @media (max-width: 1024px) {
            .card-header {
                padding: 30px;
            }
            
            .welcome-message {
                font-size: 2rem;
            }
            
            .table-container {
                padding: 25px;
            }
            
            .loan-table th,
            .loan-table td {
                padding: 16px 12px;
            }
        }

        /* Tablets (577px to 768px) */
        @media (max-width: 768px) {
            .card-header {
                padding: 25px;
            }
            
            .welcome-message {
                font-size: 1.7rem;
            }
            
            .page-title {
                font-size: 1rem;
            }
            
            .table-container {
                padding: 20px;
            }
            
            .action-btn {
                min-width: 200px;
                padding: 14px 30px;
            }
        }

        /* Mobile Devices (481px to 576px) */
        @media (max-width: 576px) {
            body {
                padding: 15px;
            }
            
            .card-header {
                padding: 25px 20px;
            }
            
            .welcome-message {
                font-size: 1.5rem;
            }
            
            .stats-badge {
                font-size: 0.85rem;
                padding: 6px 16px;
            }
            
            .table-container {
                padding: 15px;
            }
            
            .loan-table {
                font-size: 0.9rem;
            }
            
            .loan-table th,
            .loan-table td {
                padding: 14px 10px;
            }
            
            .status-badge {
                padding: 5px 12px;
                font-size: 0.8rem;
            }
            
            .action-btn {
                width: 100%;
                max-width: 300px;
                padding: 15px;
            }
        }

        /* Small Mobile Devices (up to 480px) */
        @media (max-width: 480px) {
            body {
                padding: 12px;
            }
            
            .card-header {
                padding: 20px 15px;
            }
            
            .welcome-message {
                font-size: 1.4rem;
                line-height: 1.3;
            }
            
            .page-title {
                font-size: 0.95rem;
                margin-bottom: 15px;
            }
            
            .table-container {
                padding: 12px;
            }
            
            .loan-table {
                font-size: 0.85rem;
                min-width: 550px;
            }
            
            .loan-table th,
            .loan-table td {
                padding: 12px 8px;
            }
            
            .amount-cell {
                font-size: 0.95rem;
            }
            
            .action-section {
                padding: 25px 15px;
            }
        }

        /* Extra Small Devices (up to 360px) */
        @media (max-width: 360px) {
            .card-header {
                padding: 18px 12px;
            }
            
            .welcome-message {
                font-size: 1.3rem;
            }
            
            .table-container {
                padding: 10px;
            }
            
            .loan-table {
                min-width: 500px;
            }
            
            .action-btn {
                padding: 14px;
                font-size: 0.95rem;
            }
        }

        /* Landscape Mode for Mobile */
        @media (max-height: 600px) and (orientation: landscape) {
            body {
                padding: 10px;
            }
            
            .main-container {
                margin: 10px auto;
            }
            
            .card-header {
                padding: 20px;
            }
            
            .welcome-message {
                font-size: 1.5rem;
            }
            
            .table-container {
                max-height: 300px;
                overflow-y: auto;
            }
        }

        /* High Resolution Screens */
        @media (min-width: 1400px) {
            .main-container {
                max-width: 1400px;
            }
            
            .table-container {
                padding: 40px;
            }
            
            .loan-table th,
            .loan-table td {
                padding: 22px 20px;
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
                --border-color: #2d2d2d;
                --shadow-medium: rgba(0, 0, 0, 0.5);
                --primary-light: #2d3748;
            }
            
            .dashboard-card {
                border-color: rgba(255, 255, 255, 0.1);
            }
            
            .loan-table thead {
                background: #2d3748;
            }
            
            .loan-table tr:hover {
                background: rgba(45, 108, 223, 0.1);
            }
        }

        /* Print Styles */
        @media print {
            .dashboard-card {
                box-shadow: none;
                border: 1px solid #ddd;
            }
            
            .action-section {
                display: none;
            }
            
            .loan-table {
                border: 1px solid #ddd;
            }
        }
    </style>

    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="main-container">
        <div class="dashboard-card">
            <!-- Header Section -->
            <div class="card-header">
                <div class="header-content">
                    <%
                        UserBean userBean = (UserBean) session.getAttribute("userdetails");
                        ArrayList<LoanBean> loanData = (ArrayList<LoanBean>) request.getAttribute("loanlist");
                    %>
                    
                    <h1 class="welcome-message">
                        Welcome Mr. <%= userBean.getFull_Name() %>
                    </h1>
                    <p class="page-title">Your Loan Application History</p>
                    
                    <div class="stats-badge">
                        <i class="fas fa-file-invoice-dollar"></i>
                        Total Loans: <%= loanData != null ? loanData.size() : 0 %>
                    </div>
                </div>
            </div>

            <!-- Table Section -->
            <div class="table-container">
                <%
                    if (loanData == null || loanData.isEmpty()) {
                %>
                    <div class="no-loans-message">
                        <i class="fas fa-file-invoice-dollar"></i>
                        <h2>No Loan History Found</h2>
                        <p>You haven't applied for any loans yet.</p>
                    </div>
                <%
                    } else {
                %>
                    <div class="table-responsive">
                        <table class="loan-table">
                            <thead>
                                <tr>
                                    <th><i class="fas fa-hashtag"></i> Loan ID</th>
                                    <th><i class="fas fa-user"></i> Customer ID</th>
                                    <th><i class="fas fa-money-check-alt"></i> Loan Type</th>
                                    <th><i class="fas fa-rupee-sign"></i> Amount</th>
                                    <th><i class="fas fa-calendar-alt"></i> Duration</th>
                                    <th><i class="fas fa-info-circle"></i> Status</th>
                                    <th><i class="fas fa-calendar-plus"></i> Apply Date</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    Iterator<LoanBean> fetchHistory = loanData.iterator();
                                    while (fetchHistory.hasNext()) {
                                        LoanBean loan = fetchHistory.next();
                                        String statusClass = "status-pending";
                                        if ("Approved".equalsIgnoreCase(loan.getStatus())) {
                                            statusClass = "status-approved";
                                        } else if ("Rejected".equalsIgnoreCase(loan.getStatus())) {
                                            statusClass = "status-rejected";
                                        }
                                %>
                                <tr>
                                    <td><strong><%= loan.getLoan_id() %></strong></td>
                                    <td><%= loan.getCustomer_id() %></td>
                                    <td><%= loan.getLoan_type() %></td>
                                    <td class="amount-cell">₹ <%= String.format("%,.2f", loan.getAmount()) %></td>
                                    <td><%= loan.getDuration() %> months</td>
                                    <td>
                                        <span class="status-badge <%= statusClass %>">
                                            <i class="fas fa-circle"></i> <%= loan.getStatus() %>
                                        </span>
                                    </td>
                                    <td><%= loan.getApplyDate() %></td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                <% } %>
            </div>

            <!-- Action Button Section -->
            <div class="action-section">
                <a href="Dashboard" class="action-btn">
                    <i class="fas fa-arrow-left"></i> Back to Dashboard
                </a>
            </div>
        </div>
    </div>
</body>
</html>