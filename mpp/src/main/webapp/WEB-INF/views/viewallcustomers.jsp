<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>View All Customers</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"
	rel="stylesheet">
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap"
	rel="stylesheet">
<style>
body {
	font-family: 'Poppins', sans-serif;
	background: linear-gradient(135deg, #f0f4ff, #e6f7f1);
	min-height: 100vh;
}

.navbar {
	background-color: #2c3e50;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
}

.navbar-brand {
	font-weight: 700;
	font-size: 1.3rem;
}

.card-summary {
	background-color: #f8f9fa;
	border-radius: 14px;
	box-shadow: 0px 8px 20px rgba(0, 0, 0, 0.1);
	padding: 1.5rem;
	margin-bottom: 2rem;
	display: flex;
	justify-content: space-between;
	align-items: center;
	transition: transform 0.3s ease, box-shadow 0.3s ease;
	animation: fadeInUp 0.8s ease-in-out;
}

.card-summary:hover {
	transform: translateY(-6px);
	box-shadow: 0px 12px 30px rgba(0, 0, 0, 0.15);
}

.card-summary h3 {
	margin: 0;
	font-weight: 600;
}

.btn-back {
	background-color: #dc3545;
	color: #fff;
	transition: all 0.3s ease;
	border-radius: 25px;
	font-weight: 500;
}

.btn-back:hover {
	background-color: #b02a37;
	color: #fff;
	transform: scale(1.05);
}

.card {
	border-radius: 12px;
	box-shadow: 0 6px 18px rgba(0, 0, 0, 0.08);
	transition: transform 0.3s, box-shadow 0.3s;
	animation: fadeInUp 0.7s ease;
}

.card:hover {
	transform: translateY(-4px);
	box-shadow: 0 10px 28px rgba(0, 0, 0, 0.12);
}

table {
	font-size: 0.95rem;
	border-radius: 12px;
}

table tbody tr:hover {
	background-color: #f1f8ff;
}

.badge-active {
	background-color: #28a745;
	font-weight: 500;
}

.badge-inactive {
	background-color: #dc3545;
	font-weight: 500;
}

.btn-warning:hover {
	background-color: #e0a800 !important;
	transform: scale(1.05);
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
		<!-- Header card like summary -->
		<div class="card-summary">
			<h3>
				<i class="fas fa-users"></i> All Registered Customers
			</h3>
			<a href="${pageContext.request.contextPath}/admin/view/dashboard"
				class="btn btn-back"> <i class="fas fa-arrow-left"></i> Back to
				Dashboard
			</a>
		</div>

		<div class="card shadow-sm">
			<div class="card-body">

				<c:if test="${not empty sessionScope.successMessage}">
					<div class="alert alert-success alert-dismissible fade show"
						role="alert">
						${sessionScope.successMessage}
						<button type="button" class="btn-close" data-bs-dismiss="alert"
							aria-label="Close"></button>
					</div>
					<c:remove var="successMessage" scope="session" />
				</c:if>

				<div class="table-responsive">
					<table class="table table-striped table-hover align-middle">
						<thead class="table-light">
							<tr>
								<th>Sr. No</th>
								<th>First Name</th>
								<th>Last Name</th>
								<th>Account Number</th>
								<th class="text-end">Balance</th>
								<th class="text-center">Status</th>
								<th class="text-center">Actions</th>
							</tr>
						</thead>
						<tbody>
							<c:forEach var="customer" items="${customerList}"
								varStatus="loop">
								<tr>
									<td>${loop.count}</td>
									<td>${customer.firstName}</td>
									<td>${customer.lastName}</td>
									<td><c:choose>
											<c:when test="${not empty customer.accountNumber}">${customer.accountNumber}</c:when>
											<c:otherwise>
												<span class="text-muted">No Account</span>
											</c:otherwise>
										</c:choose></td>
									<td class="text-end"><c:if
											test="${not empty customer.accountNumber}">
											<fmt:formatNumber value="${customer.balance}" type="currency"
												currencySymbol="₹" />
										</c:if></td>
									<td class="text-center"><c:choose>
											<c:when test="${customer.status == 'ACTIVE'}">
												<span class="badge badge-active">Active</span>
											</c:when>
											<c:otherwise>
												<span class="badge badge-inactive">Inactive</span>
											</c:otherwise>
										</c:choose></td>
									<td class="text-center"><a
										href="${pageContext.request.contextPath}/admin/view/edit-customer?userId=${customer.userId}"
										class="btn btn-sm btn-warning me-1" title="Update User"> <i
											class="fas fa-edit"></i>
									</a> <c:choose>
											<c:when test="${customer.status == 'ACTIVE'}">
												<form
													action="${pageContext.request.contextPath}/admin/update-status"
													method="POST" style="display: inline;">
													<input type="hidden" name="userId"
														value="${customer.userId}"> <input type="hidden"
														name="newStatus" value="INACTIVE">
													<button type="submit" class="btn btn-sm btn-danger"
														title="Deactivate User">
														<i class="fas fa-user-slash"></i>
													</button>
												</form>
											</c:when>
											<c:otherwise>
												<form
													action="${pageContext.request.contextPath}/admin/update-status"
													method="POST" style="display: inline;">
													<input type="hidden" name="userId"
														value="${customer.userId}"> <input type="hidden"
														name="newStatus" value="ACTIVE">
													<button type="submit" class="btn btn-sm btn-success"
														title="Activate User">
														<i class="fas fa-user-check"></i>
													</button>
												</form>
											</c:otherwise>
										</c:choose></td>
								</tr>
							</c:forEach>
							<c:if test="${empty customerList}">
								<tr>
									<td colspan="7" class="text-center text-muted p-4">There
										are no customers registered in the system yet.</td>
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
