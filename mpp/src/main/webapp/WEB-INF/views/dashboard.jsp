<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Dashboard</title>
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
	background: linear-gradient(145deg, #e8f0fe, #f0faf9);
	min-height: 100vh;
}

/* Navbar */
.navbar {
	background: linear-gradient(90deg, #34495e, #3498db);
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.navbar-brand {
	font-weight: 700;
	color: #fff;
}

/* Cards */
.card {
	border-radius: 16px;
	box-shadow: 0 6px 18px rgba(0, 0, 0, 0.08);
	transition: transform 0.3s ease, box-shadow 0.3s ease;
	overflow: hidden;
	background: #ffffff;
	animation: fadeInUp 0.7s ease;
}

.card:hover {
	transform: translateY(-6px);
	box-shadow: 0 12px 30px rgba(0, 0, 0, 0.12);
}

.card-icon {
	font-size: 3rem;
	margin-bottom: 15px;
	background: linear-gradient(135deg, #3498db, #2980b9);
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
}

.card-title {
	font-weight: 600;
}

.card-text {
	color: #555;
}

.btn-custom {
	border-radius: 25px;
	font-weight: 600;
	transition: all 0.3s ease;
}

.btn-custom:hover {
	transform: translateY(-2px);
	opacity: 0.9;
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

/* Stagger animation */
.row>.col-lg-6 {
	animation: fadeInUp 0.7s ease;
}

.row>.col-lg-6:nth-child(1) {
	animation-delay: 0.05s;
}

.row>.col-lg-6:nth-child(2) {
	animation-delay: 0.1s;
}

.row>.col-lg-6:nth-child(3) {
	animation-delay: 0.15s;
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
			<div class="collapse navbar-collapse">
				<ul class="navbar-nav ms-auto mb-2 mb-lg-0">
					<li class="nav-item"><span class="navbar-text me-3">
							Welcome, ${sessionScope.user.firstName}! </span></li>
					<li class="nav-item"><a class="btn btn-outline-light"
						href="${pageContext.request.contextPath}/logout"> <i
							class="fas fa-sign-out-alt"></i> Logout
					</a></li>
				</ul>
			</div>
		</div>
	</nav>

	<div class="container mt-5">
		<h1 class="mb-4 fw-bold">Admin Dashboard</h1>

		<c:if test="${not empty sessionScope.successMessage}">
			<div class="alert alert-success" role="alert">
				${sessionScope.successMessage}</div>
			<c:remove var="successMessage" scope="session" />
		</c:if>

		<hr>

		<div class="row">
			<div class="col-lg-6 mb-4">
				<div class="card h-100 text-center">
					<div class="card-body">
						<div class="card-icon">
							<i class="fas fa-user-plus"></i>
						</div>
						<h5 class="card-title">Add New Customer</h5>
						<p class="card-text">Create a new customer profile in the
							system.</p>
						<a
							href="${pageContext.request.contextPath}/admin/view/add-customer"
							class="btn btn-primary btn-custom">Go to Feature</a>
					</div>
				</div>
			</div>

			<div class="col-lg-6 mb-4">
				<div class="card h-100 text-center">
					<div class="card-body">
						<div class="card-icon"
							style="background: linear-gradient(135deg, #2ecc71, #27ae60);">
							<i class="fas fa-piggy-bank"></i>
						</div>
						<h5 class="card-title">Add Bank Account</h5>
						<p class="card-text">Generate and assign a new bank account to
							an existing customer.</p>
						<a
							href="${pageContext.request.contextPath}/admin/view/add-account"
							class="btn btn-success btn-custom">Go to Feature</a>
					</div>
				</div>
			</div>

			<div class="col-lg-6 mb-4 mx-auto">
				<div class="card h-100 text-center">
					<div class="card-body">
						<div class="card-icon"
							style="background: linear-gradient(135deg, #9b59b6, #8e44ad);">
							<i class="fas fa-users"></i>
						</div>
						<h5 class="card-title">View All Customers</h5>
						<p class="card-text">See a list of all registered customers
							and their details.</p>
						<a href="${pageContext.request.contextPath}/admin/view-customers"
							class="btn btn-purple btn-custom"
							style="background-color: #9b59b6; color: #fff;">View
							Customers</a>
					</div>
				</div>
			</div>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
