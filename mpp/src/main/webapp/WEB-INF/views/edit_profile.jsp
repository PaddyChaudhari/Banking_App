<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Edit Profile</title>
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
	background: linear-gradient(135deg, #f0f7ff, #e6f7f1);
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

/* Card */
.card {
	border-radius: 18px;
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
	transition: transform 0.3s ease, box-shadow 0.3s ease;
	background-color: #ffffff;
	animation: fadeInUp 0.7s ease;
}

.card:hover {
	transform: translateY(-6px);
	box-shadow: 0 14px 35px rgba(0, 0, 0, 0.15);
}

/* Headings */
.card-title {
	font-weight: 600;
}

/* Buttons */
.btn-custom {
	border-radius: 25px;
	font-weight: 600;
	transition: all 0.3s ease;
}

.btn-custom:hover {
	transform: translateY(-2px);
	opacity: 0.9;
}

/* Alerts */
.alert {
	border-radius: 15px;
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

	<nav class="navbar navbar-expand-lg shadow-sm">
		<div class="container-fluid">
			<a class="navbar-brand"
				href="${pageContext.request.contextPath}/customer/dashboard"> <i
				class="fas fa-university"></i> BankingApp
			</a>
		</div>
	</nav>

	<div class="container mt-5">
		<div class="row justify-content-center">
			<div class="col-md-6">
				<div class="card shadow-sm">
					<div class="card-body p-4">
						<h2 class="card-title text-center mb-4">Edit Your Profile</h2>

						<c:if test="${not empty successMessage}">
							<div class="alert alert-success">${successMessage}</div>
						</c:if>
						<c:if test="${not empty errorMessage}">
							<div class="alert alert-danger">${errorMessage}</div>
						</c:if>

						<form
							action="${pageContext.request.contextPath}/customer/edit-profile"
							method="POST">
							<div class="mb-3">
								<label for="firstName" class="form-label">First Name</label> <input
									type="text" class="form-control" id="firstName"
									name="firstName" value="${sessionScope.user.firstName}"
									required>
							</div>
							<div class="mb-3">
								<label for="lastName" class="form-label">Last Name</label> <input
									type="text" class="form-control" id="lastName" name="lastName"
									value="${sessionScope.user.lastName}" required>
							</div>
							<div class="mb-3">
								<label for="phoneNumber" class="form-label">Phone Number</label>
								<input type="tel" class="form-control" id="phoneNumber"
									name="phoneNumber" value="${sessionScope.user.phoneNumber}">
							</div>
							<div class="mb-3">
								<label for="address" class="form-label">Address</label>
								<textarea class="form-control" id="address" name="address"
									rows="3">${sessionScope.user.address}</textarea>
							</div>
							<div class="mb-3">
								<label for="dateOfBirth" class="form-label">Date of
									Birth</label>
								<fmt:formatDate value="${sessionScope.user.dateOfBirth}"
									pattern="yyyy-MM-dd" var="dobFormatted" />
								<input type="date" class="form-control" id="dateOfBirth"
									name="dateOfBirth" value="${dobFormatted}">
							</div>
							<div class="mb-3">
								<label for="newPassword" class="form-label">New Password
									(Optional)</label> <input type="password" class="form-control"
									id="newPassword" name="newPassword">
								<div class="form-text">Leave blank to keep your current
									password.</div>
							</div>

							<hr class="my-4">

							<div class="text-end">
								<a href="${pageContext.request.contextPath}/customer/dashboard"
									class="btn btn-secondary btn-custom">Cancel</a>
								<button type="submit" class="btn btn-success btn-custom">Update
									Profile</button>
							</div>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
