<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Customer Transaction History</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"
	rel="stylesheet">
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap"
	rel="stylesheet">

<style>
body {
	font-family: 'Poppins', sans-serif;
	background: linear-gradient(135deg, #edf2f7, #f9fafc);
	min-height: 100vh;
}

/* Navbar */


/* Card */
.card {
	border: none;
	border-radius: 16px;
	background: linear-gradient(135deg, #3f5870, #2c3e50);
	/* Slightly lighter */
	color: #f1f5f9;
	box-shadow: 0px 6px 20px rgba(0, 0, 0, 0.08);
	transition: transform 0.3s ease, box-shadow 0.3s ease;
	overflow: hidden;
}

.card:hover {
	transform: translateY(-5px);
	box-shadow: 0px 12px 30px rgba(0, 0, 0, 0.12);
}

.card-header {
	background: transparent;
	border-bottom: none;
	padding-bottom: 0.5rem;
}

.card-header h3 {
	font-weight: 700;
}

.card-header h5 {
	font-weight: 500;
	color: #d1d8e0;
}

/* Back Button */
.btn-back {
	background-color: #3498db;
	color: #fff;
	font-weight: 600;
	border-radius: 25px;
	transition: all 0.3s ease;
}

.btn-back:hover {
	opacity: 0.9;
	transform: translateY(-2px);
}

/* Table */
.table {
	margin-bottom: 0;
	color: #f1f5f9;
}

.table thead {
	background: #3a5068;
}

.table thead th {
	font-weight: 600;
	color: #f1f5f9;
}

.table tbody tr {
	opacity: 0;
	transform: translateY(20px);
	animation: fadeInUp 0.6s forwards;
}

.table tbody tr:hover {
	background-color: rgba(255, 255, 255, 0.05);
}

.text-credit {
	color: #2ecc71 !important;
	font-weight: 600;
}

.text-debit {
	color: #e74c3c !important;
	font-weight: 600;
}

/* Animations */
@
keyframes fadeInUp {from { opacity:0;
	transform: translateY(20px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}

/* Stagger animation for each row */
.table tbody tr:nth-child(1) {
	animation-delay: 0.05s;
}

.table tbody tr:nth-child(2) {
	animation-delay: 0.1s;
}

.table tbody tr:nth-child(3) {
	animation-delay: 0.15s;
}

.table tbody tr:nth-child(4) {
	animation-delay: 0.2s;
}

.table tbody tr:nth-child(5) {
	animation-delay: 0.25s;
}

@media ( max-width : 767px) {
	.card-header h5 {
		font-size: 0.9rem;
	}
}
</style>
</head>
<body>

	<nav class="navbar navbar-expand-lg shadow-sm">
		<div class="container-fluid">
			<a class="navbar-brand"
				href="${pageContext.request.contextPath}/admin/view/dashboard">
				<i class="fas fa-university"></i> BankingApp Admin
			</a>
		</div>
	</nav>

	<div class="container mt-5">
		<div class="card shadow-sm">
			<div
				class="card-header d-flex flex-column flex-md-row justify-content-between align-items-start align-items-md-center gap-3">
				<div>
					<h3>
						<i class="fas fa-list-alt"></i> Transaction History
					</h3>
					<h5>For: ${customer.firstName} ${customer.lastName} (Acc:
						${customerAccount.accountNumber})</h5>
				</div>
				<a href="${pageContext.request.contextPath}/admin/view-customers"
					class="btn btn-back"> <i class="fas fa-arrow-left"></i> Back to
					Customer List
				</a>
			</div>
			<div class="card-body">
				<div class="table-responsive">
					<table class="table table-hover align-middle">
						<thead>
							<tr>
								<th>Date</th>
								<th>Type</th>
								<th>Sender Account</th>
								<th>Receiver Account</th>
								<th class="text-end">Amount</th>
							</tr>
						</thead>
						<tbody>
							<c:forEach var="entry" items="${passbookEntries}">
								<tr>
									<td><fmt:formatDate value="${entry.transactionDate}"
											pattern="dd-MMM-yyyy HH:mm" /></td>
									<td>${entry.transactionType}</td>
									<td><c:choose>
											<c:when test="${not empty entry.senderAccountNumber}">${entry.senderAccountNumber}</c:when>
											<c:otherwise>
												<strong class="text-muted">SELF</strong>
											</c:otherwise>
										</c:choose></td>
									<td><c:choose>
											<c:when test="${not empty entry.receiverAccountNumber}">${entry.receiverAccountNumber}</c:when>
											<c:otherwise>
												<span class="text-muted">-- N/A --</span>
											</c:otherwise>
										</c:choose></td>
									<td
										class="text-end 
                                    <c:choose>
                                        <c:when test="${entry.transactionType == 'CREDIT' or entry.receiverAccountNumber == customerAccount.accountNumber}">
                                            text-credit
                                        </c:when>
                                        <c:otherwise>
                                            text-debit
                                        </c:otherwise>
                                    </c:choose>
                                ">
										<fmt:formatNumber value="${entry.amount}" type="currency"
											currencySymbol="₹" />
									</td>
								</tr>
							</c:forEach>
							<c:if test="${empty passbookEntries}">
								<tr>
									<td colspan="5" class="text-center text-muted p-4">This
										customer has no transaction history.</td>
								</tr>
							</c:if>
						</tbody>
					</table>
				</div>
			</div>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
