<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>New Transaction</title>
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

.navbar {
	background: linear-gradient(90deg, #2c3e50, #3498db);
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
}

.navbar-brand {
	font-weight: 700;
	letter-spacing: 1px;
}

.card {
	border-radius: 18px;
	transition: transform 0.3s ease, box-shadow 0.3s ease, background 0.5s
		ease;
	animation: fadeInUp 0.7s ease;
	background: linear-gradient(90deg, #2c3e50, #3498db);
	/* match navbar gradient */
	color: #fff;
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
}

.card:hover {
	transform: translateY(-6px);
	box-shadow: 0 14px 35px rgba(0, 0, 0, 0.25);
}

.card-title {
	font-weight: 600;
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

.alert i {
	margin-right: 0.5rem;
}

#transactionHeadingBox {
	padding: 20px;
	border-radius: 12px;
	background: linear-gradient(90deg, #2c3e50, #3498db);
	/* same as navbar */
	color: #fff;
	text-align: center;
	font-weight: 600;
	font-size: 1.8rem;
	margin-bottom: 20px;
	animation: fadeInDown 0.7s ease;
	box-shadow: 0 6px 15px rgba(0, 0, 0, 0.15);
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
</style>
</head>
<body>

	<nav class="navbar navbar-expand-lg navbar-dark shadow-sm">
		<div class="container-fluid">
			<a class="navbar-brand"
				href="${pageContext.request.contextPath}/customer/dashboard"> <i
				class="fas fa-university"></i> BankingApp
			</a>
		</div>
	</nav>

	<div class="container mt-5">
		<div id="transactionHeadingBox">Make a New Transaction</div>

		<div class="row justify-content-center">
			<div class="col-md-8 col-lg-6">
				<div class="card shadow-sm">
					<div class="card-body p-4">
						<c:if test="${not empty successMessage}">
							<div class="alert alert-success" role="alert">
								<i class="fas fa-check-circle text-success"></i>
								${successMessage}
							</div>
						</c:if>

						<c:if test="${not empty errorMessage}">
							<div class="alert alert-danger" role="alert">
								<i class="fas fa-exclamation-triangle text-danger"></i>
								${errorMessage}
							</div>
						</c:if>

						<form
							action="${pageContext.request.contextPath}/customer/transaction"
							method="POST">
							<div class="mb-3">
								<label for="type" class="form-label">Transaction Type</label> <select
									class="form-select" id="type" name="type" required>
									<option value="TRANSFER" selected>Transfer</option>
									<option value="CREDIT">Credit (Deposit)</option>
								</select>
							</div>

							<div class="mb-3">
								<label for="amount" class="form-label">Amount</label> <input
									type="number" class="form-control" id="amount" name="amount"
									step="0.01" min="0.01" required>
							</div>

							<div class="mb-3" id="receiverAccountSection">
								<label for="receiverAccountNumber" class="form-label">Receiver's
									Account Number</label> <input type="text" class="form-control"
									id="receiverAccountNumber" name="receiverAccountNumber"
									required>
							</div>

							<hr class="my-4">

							<div class="d-grid">
								<button type="submit" class="btn btn-success btn-custom">
									<i class="fas fa-check-circle"></i> Submit Transaction
								</button>
							</div>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>

	<script>
		const typeSelect = document.getElementById('type');
		const receiverSection = document
				.getElementById('receiverAccountSection');
		const receiverInput = document.getElementById('receiverAccountNumber');

		typeSelect.addEventListener('change', function() {
			if (this.value === 'TRANSFER') {
				receiverSection.style.display = 'block';
				receiverInput.required = true;
			} else {
				receiverSection.style.display = 'none';
				receiverInput.required = false;
			}
		});

		// Initialize visibility
		if (typeSelect.value !== 'TRANSFER') {
			receiverSection.style.display = 'none';
		}
	</script>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
