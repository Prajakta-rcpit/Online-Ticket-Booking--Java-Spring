<%@page import="java.util.Map"%>
<%@ page import="java.util.*, com.r3sys.model.Event" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Venues & Timings Management</title>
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
    
    .add-venue-btn {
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
    
    .add-venue-btn:hover {
        background: linear-gradient(135deg, #4caf50, #66bb6a);
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(46, 125, 50, 0.4);
    }
    
    .venue-table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        border-radius: 12px;
        overflow: hidden;
    }
    
    .venue-table th {
        background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
        color: white;
        padding: 18px 15px;
        text-align: left;
        font-weight: 600;
        font-size: 16px;
    }
    
    .venue-table td {
        padding: 16px 15px;
        border-bottom: 1px solid #eaeaea;
        transition: background 0.3s ease;
    }
    
    .venue-table tr:hover td {
        background: #f8f9ff;
    }
    
    .venue-table tr:last-child td {
        border-bottom: none;
    }
    
    .venue-name {
        font-weight: 600;
        color: #1a2a6c;
        font-size: 16px;
        display: flex;
        align-items: center;
        gap: 8px;
    }
    
    .event-name {
        font-weight: 500;
        color: #333;
    }
    
    .date-time {
        display: flex;
        flex-direction: column;
        gap: 4px;
    }
    
    .date {
        font-weight: 600;
        color: #1a2a6c;
    }
    
    .time {
        color: #666;
        font-size: 14px;
    }
    
    .action-buttons {
        display: flex;
        gap: 8px;
    }
    
    .btn {
        padding: 8px 16px;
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
    
    .status-badge {
        display: inline-block;
        padding: 4px 12px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: 600;
        margin-left: 10px;
    }
    
    .status-active {
        background: #e8f5e9;
        color: #2e7d32;
    }
    
    .status-upcoming {
        background: #fff3e0;
        color: #ef6c00;
    }
    
    .status-completed {
        background: #f5f5f5;
        color: #757575;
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
        
        .venue-table {
            display: block;
            overflow-x: auto;
        }
        
        .action-buttons {
            flex-direction: column;
        }
        
        .btn {
            justify-content: center;
        }
        
        .venue-table th,
        .venue-table td {
            padding: 12px 8px;
        }
    }
</style>
</head>
<body>
<div class="container">
    <div class="page-header">
        <h1><i class="fas fa-map-marker-alt"></i> Venues & Timings</h1>
        <p>Update venue info and event schedules</p>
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
                int uniqueVenues = 0;
                Set<String> venueSet = new HashSet<String>();
                for (Event e : events) {
                    venueSet.add(e.getLocation());
                }
                uniqueVenues = venueSet.size();
            %>
            <h3><%= uniqueVenues %></h3>
            <p>Unique Venues</p>
        </div>
        <div class="stat-card">
            <%
                int upcomingEvents = 0;
                for (Event e : events) {
                    // Simple check for upcoming events (you can implement proper date comparison)
                    if ("Active".equals(e.getStatus())) {
                        upcomingEvents++;
                    }
                }
            %>
            <h3><%= upcomingEvents %></h3>
            <p>Active Events</p>
        </div>
    </div>

    <% } %>

    <div class="header-actions">
        <form action="searchVenues" method="get" class="search-form">
            <input type="text" name="keyword" placeholder="Search venues or events...">
            <button type="submit">
                <i class="fas fa-search"></i> Search
            </button>
        </form>
        
       <a href="addEvent" class="add-venue-btn">
    <i class="fas fa-plus"></i> Add New Event
</a>

    </div>

    <table class="venue-table">
        <thead>
            <tr>
                <th>Venue</th>
                <th>Event</th>
                <th>Date</th>
                <th>Time</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <%
                if(events != null && !events.isEmpty()){
                    for(Event e : events){
                        String statusClass = "status-active";
                        if ("Closed".equals(e.getStatus())) {
                            statusClass = "status-completed";
                        } else if ("Cancelled".equals(e.getStatus())) {
                            statusClass = "status-completed";
                        }
            %>
            <tr>
                <td>
                    <div class="venue-name">
                        <i class="fas fa-map-marker-alt"></i> <%= e.getLocation() %>
                    </div>
                </td>
                <td>
                    <div class="event-name">
                        <%= e.getEventName() %>
                        <span class="status-badge <%= statusClass %>"><%= e.getStatus() %></span>
                    </div>
                </td>
                <td>
                    <div class="date-time">
                        <span class="date"><%= e.getDate() %></span>
                    </div>
                </td>
                <td>
                    <div class="date-time">
                        <span class="time"><%= e.getTime() %></span>
                    </div>
                </td>
                <td>
                    <div class="action-buttons">
                        <form action="editEvent" method="get" style="display:inline;">
                            <input type="hidden" name="id" value="<%= e.getId() %>"/>
                            <button type="submit" class="btn btn-edit">
                                <i class="fas fa-edit"></i> Edit
                            </button>
                        </form>
                        <form action="deleteEvent" method="post" style="display:inline;" onsubmit="return confirm('Are you sure you want to delete this event?')">
                            <input type="hidden" name="id" value="<%= e.getId() %>"/>
                            <button type="submit" class="btn btn-delete">
                                <i class="fas fa-trash"></i> Delete
                            </button>
                        </form>
                    </div>
                </td>
            </tr>
            <%  }
                } else { %>
            <tr>
                <td colspan="5">
                    <div class="empty-state">
                        <i class="fas fa-map-marker-alt"></i>
                        <h3>No Venues Found</h3>
                        <p>No events or venues are currently available. Add new events to get started.</p>
                        <a href="addEditEvent" class="add-venue-btn">
                            <i class="fas fa-plus"></i> Add New Event
                        </a>
                    </div>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>
</div>
</body>
</html>