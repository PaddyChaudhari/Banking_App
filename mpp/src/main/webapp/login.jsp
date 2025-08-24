<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Bank Login</title>

<!-- Bootstrap & Icons -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">

<style>
    body {
        background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        font-family: "Inter", sans-serif;
    }

    .login-card {
        width: 100%;
        max-width: 480px;
        background: #fff;
        border-radius: 18px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        animation: fadeIn 0.9s ease;
    }

    .login-header {
        font-weight: 700;
        text-align: center;
        font-size: 1.7rem;
        color: #1a365d;
    }

    .form-label {
        font-weight: 600;
        color: #2c3e50;
    }

    .form-control, .form-select {
        border-radius: 10px;
        border: 1px solid #dce3eb;
        transition: 0.3s;
    }

    .form-control:focus, .form-select:focus {
        border-color: #1a73e8;
        box-shadow: 0 0 0 0.25rem rgba(26,115,232,0.25);
    }

    .btn-custom {
        background: linear-gradient(90deg, #1a73e8, #004e92);
        border: none;
        border-radius: 12px;
        font-weight: 600;
        padding: 0.75rem;
        transition: all 0.3s ease;
        color: #fff;
    }

    .btn-custom:hover {
        background: linear-gradient(90deg, #004e92, #1a73e8);
        box-shadow: 0 6px 18px rgba(26,115,232,0.35);
        transform: translateY(-2px);
    }

    .nav-pills .nav-link {
        border-radius: 12px;
        font-weight: 600;
        color: #1a365d;
    }

    .nav-pills .nav-link.active {
        background: linear-gradient(90deg, #1a73e8, #004e92);
        color: #fff;
        box-shadow: 0 4px 12px rgba(26,115,232,0.4);
    }

    .alert {
        border-radius: 12px;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: scale(0.95); }
        to { opacity: 1; transform: scale(1); }
    }
</style>
</head>
<body>
    <div class="card login-card">
        <div class="card-body p-4">
            <h3 class="login-header mb-4"><i class="fas fa-building-columns me-2"></i> Bank Login</h3>

            <!-- Success Message -->
            <c:if test="${param.logout == 'true'}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="fas fa-check-circle"></i> You have been logged out successfully.
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <!-- Error Message -->
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="fas fa-exclamation-triangle"></i> ${errorMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <!-- Nav Tabs -->
            <ul class="nav nav-pills mb-4 justify-content-center" id="loginTab" role="tablist">
                <li class="nav-item">
                    <button class="nav-link active" id="password-tab" data-bs-toggle="pill" data-bs-target="#passwordPane" type="button">
                        <i class="fas fa-lock me-1"></i> Password Login
                    </button>
                </li>
                <li class="nav-item">
                    <button class="nav-link" id="mpin-tab" data-bs-toggle="pill" data-bs-target="#mpinPane" type="button">
                        <i class="fas fa-key me-1"></i> MPIN Login
                    </button>
                </li>
            </ul>

            <!-- Tab Content -->
            <div class="tab-content" id="loginTabContent">
                <!-- Password Login -->
                <div class="tab-pane fade show active" id="passwordPane">
                    <form action="${pageContext.request.contextPath}/login" method="POST">
                        <input type="hidden" name="loginType" value="password" />
                        <div class="mb-3">
                            <label class="form-label"><i class="fa fa-envelope me-1"></i> Email Address</label>
                            <input type="email" class="form-control" name="email" placeholder="Enter your email" required />
                        </div>
                        <div class="mb-3">
                            <label class="form-label"><i class="fa fa-lock me-1"></i> Password</label>
                            <input type="password" class="form-control" name="password" placeholder="Enter your password" required />
                        </div>
                        <div class="mb-4">
                            <label class="form-label"><i class="fa fa-user me-1"></i> Login As</label>
                            <select class="form-select" name="role" required>
                                <option value="CUSTOMER" selected>Customer</option>
                                <option value="ADMIN">Admin</option>
                            </select>
                        </div>
                        <div class="d-grid">
                            <button type="submit" class="btn btn-custom">Login</button>
                        </div>
                    </form>
                </div>

                <!-- MPIN Login -->
                <div class="tab-pane fade" id="mpinPane">
                    <form action="${pageContext.request.contextPath}/login" method="POST">
                        <input type="hidden" name="loginType" value="mpin" />
                        <div class="mb-3">
                            <label class="form-label"><i class="fa fa-envelope me-1"></i> Email Address</label>
                            <input type="email" class="form-control" name="email" placeholder="Enter your email" required />
                        </div>
                        <div class="mb-3">
                            <label class="form-label"><i class="fa fa-key me-1"></i> MPIN (6 digits)</label>
                            <input type="text" class="form-control" name="mpin" pattern="\\d{6}" maxlength="6" placeholder="Enter your MPIN" required />
                        </div>
                        <div class="mb-4">
                            <label class="form-label"><i class="fa fa-user me-1"></i> Login As</label>
                            <select class="form-select" name="role" required>
                                <option value="CUSTOMER" selected>Customer</option>
                                <option value="ADMIN">Admin</option>
                            </select>
                        </div>
                        <div class="d-grid">
                            <button type="submit" class="btn btn-custom">Login with MPIN</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
