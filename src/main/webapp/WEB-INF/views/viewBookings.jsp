<%@page import="java.util.Map"%>
<%@ page import="java.util.*, com.r3sys.model.Booking" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>All Bookings Management</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    
    body {
        background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%);
        min-height: 100vh;
        color: #333;
        padding: 20px;
    }
    
    .container {
        max-width: 1200px;
        margin: 0 auto;
        background: white;
        border-radius: 16px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        padding: 30px;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }
    
    .container:hover {
        transform: translateY(-5px);
        box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
    }
    
    .page-header {
        text-align: center;
        margin-bottom: 40px;
        padding-bottom: 20px;
        border-bottom: 2px solid #eaeaea;
    }
    
    .page-header h1 {
        color: #1a2a6c;
        font-size: 2.5rem;
        font-weight: 700;
        margin-bottom: 10px;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 15px;
    }
    
    .page-header p {
        color: #666;
        font-size: 1.1rem;
        max-width: 600px;
        margin: 0 auto;
    }
    
    .header-actions {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 30px;
        background: #f8f9ff;
        padding: 20px;
        border-radius: 12px;
        border-left: 4px solid #1a2a6c;
    }
    
    .search-form {
        display: flex;
        gap: 15px;
        align-items: center;
    }
    
    .search-form input {
        padding: 12px 18px;
        border: 2px solid #e1e5ee;
        border-radius: 10px;
        font-size: 15px;
        transition: all 0.3s ease;
        background-color: white;
        width: 300px;
    }
    
    .search-form input:focus {
        outline: none;
        border-color: #1a2a6c;
        box-shadow: 0 0 0 3px rgba(26, 42, 108, 0.1);
    }
    
    .search-form button {
        padding: 12px 25px;
        background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
        color: white;
        border: none;
        border-radius: 10px;
        font-size: 15px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 4px 15px rgba(26, 42, 108, 0.3);
        display: flex;
        align-items: center;
        gap: 8px;
    }
    
    .search-form button:hover {
        background: linear-gradient(135deg, #2a3a7c, #3a4a8c);
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(26, 42, 108, 0.4);
    }
    
    .export-btn {
        padding: 12px 25px;
        background: linear-gradient(135deg, #2e7d32, #4caf50);
        color: white;
        border: none;
        border-radius: 10px;
        font-size: 15px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 4px 15px rgba(46, 125, 50, 0.3);
        display: flex;
        align-items: center;
        gap: 8px;
        text-decoration: none;
    }
    
    .export-btn:hover {
        background: linear-gradient(135deg, #4caf50, #66bb6a);
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(46, 125, 50, 0.4);
    }
    
    .booking-table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        border-radius: 12px;
        overflow: hidden;
    }
    
    .booking-table th {
        background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
        color: white;
        padding: 18px 15px;
        text-align: left;
        font-weight: 600;
        font-size: 16px;
    }
    
    .booking-table td {
        padding: 16px 15px;
        border-bottom: 1px solid #eaeaea;
        transition: background 0.3s ease;
    }
    
    .booking-table tr:hover td {
        background: #f8f9ff;
    }
    
    .booking-table tr:last-child td {
        border-bottom: none;
    }
    
    .booking-id {
        font-weight: 600;
        color: #1a2a6c;
        font-size: 16px;
    }
    
    .customer-info {
        display: flex;
        align-items: center;
        gap: 10px;
    }
    
    .customer-avatar {
        width: 40px;
        height: 40px;
        background: linear-gradient(135deg, #4dabf7, #1a2a6c);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        font-size: 1rem;
        font-weight: 600;
    }
    
    .customer-name {
        font-weight: 500;
        color: #333;
    }
    
    .event-name {
        font-weight: 500;
        color: #333;
    }
    
    .seats-count {
        display: flex;
        align-items: center;
        gap: 8px;
        font-weight: 500;
    }
    
    .amount {
        font-weight: 700;
        color: #1a2a6c;
        font-size: 16px;
    }
    
    .status {
        padding: 6px 12px;
        border-radius: 20px;
        font-size: 13px;
        font-weight: 600;
        text-align: center;
        display: inline-block;
    }
    
    .status-booked {
        background: #e7f5e9;
        color: #2e7d32;
    }
    
    .status-cancelled {
        background: #ffeaea;
        color: #c62828;
    }
    
    .status-completed {
        background: #e3f2fd;
        color: #1565c0;
    }
    
    .status-pending {
        background: #fff3e0;
        color: #ef6c00;
    }
    
    .booking-date {
        color: #666;
        font-size: 14px;
    }
    
    .empty-state {
        text-align: center;
        padding: 60px 20px;
        color: #666;
    }
    
    .empty-state i {
        font-size: 4rem;
        color: #ddd;
        margin-bottom: 20px;
    }
    
    .empty-state h3 {
        font-size: 1.5rem;
        margin-bottom: 10px;
        color: #888;
    }
    
    .empty-state p {
        font-size: 1rem;
        max-width: 400px;
        margin: 0 auto 25px;
    }
    
    .stats-bar {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 15px;
        margin-bottom: 30px;
    }
    
    .stat-card {
        background: white;
        border-radius: 10px;
        padding: 20px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
        text-align: center;
        border-left: 4px solid #1a2a6c;
        transition: transform 0.3s ease;
    }
    
    .stat-card:hover {
        transform: translateY(-5px);
    }
    
    .stat-card h3 {
        font-size: 2rem;
        color: #1a2a6c;
        margin-bottom: 5px;
    }
    
    .stat-card p {
        color: #666;
        font-weight: 500;
    }
    
    .filters {
        display: flex;
        gap: 15px;
        margin-bottom: 20px;
        flex-wrap: wrap;
    }
    
    .filter-select {
        padding: 10px 15px;
        border: 2px solid #e1e5ee;
        border-radius: 8px;
        font-size: 14px;
        background: white;
        cursor: pointer;
        transition: all 0.3s ease;
    }
    
    .filter-select:focus {
        outline: none;
        border-color: #1a2a6c;
    }
    
    @media (max-width: 768px) {
        .container {
            padding: 20px 15px;
        }
        
        .page-header h1 {
            font-size: 2rem;
        }
        
        .header-actions {
            flex-direction: column;
            gap: 15px;
            align-items: stretch;
        }
        
        .search-form {
            width: 100%;
        }
        
        .search-form input {
            width: 100%;
        }
        
        .booking-table {
            display: block;
            overflow-x: auto;
        }
        
        .booking-table th,
        .booking-table td {
            padding: 12px 8px;
        }
        
        .filters {
            flex-direction: column;
        }
        .rupee-icon {
    font-family: 'Font Awesome 5 Free';
    font-weight: 900;
    margin-right: 4px;
}

.rupee-icon:before {
    content: "\f156"; /* Unicode for fa-rupee-sign */
}
    }
</style>
</head>
<body>
<div class="container">
    <div class="page-header">
        <h1><i class="fas fa-ticket-alt"></i> All Bookings</h1>
        <p>Manage and monitor all customer bookings</p>
    </div>

    <%
        List<Booking> allBookings = (List<Booking>) request.getAttribute("bookingList");
        if (allBookings != null && !allBookings.isEmpty()) {
    %>
    
    <div class="stats-bar">
        <div class="stat-card">
            <h3><%= allBookings.size() %></h3>
            <p>Total Bookings</p>
        </div>
        <div class="stat-card">
            <%
                int activeBookings = 0;
                for (Booking b : allBookings) {
                    if ("Booked".equalsIgnoreCase(b.getStatus())) {
                        activeBookings++;
                    }
                }
            %>
            <h3><%= activeBookings %></h3>
            <p>Active Bookings</p>
        </div>
        <div class="stat-card">
            <%
                double totalRevenue = 0.0;
                for (Booking b : allBookings) {
                    if (!"Cancelled".equalsIgnoreCase(b.getStatus())) {
                        totalRevenue += b.getTotalAmount();
                    }
                }
            %>
            <h3><i class="fas fa-rupee-sign"></i><%= String.format("%.2f ", totalRevenue) %></h3>
            <p>Total Revenue</p>
        </div>
        <div class="stat-card">
            <%
                int cancelledBookings = 0;
                for (Booking b : allBookings) {
                    if ("Cancelled".equalsIgnoreCase(b.getStatus())) {
                        cancelledBookings++;
                    }
                }
            %>
            <h3><%= cancelledBookings %></h3>
            <p>Cancelled Bookings</p>
        </div>
    </div>

    <% } %>

    <div class="header-actions">
        <form action="searchBookings" method="get" class="search-form">
            <input type="text" name="keyword" placeholder="Search by booking ID, customer, or event...">
            <button type="submit">
                <i class="fas fa-search"></i> Search
            </button>
        </form>
        
        <a href="#" class="export-btn" onclick="exportBookings()">
            <i class="fas fa-download"></i> Export Report
        </a>
    </div>

    <div class="filters">
        <select class="filter-select" onchange="filterByStatus(this.value)">
            <option value="">All Status</option>
            <option value="Booked">Booked</option>
            <option value="Cancelled">Cancelled</option>
            <option value="Completed">Completed</option>
        </select>
        
        <select class="filter-select" onchange="sortBookings(this.value)">
            <option value="">Sort By</option>
            <option value="date">Booking Date</option>
            <option value="amount">Total Amount</option>
            <option value="seats">Seats Booked</option>
        </select>
    </div>

    <table class="booking-table">
        <thead>
            <tr>
                <th>Booking ID</th>
                <th>Customer</th>
                <th>Event</th>
                <th>Seats Booked</th>
                <th>Total Amount</th>
                <th>Status</th>
                <th>Booking Date</th>
            </tr>
        </thead>
        <tbody>
            <%
                if(allBookings != null && !allBookings.isEmpty()){
                    for(Booking b : allBookings){
                        String statusClass = "status-booked";
                        if ("Cancelled".equalsIgnoreCase(b.getStatus())) {
                            statusClass = "status-cancelled";
                        } else if ("Completed".equalsIgnoreCase(b.getStatus())) {
                            statusClass = "status-completed";
                        } else if ("Pending".equalsIgnoreCase(b.getStatus())) {
                            statusClass = "status-pending";
                        }
            %>
            <tr>
                <td>
                    <div class="booking-id">#<%= b.getId() %></div>
                </td>
                <td>
                    <div class="customer-info">
                        <div class="customer-avatar">
                            <i class="fas fa-user"></i>
                        </div>
                        <div class="customer-name">
                            Customer #<%= b.getCustomerId() %>
                        </div>
                    </div>
                </td>
                <td>
                    <div class="event-name">
                        <i class="fas fa-calendar"></i> Event #<%= b.getEventId() %>
                    </div>
                </td>
                <td>
                    <div class="seats-count">
                        <i class="fas fa-chair"></i> <%= b.getSeatsBooked() %>
                    </div>
                </td>
               <<td class="amount">
    <span class="rupee-icon"></span><%= b.getTotalAmount() %>
</td>
                <td>
                    <span class="status <%= statusClass %>">
                        <%= b.getStatus() %>
                    </span>
                </td>
                <td class="booking-date"><%= b.getBookingDate() %></td>
            </tr>
            <%  } 
                } else { %>
            <tr>
                <td colspan="7">
                    <div class="empty-state">
                        <i class="fas fa-ticket-alt"></i>
                        <h3>No Bookings Found</h3>
                        <p>No bookings have been made yet. Bookings will appear here once customers start making reservations.</p>
                    </div>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>
</div>

<script>
    function filterByStatus(status) {
        // This would typically make an AJAX call to filter bookings
        console.log('Filtering by status:', status);
        // For now, we'll just show an alert
        if (status) {
            alert('Filtering bookings by status: ' + status);
        } else {
            alert('Showing all bookings');
        }
    }
    
    function sortBookings(sortBy) {
        // This would typically make an AJAX call to sort bookings
        console.log('Sorting by:', sortBy);
        // For now, we'll just show an alert
        if (sortBy) {
            alert('Sorting bookings by: ' + sortBy);
        }
    }
    
    function exportBookings() {
        alert('Exporting bookings report...');
        
    }
    
    document.querySelectorAll('.booking-table tr').forEach(row => {
        row.addEventListener('mouseenter', function() {
            this.style.cursor = 'pointer';
        });
        
        row.addEventListener('click', function() {
            const bookingId = this.querySelector('.booking-id').textContent.replace('#', '');
            alert('Viewing details for booking: ' + bookingId);
        });
    });
</script>
</body>
</html>