<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Appointments | Hospital Appointment Portal</title>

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
                <a href="${pageContext.request.contextPath}/doctors"
                   class="btn btn-light btn-sm">
                    Doctors
                </a>
                <a href="${pageContext.request.contextPath}/logout"
                   class="btn btn-outline-light btn-sm">
                    Logout
                </a>
            </div>
        </div>
    </nav>

    <div class="dashboard-container">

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

        <c:choose>
            <%-- DOCTOR PORTAL VIEW --%>
            <c:when test="${isDoctor}">
                <div class="appointment-section">
                    <h2 class="section-title">Doctor Portal — Scheduled Appointments</h2>
                    <p class="text-muted mb-3">
                        <c:choose>
                            <c:when test="${not empty doctorProfile}">
                                Logged in as <strong>${doctorProfile.name}</strong> (${doctorProfile.specialization})
                            </c:when>
                            <c:otherwise>
                                Logged in as <strong>${user.fullName}</strong> — make sure your user Full Name matches the doctor's name in the <code>doctors</code> table.
                            </c:otherwise>
                        </c:choose>
                    </p>

                    <div class="table-responsive">
                        <table class="table table-bordered table-hover align-middle">
                            <thead class="table-primary">
                                <tr>
                                    <th>Patient</th>
                                    <th>Reason</th>
                                    <th>Date</th>
                                    <th>Time</th>
                                    <th>Status</th>
                                    <th>Update Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty appointments}">
                                        <c:forEach var="appt" items="${appointments}">
                                            <tr>
                                                <td>${appt.patient.fullName}</td>
                                                <td>${appt.reason}</td>
                                                <td>${appt.appointmentDate}</td>
                                                <td>${appt.appointmentTime}</td>
                                                <td><span class="badge bg-secondary">${appt.status}</span></td>
                                                <td>
                                                    <div class="d-flex flex-wrap gap-1">
                                                        <form action="${pageContext.request.contextPath}/appointments/${appt.id}/status"
                                                              method="post" class="d-inline">
                                                            <input type="hidden" name="status" value="CONFIRMED">
                                                            <button type="submit" class="btn btn-sm btn-success">Confirm</button>
                                                        </form>
                                                        <form action="${pageContext.request.contextPath}/appointments/${appt.id}/status"
                                                              method="post" class="d-inline">
                                                            <input type="hidden" name="status" value="COMPLETED">
                                                            <button type="submit" class="btn btn-sm btn-primary">Complete</button>
                                                        </form>
                                                        <form action="${pageContext.request.contextPath}/appointments/${appt.id}/status"
                                                              method="post" class="d-inline">
                                                            <input type="hidden" name="status" value="CANCELLED">
                                                            <button type="submit" class="btn btn-sm btn-outline-danger">Cancel</button>
                                                        </form>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="6" class="text-center">
                                                No appointments assigned to your schedule yet.
                                            </td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>
            </c:when>

            <%-- PATIENT / ADMIN VIEW --%>
            <c:otherwise>
                <div class="appointment-section" id="book">
                    <h2 class="section-title">Book an Appointment</h2>

                    <form action="${pageContext.request.contextPath}/appointments/book"
                          method="post">

                        <div class="mb-3">
                            <label for="doctorId" class="form-label">
                                Select Doctor
                            </label>

                            <select class="form-select"
                                    id="doctorId"
                                    name="doctorId"
                                    required>

                                <option value="">Choose a doctor</option>

                                <c:forEach var="doc" items="${doctors}">
                                    <option value="${doc.id}">
                                        ${doc.name}
                                        <c:if test="${not empty doc.specialization}">
                                            - ${doc.specialization}
                                        </c:if>
                                    </option>
                                </c:forEach>

                            </select>
                        </div>

                        <div class="mb-3">
                            <label for="appointmentDate" class="form-label">
                                Appointment Date
                            </label>

                            <input type="date"
                                   class="form-control"
                                   id="appointmentDate"
                                   name="appointmentDate"
                                   required>
                        </div>

                        <div class="mb-3">
                            <label for="appointmentTime" class="form-label">
                                Appointment Time
                            </label>

                            <input type="time"
                                   class="form-control"
                                   id="appointmentTime"
                                   name="appointmentTime"
                                   required>
                        </div>

                        <div class="mb-3">
                            <label for="reason" class="form-label">
                                Reason for Visit
                            </label>

                            <textarea class="form-control"
                                      id="reason"
                                      name="reason"
                                      rows="3"
                                      placeholder="Enter reason for appointment"
                                      required></textarea>
                        </div>

                        <button type="submit" class="btn btn-primary w-100">
                            Book Appointment
                        </button>

                    </form>
                </div>

                <div class="appointment-section mt-5" id="myAppointments">
                    <h2 class="section-title">My Appointments</h2>

                    <div class="table-responsive">
                        <table class="table table-bordered table-hover">
                            <thead class="table-primary">
                                <tr>
                                    <th>Doctor</th>
                                    <th>Specialization</th>
                                    <th>Date</th>
                                    <th>Time</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty appointments}">
                                        <c:forEach var="appt" items="${appointments}">
                                            <tr>
                                                <td>${appt.doctor.name}</td>
                                                <td>${appt.doctor.specialization}</td>
                                                <td>${appt.appointmentDate}</td>
                                                <td>${appt.appointmentTime}</td>
                                                <td>${appt.status}</td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="5" class="text-center">
                                                Your appointments will appear here.
                                            </td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>

        <div class="text-center mt-4">
            <a href="${pageContext.request.contextPath}/dashboard"
               class="btn btn-outline-primary">
                Back to Dashboard
            </a>
        </div>

    </div>

</body>
</html>