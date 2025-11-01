<%@ page import="java.util.List, com.r3sys.model.Event" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Events Management</title>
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
        max-width: 1400px;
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
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 40px;
        padding-bottom: 20px;
        border-bottom: 2px solid #eaeaea;
    }
    
    .page-header h1 {
        color: #1a2a6c;
        font-size: 2.5rem;
        font-weight: 700;
        display: flex;
        align-items: center;
        gap: 15px;
    }
    
    .add-event-btn {
        padding: 14px 30px;
        background: linear-gradient(135deg, #2e7d32, #4caf50);
        color: white;
        border: none;
        border-radius: 10px;
        font-size: 16px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 4px 15px rgba(46, 125, 50, 0.3);
        display: flex;
        align-items: center;
        gap: 8px;
        text-decoration: none;
    }
    
    .add-event-btn:hover {
        background: linear-gradient(135deg, #4caf50, #66bb6a);
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(46, 125, 50, 0.4);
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
    
    .events-table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        border-radius: 12px;
        overflow: hidden;
    }
    
    .events-table th {
        background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
        color: white;
        padding: 18px 12px;
        text-align: left;
        font-weight: 600;
        font-size: 15px;
    }
    
    .events-table td {
        padding: 16px 12px;
        border-bottom: 1px solid #eaeaea;
        transition: background 0.3s ease;
    }
    
    .events-table tr:hover td {
        background: #f8f9ff;
    }
    
    .events-table tr:last-child td {
        border-bottom: none;
    }
    
    .event-id {
        font-weight: 600;
        color: #1a2a6c;
        font-size: 14px;
    }
    
    .event-name {
        font-weight: 600;
        color: #333;
        font-size: 15px;
    }
    
    .category-badge {
        display: inline-block;
        padding: 4px 12px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: 600;
        text-align: center;
    }
    
    .category-movie {
        background: #e3f2fd;
        color: #1565c0;
    }
   
    .category-concert {
        background: #f3e5f5;
        color: #7b1fa2;
    }
     
     .category-workshop {
        background: #ffe7c7;
        color: #accddd;
    }
    
    
    .category-travel {
        background: #e8f5e9;
        color: #2e7d32;
    }
    
    .venue {
        color: #666;
        font-size: 14px;
        display: flex;
        align-items: center;
        gap: 6px;
    }
    
    .date-time {
        display: flex;
        flex-direction: column;
        gap: 4px;
        font-size: 14px;
    }
    
    .date {
        font-weight: 600;
        color: #333;
    }
    
    .time {
        color: #666;
    }
    
    .price {
        font-weight: 700;
        color: #1a2a6c;
        font-size: 15px;
    }
    
    .seats-info {
        display: flex;
        flex-direction: column;
        gap: 4px;
        font-size: 14px;
    }
    
    .total-seats {
        color: #333;
        font-weight: 500;
    }
    
    .booked-seats {
        color: #666;
        font-size: 13px;
    }
    
    .status {
        padding: 6px 12px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: 600;
        text-align: center;
        display: inline-block;
    }
    
    .status-active {
        background: #e7f5e9;
        color: #2e7d32;
    }
    
    .status-closed {
        background: #f5f5f5;
        color: #757575;
    }
    
    .status-cancelled {
        background: #ffeaea;
        color: #c62828;
    }
    
    .action-buttons {
        display: flex;
        gap: 8px;
    }
    
    .btn {
        padding: 8px 16px;
        border: none;
        border-radius: 8px;
        font-size: 13px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        display: inline-flex;
        align-items: center;
        gap: 6px;
        text-decoration: none;
    }
    
    .btn-edit {
        background: #e3f2fd;
        color: #1565c0;
        border: 1px solid #bbdefb;
    }
    
    .btn-edit:hover {
        background: #1565c0;
        color: white;
        transform: translateY(-2px);
    }
    
    .btn-delete {
        background: #ffebee;
        color: #c62828;
        border: 1px solid #ffcdd2;
    }
    
    .btn-delete:hover {
        background: #c62828;
        color: white;
        transform: translateY(-2px);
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
    
    @media (max-width: 1200px) {
        .events-table {
            display: block;
            overflow-x: auto;
        }
        
        .events-table th,
        .events-table td {
            padding: 12px 8px;
            font-size: 14px;
        }
        
        .action-buttons {
            flex-direction: column;
        }
        
        .btn {
            justify-content: center;
            font-size: 12px;
            padding: 6px 12px;
        }
    }
    
    @media (max-width: 768px) {
        .container {
            padding: 20px 15px;
        }
        
        .page-header {
            flex-direction: column;
            gap: 15px;
            text-align: center;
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
        
        .filters {
            flex-direction: column;
        }
    }
</style>
</head>
<body>
<div class="container">
    <div class="page-header">
        <h1><i class="fas fa-calendar-alt"></i> Events Management</h1>
        <a href="addEvent" class="add-event-btn">
            <i class="fas fa-plus"></i> Add New Event
        </a>
    </div>

    <%
        List<Event> events = (List<Event>) request.getAttribute("eventList");
        if (events != null && !events.isEmpty()) {
    %>
    
    <div class="stats-bar">
        <div class="stat-card">
            <h3><%= events.size() %></h3>
            <p>Total Events</p>
        </div>
        <div class="stat-card">
            <%
                int activeEvents = 0;
                for (Event e : events) {
                    if ("Active".equals(e.getStatus())) {
                        activeEvents++;
                    }
                }
            %>
            <h3><%= activeEvents %></h3>
            <p>Active Events</p>
        </div>
        <div class="stat-card">
            <%
                int totalSeats = 0;
                int bookedSeats = 0;
                for (Event e : events) {
                    totalSeats += e.getTotalSeats();
                    bookedSeats += e.getBookedSeats();
                }
                int occupancyRate = totalSeats > 0 ? (bookedSeats * 100) / totalSeats : 0;
            %>
            <h3><%= occupancyRate %>%</h3>
            <p>Occupancy Rate</p>
        </div>
        <div class="stat-card">
    <%
        double totalRevenue = 0.0;
        for (Event e : events) {
            totalRevenue += e.getPrice() * e.getBookedSeats();
        }
    %>
    <h3><i class="fas fa-rupee-sign"></i><%= String.format("%.0f", totalRevenue) %></h3>
    <p>Total Revenue</p>
</div>
    </div>

    <% } %>

    <div class="header-actions">
        <form action="searchEvents" method="get" class="search-form">
            <input type="text" name="keyword" placeholder="Search events by name, category, or venue...">
            <button type="submit">
                <i class="fas fa-search"></i> Search
            </button>
        </form>
        
        <div class="filters">
            <select class="filter-select" onchange="filterByCategory(this.value)">
                <option value="">All Categories</option>
                <option value="Movie">Movies</option>
                <option value="Concert">Concerts</option>
                <option value="Travel">Travel</option>
                <option value="Workshop">Workshop</option>
            </select>
            
            <select class="filter-select" onchange="filterByStatus(this.value)">
                <option value="">All Status</option>
                <option value="Active">Active</option>
                <option value="Closed">Closed</option>
                <option value="Cancelled">Cancelled</option>
            </select>
        </div>
    </div>

    <table class="events-table">
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Category</th>
                <th>Venue</th>
                <th>Date & Time</th>
                <th>Price</th>
                <th>Seats</th>
                <th>Status</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <%
                if (events != null && !events.isEmpty()) {
                    for (int i = 0; i < events.size(); i++) {
                        Event e = events.get(i);
                        String categoryClass = "category-" + e.getCategory().toLowerCase();
                        String statusClass = "status-" + e.getStatus().toLowerCase();
            %>
            <tr>
                <td>
                    <div class="event-id">#<%= e.getId() %></div>
                </td>
                <td>
                    <div class="event-name"><%= e.getEventName() %></div>
                </td>
                <td>
                    <span class="category-badge <%= categoryClass %>">
                        <%= e.getCategory() %>
                    </span>
                </td>
                <td>
                    <div class="venue">
                        <i class="fas fa-map-marker-alt"></i> <%= e.getLocation() %>
                    </div>
                </td>
                <td>
                    <div class="date-time">
                        <span class="date"><%= e.getDate() %></span>
                        <span class="time"><%= e.getTime() %></span>
                    </div>
                </td>
                <td class="price">Rs. <%= e.getPrice() %></td>
                <td>
                    <div class="seats-info">
                        <span class="total-seats"><%= e.getTotalSeats() %> total</span>
                        <span class="booked-seats"><%= e.getBookedSeats() %> booked</span>
                    </div>
                </td>
                <td>
                    <span class="status <%= statusClass %>">
                        <%= e.getStatus() %>
                    </span>
                </td>
                <td>
                    <div class="action-buttons">
                        <form action="editEvent" method="get" style="display:inline;">
                            <input type="hidden" name="id" value="<%= e.getId() %>">
                            <button type="submit" class="btn btn-edit">
                                <i class="fas fa-edit"></i> Edit
                            </button>
                        </form>

                        <form action="deleteEvent" method="post" style="display:inline;" onsubmit="return confirm('Are you sure you want to delete this event?');">
                            <input type="hidden" name="id" value="<%= e.getId() %>">
                            <button type="submit" class="btn btn-delete">
                                <i class="fas fa-trash"></i> Delete
                            </button>
                        </form>
                    </div>
                </td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="9">
                    <div class="empty-state">
                        <i class="fas fa-calendar-times"></i>
                        <h3>No Events Found</h3>
                        <p>No events are currently available. Add new events to get started.</p>
                        <a href="addEvent" class="add-event-btn">
                            <i class="fas fa-plus"></i> Add New Event
                        </a>
                    </div>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>
</div>

<script>
    function filterByCategory(category) {
        // This would typically make an AJAX call to filter events
        console.log('Filtering by category:', category);
        if (category) {
            alert('Filtering events by category: ' + category);
        } else {
            alert('Showing all events');
        }
    }
    
    function filterByStatus(status) {
        // This would typically make an AJAX call to filter events
        console.log('Filtering by status:', status);
        if (status) {
            alert('Filtering events by status: ' + status);
        } else {
            alert('Showing all events');
        }
    }
    
    // Add hover effects to table rows
    document.querySelectorAll('.events-table tr').forEach(row => {
        if (!row.querySelector('td').colSpan) { // Skip empty state row
            row.addEventListener('mouseenter', function() {
                this.style.cursor = 'pointer';
            });
            
            row.addEventListener('click', function(e) {
                // Don't trigger if clicking action buttons
                if (!e.target.closest('.action-buttons')) {
                    const eventId = this.querySelector('.event-id').textContent.replace('#', '').trim();
                    // This would typically redirect to event details
                    alert('Viewing details for event: ' + eventId);
                    // window.location.href = 'eventDetails?id=' + eventId;
                }
            });
        }
    });
</script>
</body>
</html>