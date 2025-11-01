<%@page import="java.util.Map"%>
<%@ page import="java.util.*, com.r3sys.model.Event" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.r3sys.model.Event"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Add / Edit Event</title>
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
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 20px;
    }
    
    .form-container {
        width: 100%;
        max-width: 600px;
        background: white;
        border-radius: 12px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        padding: 40px;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }
    
    .form-container:hover {
        transform: translateY(-5px);
        box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
    }
    
    h2 {
        text-align: center;
        margin-bottom: 30px;
        color: #1a2a6c;
        font-size: 28px;
        font-weight: 700;
        position: relative;
        padding-bottom: 15px;
    }
    
    h2:after {
        content: '';
        position: absolute;
        bottom: 0;
        left: 50%;
        transform: translateX(-50%);
        width: 80px;
        height: 4px;
        background: linear-gradient(to right, #1a2a6c, #4dabf7);
        border-radius: 2px;
    }
    
    .form-group {
        margin-bottom: 20px;
    }
    
    label {
        display: block;
        margin-bottom: 8px;
        font-weight: 600;
        color: #333;
        font-size: 15px;
    }
    
    input, select {
        width: 100%;
        padding: 12px 15px;
        border: 1px solid #ddd;
        border-radius: 8px;
        font-size: 15px;
        transition: all 0.3s ease;
        background-color: #f9fafb;
    }
    
    input:focus, select:focus {
        outline: none;
        border-color: #4dabf7;
        box-shadow: 0 0 0 3px rgba(77, 171, 247, 0.2);
        background-color: white;
    }
    
    input[readonly] {
        background-color: #e9ecef;
        color: #6c757d;
        cursor: not-allowed;
    }
    
    .button-container {
        text-align: center;
        margin-top: 30px;
    }
    
    button {
        padding: 14px 30px;
        background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 4px 15px rgba(26, 42, 108, 0.3);
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
    }
    
    button:hover {
        background: linear-gradient(135deg, #2a3a7c, #3a4a8c);
        transform: translateY(-3px);
        box-shadow: 0 6px 20px rgba(26, 42, 108, 0.4);
    }
    
    button:active {
        transform: translateY(-1px);
    }
    
    .form-header {
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
        margin-bottom: 10px;
    }
    
    .form-header i {
        font-size: 24px;
        color: #1a2a6c;
    }
    
    .form-footer {
        text-align: center;
        margin-top: 25px;
        color: #6c757d;
        font-size: 14px;
    }
    
    .form-footer a {
        color: #1a2a6c;
        text-decoration: none;
        font-weight: 600;
        transition: color 0.3s ease;
    }
    
    .form-footer a:hover {
        color: #4dabf7;
        text-decoration: underline;
    }
    
    @media (max-width: 768px) {
        .form-container {
            padding: 30px 20px;
        }
        
        h2 {
            font-size: 24px;
        }
        
        button {
            width: 100%;
        }
    }
</style>
</head>
<body>
<div class="form-container">
    <div class="form-header">
        <i class="fas fa-calendar-plus"></i>
        <h2>${event != null ? "Edit Event" : "Add New Event"}</h2>
    </div>
    
    <form action="<%= request.getAttribute("event") != null ? "updateEvent" : "insertEvent" %>" method="post">

        <% if (request.getAttribute("event") != null) { %>
            <input type="hidden" name="id" value="<%= ((Event)request.getAttribute("event")).getId() %>">
        <% } %>

        <div class="form-group">
            <label for="eventName">Event Name:</label>
            <input type="text" id="eventName" name="eventName" 
                   value="<%= request.getAttribute("event") != null ? ((Event)request.getAttribute("event")).getEventName() : "" %>" 
                   required>
        </div>

        <div class="form-group">
            <label for="category">Category:</label>
            <select id="category" name="category" required>
                <option value="Movie" <%= request.getAttribute("event") != null && ((Event)request.getAttribute("event")).getCategory().equals("Movie") ? "selected" : "" %>>Movie</option>
                <option value="Concert" <%= request.getAttribute("event") != null && ((Event)request.getAttribute("event")).getCategory().equals("Concert") ? "selected" : "" %>>Concert</option>
                <option value="Travel" <%= request.getAttribute("event") != null && ((Event)request.getAttribute("event")).getCategory().equals("Travel") ? "selected" : "" %>>Travel</option>
            </select>
        </div>

        <div class="form-group">
            <label for="location">Venue / Location:</label>
            <input type="text" id="location" name="location" 
                   value="<%= request.getAttribute("event") != null ? ((Event)request.getAttribute("event")).getLocation() : "" %>" 
                   required>
        </div>

        <div class="form-group">
            <label for="date">Date:</label>
            <input type="date" id="date" name="date" 
                   value="<%= request.getAttribute("event") != null ? ((Event)request.getAttribute("event")).getDate() : "" %>" 
                   required>
        </div>

        <div class="form-group">
            <label for="time">Time:</label>
            <input type="time" id="time" name="time" 
                   value="<%= request.getAttribute("event") != null ? ((Event)request.getAttribute("event")).getTime() : "" %>" 
                   required>
        </div>

        <div class="form-group">
            <label for="price">Price (₹):</label>
            <input type="number" id="price" step="0.01" name="price" 
                   value="<%= request.getAttribute("event") != null ? ((Event)request.getAttribute("event")).getPrice() : "" %>" 
                   required>
        </div>

        <div class="form-group">
            <label for="totalSeats">Total Seats:</label>
            <input type="number" id="totalSeats" name="totalSeats" 
                   value="<%= request.getAttribute("event") != null ? ((Event)request.getAttribute("event")).getTotalSeats() : "" %>" 
                   required>
        </div>

        <% if (request.getAttribute("event") != null) { %>
            <div class="form-group">
                <label for="bookedSeats">Booked Seats:</label>
                <input type="number" id="bookedSeats" name="bookedSeats" readonly 
                       value="<%= ((Event)request.getAttribute("event")).getBookedSeats() %>">
            </div>
        <% } %>

        <div class="form-group">
            <label for="status">Status:</label>
            <select id="status" name="status" required>
                <option value="Active" <%= request.getAttribute("event") != null && ((Event)request.getAttribute("event")).getStatus().equals("Active") ? "selected" : "" %>>Active</option>
                <option value="Closed" <%= request.getAttribute("event") != null && ((Event)request.getAttribute("event")).getStatus().equals("Closed") ? "selected" : "" %>>Closed</option>
                <option value="Cancelled" <%= request.getAttribute("event") != null && ((Event)request.getAttribute("event")).getStatus().equals("Cancelled") ? "selected" : "" %>>Cancelled</option>
            </select>
        </div>

        <div class="button-container">
            <button type="submit">
                <i class="fas <%= request.getAttribute("event") != null ? "fa-edit" : "fa-plus-circle" %>"></i>
                <%= request.getAttribute("event") != null ? "Update Event" : "Add Event" %>
            </button>
        </div>
    </form>
    
    <div class="form-footer">
        <p><a href="dashboard.jsp"><i class="fas fa-arrow-left"></i> Back to Dashboard</a></p>
    </div>
</div>
</body>
</html>