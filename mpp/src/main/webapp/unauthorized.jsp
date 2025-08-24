<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Access Denied</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container text-center mt-5">
    <div class="alert alert-danger p-5">
        <h1 class="display-4"><i class="fas fa-exclamation-triangle"></i> Access Denied</h1>
        <p class="lead">You do not have the necessary permissions to view this page.</p>
        <hr>
        <p>Please log in with the appropriate account to continue.</p>
        <a href="${pageContext.request.contextPath}/login.jsp" class="btn btn-primary">Go to Login Page</a>
    </div>
</body>
</html>