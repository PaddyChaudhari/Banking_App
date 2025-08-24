<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Add Bank Account</title>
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
	background-color: #f8f9fa;
	font-family: 'Poppins', sans-serif;
}

.navbar {
	background-color: #2c3e50;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
}

.navbar-brand {
	font-weight: 700;
	font-size: 1.3rem;
}

.heading-box {
	background-color: #2c3e50;
	color: #fff;
	font-weight: 700;
	font-size: 1.5rem;
	padding: 15px 20px;
	text-align: center;
	border-radius: 12px;
	margin-bottom: 30px;
	display: flex;
	align-items: center;
	justify-content: center;
	gap: 10px;
	box-shadow: 0 6px 15px rgba(0, 0, 0, 0.1);
	animation: fadeInDown 0.8s ease forwards;
}

.card {
	border-radius: 15px;
	background-color: #ffffff;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
	transition: transform 0.3s, box-shadow 0.3s;
	animation: fadeInUp 0.7s ease forwards;
}

.card:hover {
	transform: translateY(-6px);
	box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
}

.card-title {
	font-weight: 600;
	display: flex;
	align-items: center;
	gap: 10px;
	animation: fadeInLeft 0.8s ease forwards;
}

.btn-primary, .btn-success {
	border-radius: 25px;
	font-weight: 600;
	transition: all 0.2s ease;
}

.btn-primary:hover {
	background-color: #084298;
	transform: scale(1.05);
}

.btn-success:hover {
	background-color: #157347;
	transform: scale(1.05);
}

.table {
	border-radius: 12px;
	overflow: hidden;
}

@
keyframes fadeInUp {from { opacity:0;
	transform: translateY(20px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}
@
keyframes fadeInDown {from { opacity:0;
	transform: translateY(-20px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}
@
keyframes fadeInLeft {from { opacity:0;
	transform: translateX(-20px);
}

to {
	opacity: 1;
	transform: translateX(0);
}
}
</style>
</head>
<body>

	<nav class="navbar navbar-expand-lg navbar-dark shadow-sm">
		<div class="container-fluid">
			<a class="navbar-brand"
				href="${pageContext.request.contextPath}/admin/view/dashboard">
				<i class="fas fa-university"></i> BankingApp Admin
			</a>
		</div>
	</nav>

	<div class="container mt-5">

		<!-- Heading box with icon -->
		<div class="heading-box">
			<i class="fas fa-plus-circle fa-lg"></i> Add Bank Account
		</div>

		<!-- Search Customer Card -->
		<div class="card shadow-sm mb-4">
			<div class="card-body p-4">
				<h2 class="card-title text-primary mb-4">
					<i class="fas fa-user-search"></i> Find Customer
				</h2>
				<form
					action="${pageContext.request.contextPath}/admin/find-customer"
					method="GET" class="row g-3 align-items-center">
					<div class="col-auto">
						<label for="email" class="form-label">Search by Email:</label>
					</div>
					<div class="col-md-5">
						<input type="email" class="form-control" id="email" name="email"
							value="${searchedEmail}" required>
					</div>
					<div class="col-auto">
						<button type="submit" class="btn btn-primary">
							<i class="fas fa-search"></i> Search
						</button>
					</div>
				</form>
			</div>
		</div>

		<!-- Error Message -->
		<c:if test="${not empty errorMessage}">
			<div class="alert alert-danger shadow-sm" role="alert">
				<i class="fas fa-exclamation-triangle"></i> ${errorMessage}
			</div>
		</c:if>

		<!-- Customer Details -->
		<c:if test="${not empty customer}">
			<div class="card shadow-sm">
				<div class="card-body p-4">
					<h3 class="text-success mb-3">
						<i class="fas fa-user-check"></i> Customer Found
					</h3>
					<table class="table table-bordered table-striped">
						<tr>
							<th style="width: 20%;">Customer ID</th>
							<td>${customer.userId}</td>
						</tr>
						<tr>
							<th>Name</th>
							<td>${customer.firstName}${customer.lastName}</td>
						</tr>
						<tr>
							<th>Email</th>
							<td>${customer.email}</td>
						</tr>
					</table>

					<hr>
					<form
						action="${pageContext.request.contextPath}/admin/create-account"
						method="POST">
						<input type="hidden" name="customerId" value="${customer.userId}">
						<p class="mb-3">Click the button below to generate a new bank
							account for this customer.</p>
						<button type="submit" class="btn btn-success">
							<i class="fas fa-plus-circle"></i> Create New Account
						</button>
					</form>
				</div>
			</div>
		</c:if>

	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
