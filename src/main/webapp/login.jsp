<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Patient Login | Hospital Portal</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Custom CSS -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <div class="login-container">

        <div class="login-card">

            <h2>Hospital Appointment Portal</h2>

            <p class="subtitle">Patient Login</p>

            <c:if test="${not empty error}">
                <div class="alert alert-danger py-2" role="alert">
                    ${error}
                </div>
            </c:if>

            <c:if test="${not empty message}">
                <div class="alert alert-success py-2" role="alert">
                    ${message}
                </div>
            </c:if>

            <form id="loginForm"
                  action="${pageContext.request.contextPath}/login"
                  method="post"
                  novalidate>

                <div class="mb-3">
                    <label for="email" class="form-label">Email Address</label>
                    <input type="email"
                           class="form-control"
                           id="email"
                           name="email"
                           value="${email}"
                           placeholder="Enter your email"
                           required>
                </div>

                <div class="mb-3">
                    <label for="password" class="form-label">Password</label>
                    <input type="password"
                           class="form-control"
                           id="password"
                           name="password"
                           placeholder="Enter your password"
                           required>
                </div>

                <button type="submit" class="btn btn-primary w-100">
                    Login
                </button>

            </form>

            <p class="register-link mt-3 text-center">
                Don't have an account?
                <a href="${pageContext.request.contextPath}/register">
                    Register here
                </a>
            </p>

        </div>

    </div>

    <script>
        (function () {
            const form = document.getElementById("loginForm");
            form.addEventListener("submit", function (event) {
                if (!form.checkValidity()) {
                    event.preventDefault();
                    event.stopPropagation();
                }
                form.classList.add("was-validated");
            });
        })();
    </script>

</body>
</html>