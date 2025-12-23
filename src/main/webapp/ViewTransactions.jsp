<%@page import="java.util.Iterator"%>
<%@page import="com.achyuta.bean.UserBean"%>
<%@page import="com.achyuta.txn_bean.TransactionBean"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
<title>Transaction History - Gramin Bank</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
    /* ===== CSS Variables ===== */
    :root {
        --primary: #2d6cdf;
        --primary-dark: #1a56c7;
        --primary-light: #4d7fdc;
        --secondary: #3b82f6;
        --success: #10b981;
        --warning: #f59e0b;
        --danger: #ef4444;
        --light-bg: #f4f7fa;
        --card-bg: #ffffff;
        --text-dark: #1f2937;
        --text-light: #6b7280;
        --border: #e5e7eb;
        --shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
        --shadow-hover: 0 8px 20px rgba(0, 0, 0, 0.12);
        --radius: 10px;
        --radius-lg: 12px;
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
        padding: 20px;
    }

    /* ===== Header Section ===== */
    .header {
        max-width: 1200px;
        margin: 0 auto 30px;
        text-align: center;
        padding: 25px;
        background: linear-gradient(135deg, var(--primary), var(--primary-dark));
        border-radius: var(--radius-lg);
        color: white;
        box-shadow: var(--shadow);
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

    .header h1 {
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

    .header h1 i {
        font-size: 1.6rem;
    }

    .user-info {
        display: flex;
        justify-content: center;
        flex-wrap: wrap;
        gap: 20px;
        margin-top: 15px;
        position: relative;
        z-index: 1;
    }

    .info-item {
        background: rgba(255, 255, 255, 0.15);
        padding: 8px 16px;
        border-radius: 20px;
        font-size: 0.9rem;
        backdrop-filter: blur(5px);
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .info-item i {
        font-size: 0.9rem;
    }

    /* ===== Error Message ===== */
    .error-container {
        max-width: 1200px;
        margin: 30px auto;
        padding: 30px;
        background: white;
        border-radius: var(--radius-lg);
        box-shadow: var(--shadow);
        text-align: center;
        animation: fadeIn 0.5s ease-out;
    }

    .error-container i {
        font-size: 3rem;
        color: var(--danger);
        margin-bottom: 20px;
    }

    .error-container h2 {
        color: var(--danger);
        margin-bottom: 15px;
        font-size: 1.5rem;
    }

    /* ===== Table Container ===== */
    .main-container {
        max-width: 1200px;
        margin: 0 auto;
        background: var(--card-bg);
        border-radius: var(--radius-lg);
        box-shadow: var(--shadow);
        overflow: hidden;
        animation: fadeInUp 0.5s ease-out;
    }

    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translateY(20px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    /* ===== Table Header ===== */
    .table-header {
        padding: 20px 25px;
        background: #f8fafc;
        border-bottom: 1px solid var(--border);
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 15px;
    }

    .table-header h2 {
        color: var(--text-dark);
        font-size: 1.4rem;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .table-header h2 i {
        color: var(--primary);
    }

    .transaction-count {
        background: var(--primary);
        color: white;
        padding: 6px 15px;
        border-radius: 20px;
        font-size: 0.9rem;
        font-weight: 600;
    }

    /* ===== Table Styles ===== */
    .table-wrapper {
        overflow-x: auto;
        padding: 0 5px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        min-width: 800px;
    }

    table thead {
        background: linear-gradient(to right, var(--primary), var(--primary-light));
    }

    table th {
        color: white;
        font-weight: 600;
        padding: 18px 15px;
        text-align: left;
        font-size: 0.9rem;
        white-space: nowrap;
    }

    table th:first-child {
        border-radius: var(--radius) 0 0 0;
    }

    table th:last-child {
        border-radius: 0 var(--radius) 0 0;
    }

    table td {
        padding: 16px 15px;
        border-bottom: 1px solid var(--border);
        font-size: 0.9rem;
        vertical-align: middle;
    }

    table tr {
        transition: var(--transition);
    }

    table tbody tr:hover {
        background: #f8fafc;
        transform: translateY(-2px);
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.05);
    }

    /* ===== Status Badges ===== */
    .status-badge {
        display: inline-block;
        padding: 5px 12px;
        border-radius: 20px;
        font-size: 0.8rem;
        font-weight: 600;
        text-align: center;
        min-width: 80px;
    }

    .status-success {
        background: #d1fae5;
        color: #065f46;
    }

    .status-pending {
        background: #fef3c7;
        color: #92400e;
    }

    .status-failed {
        background: #fee2e2;
        color: #991b1b;
    }

    /* ===== Amount Styling ===== */
    .amount-credit {
        color: var(--success);
        font-weight: 600;
    }

    .amount-debit {
        color: var(--danger);
        font-weight: 600;
    }

    /* ===== Action Buttons ===== */
    .action-buttons {
        display: flex;
        justify-content: center;
        gap: 15px;
        margin-top: 30px;
        flex-wrap: wrap;
    }

    .btn {
        padding: 12px 25px;
        border-radius: 8px;
        font-weight: 600;
        text-decoration: none;
        display: inline-flex;
        align-items: center;
        gap: 8px;
        transition: var(--transition);
        font-size: 0.95rem;
    }

    .btn-primary {
        background: var(--primary);
        color: white;
    }

    .btn-primary:hover {
        background: var(--primary-dark);
        transform: translateY(-3px);
        box-shadow: var(--shadow-hover);
    }

    .btn-secondary {
        background: #f1f5f9;
        color: var(--text-dark);
        border: 1px solid var(--border);
    }

    .btn-secondary:hover {
        background: #e2e8f0;
        transform: translateY(-3px);
    }

    /* ===== No Data Message ===== */
    .no-data {
        text-align: center;
        padding: 60px 20px;
        color: var(--text-light);
    }

    .no-data i {
        font-size: 3rem;
        color: #cbd5e1;
        margin-bottom: 20px;
    }

    .no-data h3 {
        color: var(--text-dark);
        margin-bottom: 10px;
        font-size: 1.3rem;
    }

    /* ===== RESPONSIVE BREAKPOINTS ===== */

    /* Tablet (768px and below) */
    @media (max-width: 768px) {
        body {
            padding: 15px;
        }
        
        .header {
            padding: 20px;
            margin-bottom: 20px;
        }
        
        .header h1 {
            font-size: 1.5rem;
        }
        
        .user-info {
            gap: 10px;
        }
        
        .info-item {
            font-size: 0.85rem;
            padding: 6px 12px;
        }
        
        .table-header {
            padding: 15px 20px;
            flex-direction: column;
            align-items: flex-start;
            gap: 10px;
        }
        
        table th, table td {
            padding: 12px 10px;
            font-size: 0.85rem;
        }
        
        .btn {
            padding: 10px 20px;
            font-size: 0.9rem;
        }
    }

    /* Mobile (480px and below) */
    @media (max-width: 480px) {
        body {
            padding: 10px;
        }
        
        .header {
            padding: 18px 15px;
        }
        
        .header h1 {
            font-size: 1.3rem;
            flex-direction: column;
            gap: 8px;
        }
        
        .user-info {
            flex-direction: column;
            align-items: center;
            gap: 8px;
        }
        
        .info-item {
            width: 100%;
            justify-content: center;
        }
        
        .error-container {
            padding: 20px;
        }
        
        .error-container h2 {
            font-size: 1.3rem;
        }
        
        .table-header h2 {
            font-size: 1.2rem;
        }
        
        table th, table td {
            padding: 10px 8px;
            font-size: 0.8rem;
        }
        
        .status-badge {
            padding: 4px 8px;
            font-size: 0.75rem;
            min-width: 70px;
        }
        
        .action-buttons {
            flex-direction: column;
            align-items: center;
        }
        
        .btn {
            width: 100%;
            justify-content: center;
            padding: 14px;
        }
    }

    /* Small Mobile (360px and below) */
    @media (max-width: 360px) {
        .header h1 {
            font-size: 1.2rem;
        }
        
        .header h1 i {
            font-size: 1.3rem;
        }
        
        .table-header h2 {
            font-size: 1.1rem;
        }
        
        table th, table td {
            padding: 8px 6px;
            font-size: 0.75rem;
        }
        
        .no-data {
            padding: 40px 15px;
        }
        
        .no-data h3 {
            font-size: 1.1rem;
        }
    }

    /* Landscape Mode */
    @media (max-height: 600px) and (orientation: landscape) {
        body {
            padding: 15px;
        }
        
        .header {
            padding: 15px 20px;
            margin-bottom: 20px;
        }
        
        .table-header {
            padding: 15px;
        }
        
        table th, table td {
            padding: 12px 10px;
        }
        
        .action-buttons {
            margin-top: 20px;
        }
    }
</style>
</head>

<body>

<%
    ArrayList<TransactionBean> txn_history = (ArrayList<TransactionBean>) session.getAttribute("transactionshistory");
    UserBean userData = (UserBean) session.getAttribute("userdetails");
    String notFoundtxn = (String) request.getAttribute("norecords");
    int transactionCount = (txn_history != null) ? txn_history.size() : 0;
%>

<!-- Error Message Display -->
<% if(notFoundtxn != null){ %>
    <div class="error-container">
        <i class="fas fa-exchange-alt"></i>
        <h2><%= notFoundtxn %></h2>
        <p>You haven't made any transactions yet.</p>
        <div class="action-buttons" style="margin-top: 25px;">
            <a href="Dashboard" class="btn btn-primary">
                <i class="fas fa-tachometer-alt"></i> Go to Dashboard
            </a>
        </div>
    </div>
<%
    return;
    }
%>

<!-- Header Section -->
<div class="header">
    <h1><i class="fas fa-history"></i> Transaction History</h1>
    <div class="user-info">
        <div class="info-item">
            <i class="fas fa-user"></i>
            <span>Welcome, <%= userData.getFull_Name() %></span>
        </div>
        <div class="info-item">
            <i class="fas fa-id-card"></i>
            <span>Account: <%= userData.getAccount_Number() %></span>
        </div>
        <div class="info-item">
            <i class="fas fa-wallet"></i>
            <span>Balance: ₹ <%= userData.getBalance() %></span>
        </div>
    </div>
</div>

<!-- Main Content -->
<div class="main-container">
    <!-- Table Header -->
    <div class="table-header">
        <h2><i class="fas fa-list-alt"></i> All Transactions</h2>
        <div class="transaction-count">
            <i class="fas fa-receipt"></i> <%= transactionCount %> Transaction(s)
        </div>
    </div>

    <!-- Transaction Table -->
    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th>SENDER ACCOUNT</th>
                    <th>RECEIVER ACCOUNT</th>
                    <th>AMOUNT (₹)</th>
                    <th>TYPE</th>
                    <th>DESCRIPTION</th>
                    <th>STATUS</th>
                    <th>DATE</th>
                </tr>
            </thead>
            <tbody>
                <%
                if (txn_history != null && !txn_history.isEmpty()) {
                    Iterator<TransactionBean> fetchHistory = txn_history.iterator();
                    while(fetchHistory.hasNext()) {
                        TransactionBean txn = fetchHistory.next();
                        
                        // Determine status class
                        String statusClass = "";
                        if (txn.getStatus() != null) {
                            String status = txn.getStatus().toLowerCase();
                            if (status.contains("success")) {
                                statusClass = "status-success";
                            } else if (status.contains("pending")) {
                                statusClass = "status-pending";
                            } else if (status.contains("fail")) {
                                statusClass = "status-failed";
                            }
                        }
                        
                        // Determine amount class
                        String amountClass = "";
                        String amountPrefix = "";
                        if (txn.getTxn_Type() != null) {
                            String type = txn.getTxn_Type().toLowerCase();
                            if (type.contains("debit") || type.contains("send")) {
                                amountClass = "amount-debit";
                                amountPrefix = "-";
                            } else if (type.contains("credit") || type.contains("receive")) {
                                amountClass = "amount-credit";
                                amountPrefix = "+";
                            }
                        }
                %>
                <tr>
                    <td><strong><%= txn.getSenderAccount() %></strong></td>
                    <td><strong><%= txn.getReceiverAccount() %></strong></td>
                    <td class="<%= amountClass %>">
                        <strong><%= amountPrefix %>₹ <%= txn.getAmount() %></strong>
                    </td>
                    <td>
                        <span style="font-weight: 600; color: var(--text-dark);">
                            <%= txn.getTxn_Type() %>
                        </span>
                    </td>
                    <td>
                        <span title="<%= txn.getDescription() %>">
                            <%= txn.getDescription().length() > 20 ? 
                                txn.getDescription().substring(0, 20) + "..." : 
                                txn.getDescription() %>
                        </span>
                    </td>
                    <td>
                        <span class="status-badge <%= statusClass %>">
                            <%= txn.getStatus() %>
                        </span>
                    </td>
                    <td><%= txn.getTxn_date() %></td>
                </tr>
                <%
                    }
                } else {
                %>
                <tr>
                    <td colspan="7">
                        <div class="no-data">
                            <i class="fas fa-exchange-alt"></i>
                            <h3>No Transactions Found</h3>
                            <p>You haven't made any transactions yet.</p>
                        </div>
                    </td>
                </tr>
                <%
                }
                %>
            </tbody>
        </table>
    </div>
</div>

<!-- Action Buttons -->
<div class="action-buttons">
    <a href="Dashboard" class="btn btn-primary">
        <i class="fas fa-tachometer-alt"></i> Back to Dashboard
    </a>
    <a href="SendMoney.jsp" class="btn btn-secondary">
        <i class="fas fa-money-bill-transfer"></i> Send Money
    </a>
    <a href="transactions?action=download" class="btn btn-secondary">
        <i class="fas fa-download"></i> Download Statement
    </a>
</div>

<!-- JavaScript for Enhanced Functionality -->
<script>
    // Highlight current user's account in transactions
    document.addEventListener('DOMContentLoaded', function() {
        const userAccount = '<%= userData.getAccount_Number() %>';
        const tableCells = document.querySelectorAll('table td:nth-child(1), table td:nth-child(2)');
        
        tableCells.forEach(cell => {
            if (cell.textContent.trim() === userAccount) {
                cell.style.backgroundColor = '#f0f7ff';
                cell.style.fontWeight = '700';
                cell.style.color = 'var(--primary)';
            }
        });
        
        // Add animation to table rows
        const tableRows = document.querySelectorAll('table tbody tr');
        tableRows.forEach((row, index) => {
            row.style.animationDelay = `${index * 0.05}s`;
            row.style.animation = 'fadeInUp 0.3s ease-out forwards';
            row.style.opacity = '0';
        });
        
        // Filter functionality (optional enhancement)
        const addFilterFunctionality = () => {
            const filterBtn = document.createElement('button');
            filterBtn.className = 'btn btn-secondary';
            filterBtn.innerHTML = '<i class="fas fa-filter"></i> Filter Transactions';
            filterBtn.style.margin = '0 auto 20px';
            filterBtn.style.display = 'block';
            
            const actionButtons = document.querySelector('.action-buttons');
            if (actionButtons) {
                actionButtons.parentNode.insertBefore(filterBtn, actionButtons);
                
                filterBtn.addEventListener('click', function() {
                    const filterType = prompt('Filter by type (credit/debit/all):', 'all');
                    if (filterType) {
                        const rows = document.querySelectorAll('table tbody tr');
                        rows.forEach(row => {
                            const typeCell = row.querySelector('td:nth-child(4)');
                            if (typeCell) {
                                const type = typeCell.textContent.toLowerCase();
                                if (filterType === 'all' || type.includes(filterType.toLowerCase())) {
                                    row.style.display = '';
                                } else {
                                    row.style.display = 'none';
                                }
                            }
                        });
                    }
                });
            }
        };
        
        // Uncomment to enable filter functionality
        // addFilterFunctionality();
    });
</script>

</body>
</html>