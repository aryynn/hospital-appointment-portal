<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Patient Registration | Hospital Portal</title>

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

            <p class="subtitle">Patient Registration</p>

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

            <div id="passwordMismatchAlert" class="alert alert-danger py-2 d-none" role="alert">
                Passwords do not match.
            </div>

            <form id="registerForm"
                  action="${pageContext.request.contextPath}/register"
                  method="post"
                  novalidate>

                <div class="mb-3">
                    <label for="fullName" class="form-label">
                        Full Name
                    </label>
                    <input type="text"
                           class="form-control"
                           id="fullName"
                           name="fullName"
                           value="${fullName}"
                           placeholder="Enter your full name"
                           required>
                </div>

                <div class="mb-3">
                    <label for="email" class="form-label">
                        Email Address
                    </label>
                    <input type="email"
                           class="form-control"
                           id="email"
                           name="email"
                           value="${email}"
                           placeholder="Enter your email"
                           required>
                </div>

                <div class="mb-3">
                    <label for="phone" class="form-label">
                        Phone Number
                    </label>
                    <input type="tel"
                           class="form-control"
                           id="phone"
                           name="phone"
                           value="${phone}"
                           placeholder="10-digit mobile number"
                           pattern="[0-9]{10}"
                           inputmode="numeric"
                           maxlength="10"
                           required>
                </div>

                <div class="mb-3">
                    <label for="password" class="form-label">
                        Password
                    </label>
                    <input type="password"
                           class="form-control"
                           id="password"
                           name="password"
                           placeholder="Create a password (min. 6 characters)"
                           minlength="6"
                           required>
                </div>

                <div class="mb-3">
                    <label for="confirmPassword" class="form-label">
                        Confirm Password
                    </label>
                    <input type="password"
                           class="form-control"
                           id="confirmPassword"
                           name="confirmPassword"
                           placeholder="Confirm your password"
                           minlength="6"
                           required>
                </div>

                <button type="submit" class="btn btn-primary w-100">
                    Register
                </button>

            </form>

            <p class="register-link mt-3 text-center">
                Already have an account?
                <a href="${pageContext.request.contextPath}/login">
                    Login here
                </a>
            </p>

        </div>

    </div>

    <script>
        (function () {
            const form = document.getElementById("registerForm");
            const passwordInput = document.getElementById("password");
            const confirmPasswordInput = document.getElementById("confirmPassword");
            const mismatchAlert = document.getElementById("passwordMismatchAlert");

            function validatePasswords() {
                if (confirmPasswordInput.value && passwordInput.value !== confirmPasswordInput.value) {
                    confirmPasswordInput.setCustomValidity("Passwords do not match.");
                    return false;
                }
                confirmPasswordInput.setCustomValidity("");
                return true;
            }

            passwordInput.addEventListener("input", function () {
                validatePasswords();
                mismatchAlert.classList.add("d-none");
            });

            confirmPasswordInput.addEventListener("input", function () {
                validatePasswords();
                mismatchAlert.classList.add("d-none");
            });

            form.addEventListener("submit", function (event) {
                const passwordsMatch = validatePasswords();
                if (!passwordsMatch) {
                    mismatchAlert.classList.remove("d-none");
                } else {
                    mismatchAlert.classList.add("d-none");
                }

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