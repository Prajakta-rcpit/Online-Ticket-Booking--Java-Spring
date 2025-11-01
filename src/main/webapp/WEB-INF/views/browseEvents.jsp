<%@page import="java.util.Map"%>
<%@ page import="java.util.*, com.r3sys.model.Event" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Available Events</title>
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
    
    .search-form {
        display: flex;
        gap: 15px;
        margin-bottom: 30px;
        background: #f8f9ff;
        padding: 20px;
        border-radius: 12px;
        border-left: 4px solid #1a2a6c;
    }
    
    .search-form input {
        flex: 1;
        padding: 14px 20px;
        border: 2px solid #e1e5ee;
        border-radius: 10px;
        font-size: 16px;
        transition: all 0.3s ease;
        background-color: white;
    }
    
    .search-form input:focus {
        outline: none;
        border-color: #1a2a6c;
        box-shadow: 0 0 0 3px rgba(26, 42, 108, 0.1);
    }
    
    .search-form button {
        padding: 14px 30px;
        background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
        color: white;
        border: none;
        border-radius: 10px;
        font-size: 16px;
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
    
    .event-table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        border-radius: 12px;
        overflow: hidden;
    }
    
    .event-table th {
        background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
        color: white;
        padding: 18px 15px;
        text-align: left;
        font-weight: 600;
        font-size: 16px;
    }
    
    .event-table td {
        padding: 16px 15px;
        border-bottom: 1px solid #eaeaea;
        transition: background 0.3s ease;
    }
    
    .event-table tr:hover td {
        background: #f8f9ff;
    }
    
    .event-table tr:last-child td {
        border-bottom: none;
    }
    
    .event-name {
        font-weight: 600;
        color: #1a2a6c;
        font-size: 16px;
    }
    
    .category-badge {
        display: inline-block;
        padding: 6px 12px;
        border-radius: 20px;
        font-size: 13px;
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
    
    .category-travel {
        background: #e8f5e9;
        color: #2e7d32;
    }
    
    .seats-info {
        display: flex;
        align-items: center;
        gap: 8px;
        font-weight: 500;
    }
    
    .seats-available {
        color: #2e7d32;
    }
    
    .seats-low {
        color: #ef6c00;
    }
    
    .seats-soldout {
        color: #c62828;
    }
    
    .price {
        font-weight: 700;
        color: #1a2a6c;
        font-size: 16px;
    }
    
    .action-buttons {
        display: flex;
        gap: 8px;
        flex-wrap: wrap;
    }
    
    .btn {
        padding: 10px 16px;
        border: none;
        border-radius: 8px;
        font-size: 14px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        display: inline-flex;
        align-items: center;
        gap: 6px;
        text-decoration: none;
    }
    
    .btn-details {
        background: #e3f2fd;
        color: #1565c0;
        border: 1px solid #bbdefb;
    }
    
    .btn-details:hover {
        background: #1565c0;
        color: white;
        transform: translateY(-2px);
    }
    
    .btn-feedback {
        background: #e8f5e9;
        color: #2e7d32;
        border: 1px solid #c8e6c9;
    }
    
    .btn-feedback:hover {
        background: #2e7d32;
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
    
    @media (max-width: 768px) {
        .container {
            padding: 20px 15px;
        }
        
        .page-header h1 {
            font-size: 2rem;
        }
        
        .search-form {
            flex-direction: column;
        }
        
        .event-table {
            display: block;
            overflow-x: auto;
        }
        
        .action-buttons {
            flex-direction: column;
        }
        
        .btn {
            justify-content: center;
        }
        
        .event-table th,
        .event-table td {
            padding: 12px 8px;
        }
        /* Rupee Icon Styles */
.price {
    font-weight: 700;
    color: #1a2a6c;
    font-size: 16px;
    display: flex;
    align-items: center;
    gap: 4px;
}

.price .fa-rupee-sign {
    font-size: 14px;
    opacity: 0.9;
}
    }
</style>
</head>
<body>
<div class="container">
    <div class="page-header">
        <h1><i class="fas fa-calendar-alt"></i> Available Events</h1>
        <p>Explore and book your favorite shows and concerts</p>
    </div>

    <%
        List<Event> allEvents = (List<Event>) request.getAttribute("eventList");
        if (allEvents != null && !allEvents.isEmpty()) {
            
            // Calculate statistics without lambda expressions
            int concertCount = 0;
            int movieCount = 0;
            int travelCount = 0;
            
            for (Event e : allEvents) {
                if ("Concert".equals(e.getCategory())) {
                    concertCount++;
                } else if ("Movie".equals(e.getCategory())) {
                    movieCount++;
                } else if ("Travel".equals(e.getCategory())) {
                    travelCount++;
                }
            }
    %>
    
    <div class="stats-bar">
        <div class="stat-card">
            <h3><%= allEvents.size() %></h3>
            <p>Total Events</p>
        </div>
        <div class="stat-card">
            <h3><%= concertCount %></h3>
            <p>Concerts</p>
        </div>
        <div class="stat-card">
            <h3><%= movieCount %></h3>
            <p>Movies</p>
        </div>
        <div class="stat-card">
            <h3><%= travelCount %></h3>
            <p>Travel Events</p>
        </div>
    </div>

    <% } %>

    <form action="searchEvents" method="get" class="search-form">
        <input type="text" name="keyword" placeholder="Search events by name, category, or venue...">
        <button type="submit">
            <i class="fas fa-search"></i> Search
        </button>
    </form>

    <table class="event-table">
        <thead>
            <tr>
                <th>Event</th>
                <th>Category</th>
                <th>Venue</th>
                <th>Date</th>
                <th>Time</th>
                <th>Price</th>
                <th>Seats Left</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <%
                if (allEvents != null && !allEvents.isEmpty()) {
                    for (Event e : allEvents) {
                        int availableSeats = e.getTotalSeats() - e.getBookedSeats();
                        String seatsClass = "seats-available";
                        if (availableSeats < 10) seatsClass = "seats-low";
                        if (availableSeats <= 0) seatsClass = "seats-soldout";
                        
                        String categoryClass = "category-" + e.getCategory().toLowerCase();
            %>
            <tr>
                <td>
                    <div class="event-name"><%= e.getEventName() %></div>
                </td>
                <td>
                    <span class="category-badge <%= categoryClass %>">
                        <i class="fas fa-tag"></i> <%= e.getCategory() %>
                    </span>
                </td>
                <td><%= e.getLocation() %></td>
                <td><%= e.getDate() %></td>
                <td><%= e.getTime() %></td>
                <<td class="price">
    <i class="fas fa-rupee-sign"></i><%= e.getPrice() %>
</td>
                <td>
                    <div class="seats-info <%= seatsClass %>">
                        <i class="fas fa-chair"></i>
                        <%= availableSeats %>
                    </div>
                </td>
                <td>
                    <div class="action-buttons">
                        <form action="eventDetails" method="get" style="display:inline;">
                            <input type="hidden" name="id" value="<%= e.getId() %>">
                            <button type="submit" class="btn btn-details">
                                <i class="fas fa-eye"></i> Details
                            </button>
                        </form>
                        <form action="feedback" method="get" style="display:inline;">
                            <input type="hidden" name="eventId" value="<%= e.getId() %>">
                            <button type="submit" class="btn btn-feedback">
                                <i class="fas fa-comment"></i> Feedback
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
                <td colspan="8">
                    <div class="empty-state">
                        <i class="fas fa-calendar-times"></i>
                        <h3>No Events Found</h3>
                        <p>We couldn't find any events matching your criteria. Try adjusting your search or check back later for new events.</p>
                    </div>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>
</div>
</body>
</html>