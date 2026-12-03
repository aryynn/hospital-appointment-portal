
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Dashboard | Hospital Appointment Portal</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <nav class="navbar navbar-expand-lg navbar-dark dashboard-navbar">
        <div class="container">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard">
                Hospital Appointment Portal
            </a>

            <a href="${pageContext.request.contextPath}/logout"
               class="btn btn-outline-light btn-sm">
                Logout
            </a>
        </div>
    </nav>

    <div class="dashboard-container">

        <div class="dashboard-heading">
            <h2>Welcome, Patient!</h2>
            <p>Manage your healthcare appointments easily.</p>
        </div>

        <div class="row g-4">

            <!-- View Doctors -->
            <div class="col-md-4">
                <div class="dashboard-card">
                    <h4>View Doctors</h4>

                    <p>
                        Explore the available doctors and their specializations.
                    </p>

                    <a href="${pageContext.request.contextPath}/doctors"
                       class="btn btn-primary">
                        View Doctors
                    </a>
                </div>
            </div>

            <!-- Book Appointment -->
            <div class="col-md-4">
                <div class="dashboard-card">
                    <h4>Book Appointment</h4>

                    <p>
                        Choose a doctor and schedule your appointment.
                    </p>

                    <a href="${pageContext.request.contextPath}/appointments#book"
                       class="btn btn-primary">
                        Book Now
                    </a>
                </div>
            </div>

            <!-- My Appointments -->
            <div class="col-md-4">
                <div class="dashboard-card">
                    <h4>My Appointments</h4>

                    <p>
                        View your upcoming and previous appointments.
                    </p>

                    <a href="${pageContext.request.contextPath}/appointments#myAppointments"
                       class="btn btn-primary">
                        View Appointments
                    </a>
                </div>
            </div>

        </div>

    </div>

</body>
</html>
