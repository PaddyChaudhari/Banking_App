<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Customer Dashboard</title>

<!-- Bootstrap -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<!-- Font Awesome -->
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"
	rel="stylesheet">
<!-- Google Font -->
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap"
	rel="stylesheet">

<style>
body {
	font-family: 'Poppins', sans-serif;
	background: linear-gradient(135deg, #e9f0f4, #fdfdfd);
	min-height: 100vh;
}

/* Navbar */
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

.btn-logout {
	background-color: #fff;
	color: #3498db;
	font-weight: 600;
	box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
	transition: all 0.3s ease;
}

.btn-logout:hover {
	transform: translateY(-2px);
	box-shadow: 0 6px 12px rgba(0, 0, 0, 0.15);
}

/* Cards */
.card {
	border: none;
	border-radius: 16px;
	transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.card:hover {
	transform: translateY(-6px);
	box-shadow: 0px 10px 25px rgba(0, 0, 0, 0.12);
}

/* My Account Summary Dark Card */
.account-summary-card {
	background: linear-gradient(135deg, #2c3e50, #3a5068);
	color: #f1f5f9;
}

.account-summary-card .card-header {
	background: transparent;
	border-bottom: none;
}

.account-summary-card h4 {
	font-weight: 700;
}

.account-summary-card h6 {
	color: #f1f5f9;
	opacity: 0.85;
}

/* Feature icons */
.icon-box {
	background: #eef5ff;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	width: 80px;
	height: 80px;
	border-radius: 50%;
	margin-bottom: 15px;
	transition: background 0.3s ease, transform 0.3s ease;
}

.icon-box i {
	color: #004e92;
	font-size: 28px;
}

.card:hover .icon-box {
	background: #004e92;
	transform: scale(1.1);
}

.card:hover .icon-box i {
	color: #fff;
}

/* Buttons */
.btn-custom {
	border-radius: 25px;
	padding: 8px 20px;
	font-weight: 600;
	transition: all 0.3s ease;
}

.btn-info {
	background-color: #3498db;
	color: #fff;
}

.btn-warning {
	background-color: #f39c12;
	color: #fff;
}

.btn-success {
	background-color: #27ae60;
	color: #fff;
}

.btn-info:hover, .btn-warning:hover, .btn-success:hover {
	opacity: 0.9;
	transform: translateY(-2px);
}
</style>
</head>
<body>

	<!-- Navbar -->
	<nav class="navbar navbar-expand-lg">
		<div class="container-fluid">
			<a class="navbar-brand text-white" href="#"> <i
				class="fas fa-university"></i> BankingApp
			</a>
			<div class="collapse navbar-collapse">
				<ul class="navbar-nav ms-auto mb-2 mb-lg-0 align-items-center">
					<li class="nav-item"><span class="navbar-text me-3">
							Welcome, ${sessionScope.user.firstName}! </span></li>
					<li class="nav-item"><a class="btn btn-logout"
						href="${pageContext.request.contextPath}/logout"> <i
							class="fas fa-sign-out-alt"></i> Logout
					</a></li>
				</ul>
			</div>
		</div>
	</nav>

	<!-- Account Summary -->
	<div class="container mt-5">
		<div class="card shadow-sm mb-4 rounded-4 account-summary-card">
			<div class="card-header">
				<h4>My Account Summary</h4>
			</div>
			<div class="card-body">
				<div class="row text-center text-md-start align-items-center">
					<div class="col-md-6 mb-3">
						<h6>Account Number</h6>
						<p class="fs-5 fw-semibold">${account.accountNumber}</p>
					</div>
					<div class="col-md-6 mb-3">
						<h6>Current Balance</h6>
						<p class="fs-4 fw-bold" style="color: #2ecc71;">
							<fmt:setLocale value="en_IN" />
							<fmt:formatNumber value="${account.balance}" type="currency" />
						</p>
					</div>
				</div>
			</div>
		</div>

		<!-- Dashboard Features -->
		<div class="row">
			<div class="col-md-4 mb-4">
				<div class="card text-center h-100 shadow-sm">
					<div class="card-body">
						<div class="icon-box">
							<i class="fas fa-book"></i>
						</div>
						<h5 class="card-title fw-bold">Passbook</h5>
						<p class="card-text text-muted">View your complete transaction
							history.</p>
						<a
							href="${pageContext.request.contextPath}/customer/view/passbook"
							class="btn btn-custom btn-info">View</a>
					</div>
				</div>
			</div>
			<div class="col-md-4 mb-4">
				<div class="card text-center h-100 shadow-sm">
					<div class="card-body">
						<div class="icon-box">
							<i class="fas fa-exchange-alt"></i>
						</div>
						<h5 class="card-title fw-bold">New Transaction</h5>
						<p class="card-text text-muted">Transfer funds to another
							account.</p>
						<a
							href="${pageContext.request.contextPath}/customer/view/new_transaction"
							class="btn btn-custom btn-warning">Transfer</a>
					</div>
				</div>
			</div>
			<div class="col-md-4 mb-4">
				<div class="card text-center h-100 shadow-sm">
					<div class="card-body">
						<div class="icon-box">
							<i class="fas fa-user-edit"></i>
						</div>
						<h5 class="card-title fw-bold">Edit Profile</h5>
						<p class="card-text text-muted">Update your personal
							information.</p>
						<a
							href="${pageContext.request.contextPath}/customer/view/edit_profile"
							class="btn btn-custom btn-success">Edit</a>
					</div>
				</div>
			</div>
		</div>
	</div>

	<!-- Scripts -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
