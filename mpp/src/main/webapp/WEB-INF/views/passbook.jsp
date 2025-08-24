<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Account Passbook</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #f0f4ff, #e6f7f1);
        min-height: 100vh;
    }
    .navbar {
	background: linear-gradient(90deg, #2c3e50, #3498db);
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
}

.navbar-brand {
	font-weight: 700;
	letter-spacing: 1px;
}

.navbar-text {
	font-weight: 600;
	color: #fff;
}

    /* My Passbook card like My Account Summary */
    .card-summary {
        background-color: #f1f5f9; /* lighter than dashboard card for elegance */
        border-radius: 14px;
        box-shadow: 0px 8px 20px rgba(0,0,0,0.1);
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        padding: 1.5rem;
        margin-bottom: 2rem;
        animation: fadeInUp 0.8s ease-in-out;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    .card-summary:hover {
        transform: translateY(-6px);
        box-shadow: 0px 12px 30px rgba(0,0,0,0.15);
    }
    .card-summary h3 {
        margin: 0;
        font-weight: 600;
    }

    .btn-back {
        background-color: #dc3545; /* default red */
        color: #fff;
        transition: all 0.3s ease;
    }
    .btn-back:hover {
        background-color: #b02a37; /* darker red on hover */
        color: #fff;
    }

    table {
        font-size: 0.95rem;
    }
    table tbody tr:hover {
        background-color: #f1f8ff;
    }
    .text-success {
        color: #28a745 !important;
        font-weight: 600;
    }
    .text-danger {
        color: #dc3545 !important;
        font-weight: 600;
    }

    @keyframes fadeInUp {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark shadow-sm">
    <div class="container-fluid">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/customer/dashboard">
            <i class="fas fa-university"></i> BankingApp
        </a>
    </div>
</nav>

<div class="container mt-5">
    <!-- My Passbook Card Summary -->
    <div class="card-summary">
        <h3><i class="fas fa-book"></i> My Passbook</h3>
        <a href="${pageContext.request.contextPath}/customer/dashboard" class="btn btn-back">
            <i class="fas fa-arrow-left"></i> Back to Dashboard
        </a>
    </div>

    <div class="card shadow-sm">
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                        <tr>
                            <th>Sr. No</th>
                            <th>Receiver Account</th>
                            <th>Type of Transaction</th>
                            <th class="text-end">Amount</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="entry" items="${passbookEntries}" varStatus="loop">
                            <tr>
                                <td>${loop.count}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${entry.transactionType == 'CREDIT'}">
                                            <strong>SELF</strong>
                                        </c:when>
                                        <c:otherwise>
                                            ${entry.receiverAccountNumber}
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>${entry.transactionType}</td>
                                <td class="text-end 
                                    <c:choose>
                                        <c:when test="${entry.transactionType == 'CREDIT' or entry.receiverAccountNumber == customerAccount.accountNumber}">
                                            text-success
                                        </c:when>
                                        <c:otherwise>
                                            text-danger
                                        </c:otherwise>
                                    </c:choose>
                                ">
                                    <fmt:formatNumber value="${entry.amount}" type="currency" currencySymbol="₹"/>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty passbookEntries}">
                            <tr>
                                <td colspan="4" class="text-center text-muted p-4">
                                    You have no transaction history yet.
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
