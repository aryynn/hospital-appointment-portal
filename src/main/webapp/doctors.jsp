<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Available Doctors | Hospital Appointment Portal</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <nav class="navbar navbar-dark dashboard-navbar">
        <div class="container">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard">
                Hospital Appointment Portal
            </a>

            <div class="d-flex gap-2">
                <a href="${pageContext.request.contextPath}/appointments"
                   class="btn btn-light btn-sm">
                    Appointments
                </a>
                <a href="${pageContext.request.contextPath}/logout"
                   class="btn btn-outline-light btn-sm">
                    Logout
                </a>
            </div>
        </div>
    </nav>

    <div class="dashboard-container">

        <div class="dashboard-heading d-flex flex-wrap justify-content-between align-items-center gap-2">
            <div>
                <h2>Available Doctors</h2>
                <p class="mb-0">
                    <c:choose>
                        <c:when test="${isAdmin}">
                            Browse specialists or add a new doctor to the portal.
                        </c:when>
                        <c:otherwise>
                            Choose a doctor based on your healthcare needs.
                        </c:otherwise>
                    </c:choose>
                </p>
            </div>

            <c:if test="${isAdmin}">
                <button class="btn btn-outline-primary"
                        type="button"
                        data-bs-toggle="collapse"
                        data-bs-target="#addDoctorCollapse"
                        aria-expanded="false"
                        aria-controls="addDoctorCollapse">
                    + Add Doctor
                </button>
            </c:if>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger py-2 mt-3" role="alert">
                ${error}
            </div>
        </c:if>

        <c:if test="${not empty message}">
            <div class="alert alert-success py-2 mt-3" role="alert">
                ${message}
            </div>
        </c:if>

        <!-- Admin-Only Add Doctor Form -->
        <c:if test="${isAdmin}">
            <div class="collapse mt-3" id="addDoctorCollapse">
                <div class="dashboard-card mb-4">
                    <h5 class="mb-3">Add New Doctor</h5>

                    <form action="${pageContext.request.contextPath}/doctors" method="post">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label for="name" class="form-label">Doctor Name</label>
                                <input type="text"
                                       class="form-control"
                                       id="name"
                                       name="name"
                                       placeholder="e.g. Dr. Meera Kulkarni"
                                       required>
                            </div>

                            <div class="col-md-6">
                                <label for="specialization" class="form-label">Specialization</label>
                                <input type="text"
                                       class="form-control"
                                       id="specialization"
                                       name="specialization"
                                       placeholder="e.g. Cardiology"
                                       required>
                            </div>

                            <div class="col-md-4">
                                <label for="department" class="form-label">Department</label>
                                <input type="text"
                                       class="form-control"
                                       id="department"
                                       name="department"
                                       placeholder="e.g. Heart Care">
                            </div>

                            <div class="col-md-4">
                                <label for="consultationFee" class="form-label">Consultation Fee</label>
                                <input type="number"
                                       step="0.01"
                                       min="0"
                                       class="form-control"
                                       id="consultationFee"
                                       name="consultationFee"
                                       placeholder="e.g. 500">
                            </div>

                            <div class="col-md-4">
                                <label for="availability" class="form-label">Availability</label>
                                <input type="text"
                                       class="form-control"
                                       id="availability"
                                       name="availability"
                                       placeholder="e.g. Mon-Fri 10:00-14:00">
                            </div>
                        </div>

                        <div class="mt-3 text-end">
                            <button type="submit" class="btn btn-primary">
                                Save Doctor
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </c:if>

        <!-- Filter by Specialization -->
        <form action="${pageContext.request.contextPath}/doctors"
              method="get"
              class="row g-2 align-items-center my-3">
            <div class="col-sm-8 col-md-6">
                <input type="text"
                       class="form-control"
                       name="specialization"
                       value="${specialization}"
                       placeholder="Filter by specialization (e.g. Cardiology, Dermatology)">
            </div>
            <div class="col-auto">
                <button type="submit" class="btn btn-primary">Filter</button>
                <a href="${pageContext.request.contextPath}/doctors"
                   class="btn btn-outline-secondary">Reset</a>
            </div>
        </form>

        <!-- Dynamic Doctor Cards -->
        <div class="row g-4 mt-1">
            <c:choose>
                <c:when test="${not empty doctors}">
                    <c:forEach var="doc" items="${doctors}">
                        <div class="col-md-4">
                            <div class="dashboard-card h-100 d-flex flex-column justify-content-between">
                                <div>
                                    <h4>${doc.name}</h4>
                                    <p class="mb-1"><strong>Specialization:</strong> ${doc.specialization}</p>

                                    <c:if test="${not empty doc.department}">
                                        <p class="mb-1"><strong>Department:</strong> ${doc.department}</p>
                                    </c:if>

                                    <c:if test="${not empty doc.availability}">
                                        <p class="mb-1"><strong>Availability:</strong> ${doc.availability}</p>
                                    </c:if>

                                    <c:if test="${not empty doc.consultationFee}">
                                        <p class="mb-3"><strong>Fee:</strong> &#8377;${doc.consultationFee}</p>
                                    </c:if>
                                </div>

                                <a href="${pageContext.request.contextPath}/appointments"
                                   class="btn btn-primary mt-2">
                                    Book Appointment
                                </a>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="col-12">
                        <div class="dashboard-card text-center">
                            <p class="mb-0">No doctors found for the selected filter.</p>
                        </div>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="text-center mt-4">
            <a href="${pageContext.request.contextPath}/dashboard"
               class="btn btn-outline-primary">
                Back to Dashboard
            </a>
        </div>

    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>