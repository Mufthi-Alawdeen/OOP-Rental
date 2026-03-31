<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.RideBooking" %>
<%@ page import="model.Bike" %>
<%@ page import="model.User" %>
<%
    if(session.getAttribute("currentUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    User currentUser = (User) session.getAttribute("currentUser");
    if("ADMIN".equalsIgnoreCase(currentUser.getRole())) {
        response.sendRedirect("users");
        return;
    }
    boolean operator = "OPERATOR".equalsIgnoreCase(currentUser.getRole());
    List<RideBooking> rideBookings = (List<RideBooking>) request.getAttribute("rideBookings");
    List<Bike> bikes = (List<Bike>) request.getAttribute("bikes");
%>
<html>
<head>
    <title>Ride Bookings - Bike Rental and Ride-Sharing Platform</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(180deg, #f0fdf4 0%, #f8fafc 100%); }
        .bike-card, .booking-table-card {
            border: 0;
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 18px 40px rgba(32, 52, 89, 0.10);
        }
        .bike-banner {
            background: linear-gradient(135deg, #059669 0%, #2563eb 100%);
            color: #fff;
            padding: 1rem 1.25rem;
        }
        .bike-meta { font-size: 0.92rem; color: #5c6b7a; }
    </style>
</head>
<body class="bg-light">
<div class="container mt-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2><%= operator ? "Ride Booking Overview" : "My Rides" %></h2>
            <p class="text-muted mb-0">
                <%= operator ? "See every bike booking request across the fleet." : "Choose a bike and manage your rental rides." %>
            </p>
        </div>
        <div class="d-flex gap-2">
            <% if(operator) { %>
            <a href="bikes" class="btn btn-outline-primary">Manage Bikes</a>
            <% } %>
            <a href="logout" class="btn btn-danger">Logout</a>
        </div>
    </div>

    <% if(!operator) { %>
    <div class="mb-4">
        <div class="mb-3">
            <h4 class="mb-1">Available Bikes</h4>
            <p class="text-muted mb-0">Browse bikes and request a ride directly from each card.</p>
        </div>

        <div class="row g-4">
            <%
                if(bikes != null && !bikes.isEmpty()) {
                    for(Bike bike : bikes) {
            %>
            <div class="col-lg-6">
                <div class="card bike-card">
                    <div class="bike-banner">
                        <div class="d-flex justify-content-between align-items-start">
                            <div>
                                <h5 class="mb-1"><%= bike.getBikeName() %></h5>
                                <div class="small opacity-75">Bike ID: <%= bike.getId() %></div>
                            </div>
                            <span class="badge bg-light text-dark"><%= bike.getStatus() %></span>
                        </div>
                    </div>
                    <div class="card-body p-4">
                        <div class="bike-meta mb-3">
                            <div><strong>Type:</strong> <%= bike.getBikeType() %></div>
                            <div><strong>Station:</strong> <%= bike.getStation() %></div>
                            <div><strong>Rate:</strong> $<%= bike.getHourlyRate() %>/hour</div>
                            <div><strong>Operator:</strong> <%= bike.getOperator() %></div>
                        </div>

                        <form action="addRideBooking" method="post" class="row g-2">
                            <input type="hidden" name="bikeId" value="<%= bike.getId() %>">
                            <div class="col-md-4">
                                <label class="form-label mb-1">Hours</label>
                                <input type="number" name="durationHours" class="form-control" min="1" value="1" required>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label mb-1">Pickup</label>
                                <input type="text" name="pickupPoint" class="form-control" placeholder="Pickup point" required>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label mb-1">Drop-off</label>
                                <input type="text" name="dropPoint" class="form-control" placeholder="Drop-off point" required>
                            </div>
                            <div class="col-12">
                                <button type="submit" class="btn btn-success w-100">Book This Ride</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
            <%
                    }
                } else {
            %>
            <div class="col-12">
                <div class="alert alert-secondary mb-0">No bikes are available yet.</div>
            </div>
            <% } %>
        </div>
    </div>
    <% } %>

    <div class="card booking-table-card">
        <div class="card-header bg-primary text-white">
            <h5 class="mb-0"><%= operator ? "All Ride Bookings" : "Your Ride Bookings" %></h5>
        </div>
        <div class="card-body">
            <table class="table table-striped align-middle">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Bike ID</th>
                    <th>Bike</th>
                    <th>User</th>
                    <th>Hours</th>
                    <th>Pickup</th>
                    <th>Drop-off</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <%
                    if(rideBookings != null && !rideBookings.isEmpty()) {
                        for(RideBooking booking : rideBookings) {
                %>
                <tr>
                    <td><%= booking.getId() %></td>
                    <td><%= booking.getBikeId() %></td>
                    <td><%= booking.getBikeName() %></td>
                    <td><%= booking.getUsername() %></td>
                    <td><%= booking.getDurationHours() %></td>
                    <td><%= booking.getPickupPoint() %></td>
                    <td><%= booking.getDropPoint() %></td>
                    <td><%= booking.getStatus() %></td>
                    <td>
                        <a href="edit-ride-booking.jsp?id=<%= booking.getId() %>" class="btn btn-warning btn-sm">Edit</a>
                        <a href="deleteRideBooking?id=<%= booking.getId() %>" class="btn btn-danger btn-sm" onclick="return confirm('Delete this ride booking?')">Delete</a>
                    </td>
                </tr>
                <%
                        }
                    } else {
                %>
                <tr>
                    <td colspan="9" class="text-center">No ride bookings found.</td>
                </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>
