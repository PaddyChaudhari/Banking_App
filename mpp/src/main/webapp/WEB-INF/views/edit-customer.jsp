<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Edit Customer</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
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

.card-header {
	background: linear-gradient(90deg, #34495e, #3498db);
	color: #fff;
	font-weight: 600;
	border-top-left-radius: 18px;
	border-top-right-radius: 18px;
	padding: 1rem 1.5rem;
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

	<div class="container mt-5">
		<div class="row justify-content-center">
			<div class="col-md-7">
				<div class="card shadow-sm">
					<div class="card-header">
						<h4>Edit Customer: ${customerToEdit.firstName}
							${customerToEdit.lastName}</h4>
					</div>
					<div class="card-body p-4">
						<form
							action="${pageContext.request.contextPath}/admin/edit-customer"
							method="POST">
							<input type="hidden" name="userId"
								value="${customerToEdit.userId}">

							<div class="row">
								<div class="col-md-6 mb-3">
									<label for="firstName" class="form-label">First Name</label> <input
										type="text" class="form-control" id="firstName"
										name="firstName" value="${customerToEdit.firstName}" required>
								</div>
								<div class="col-md-6 mb-3">
									<label for="lastName" class="form-label">Last Name</label> <input
										type="text" class="form-control" id="lastName" name="lastName"
										value="${customerToEdit.lastName}" required>
								</div>
							</div>

							<div class="mb-3">
								<label for="phoneNumber" class="form-label">Phone Number</label>
								<input type="tel" class="form-control" id="phoneNumber"
									name="phoneNumber" value="${customerToEdit.phoneNumber}">
							</div>

							<div class="mb-3">
								<label for="address" class="form-label">Address</label>
								<textarea class="form-control" id="address" name="address"
									rows="3">${customerToEdit.address}</textarea>
							</div>

							<div class="mb-3">
								<label for="dateOfBirth" class="form-label">Date of
									Birth</label>
								<fmt:formatDate value="${customerToEdit.dateOfBirth}"
									pattern="yyyy-MM-dd" var="dobFormatted" />
								<input type="date" class="form-control" id="dateOfBirth"
									name="dateOfBirth" value="${dobFormatted}">
							</div>

							<div class="text-end mt-4">
								<a
									href="${pageContext.request.contextPath}/admin/view-customers"
									class="btn btn-secondary btn-custom">Cancel</a>
								<button type="submit" class="btn btn-primary btn-custom">Save
									Changes</button>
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
