<%@ page import="com.r3sys.model.Event" %>
<!DOCTYPE html>
<html>
<head>
    <title>Event Details</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        
        .container {
            width: 100%;
            max-width: 800px;
            background: white;
            border-radius: 16px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            padding: 40px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .container:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
        }
        
        .page-header {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid #eaeaea;
        }
        
        .page-header h1 {
            color: #1a2a6c;
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 10px;
        }
        
        .category-badge {
            display: inline-block;
            padding: 8px 16px;
            background: #e3f2fd;
            color: #1565c0;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 600;
            margin-top: 10px;
        }
        
        .event-details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
            margin-bottom: 40px;
        }
        
        .details-left {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }
        
        .detail-card {
            background: #f8f9ff;
            border-radius: 12px;
            padding: 20px;
            border-left: 4px solid #1a2a6c;
            transition: transform 0.3s ease;
        }
        
        .detail-card:hover {
            transform: translateY(-3px);
        }
        
        .detail-card h3 {
            color: #1a2a6c;
            margin-bottom: 15px;
            font-size: 1.2rem;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .detail-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            padding-bottom: 10px;
            border-bottom: 1px solid #eaeaea;
        }
        
        .detail-label {
            font-weight: 600;
            color: #555;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .detail-value {
            color: #1a2a6c;
            font-weight: 500;
        }
        
        /* Rupee Icon Styles */
        .price-highlight {
            font-size: 1.5rem;
            font-weight: 700;
            color: #1a2a6c;
            display: flex;
            align-items: center;
            gap: 4px;
        }
        
        .price-highlight .fa-rupee-sign {
            font-size: 1.3rem;
            opacity: 0.9;
        }
        
        /* Enhanced pricing card */
        .detail-card:nth-child(2) .price-highlight {
            color: #2e7d32;
        }
        
        .detail-card:nth-child(2) .price-highlight .fa-rupee-sign {
            color: #2e7d32;
        }
        
        .seats-info {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-top: 10px;
        }
        
        .seats-available {
            color: #2e7d32;
            font-weight: 600;
        }
        
        .seats-low {
            color: #ef6c00;
            font-weight: 600;
        }
        
        .seats-soldout {
            color: #c62828;
            font-weight: 600;
        }
        
        .booking-section {
            background: #f0f7ff;
            border-radius: 12px;
            padding: 30px;
            text-align: center;
            border: 2px solid #e1e8f0;
        }
        
        .booking-section h3 {
            color: #1a2a6c;
            margin-bottom: 20px;
            font-size: 1.5rem;
        }
        
        .btn-container {
            margin-top: 25px;
        }
        
        .btn-book {
            padding: 16px 40px;
            background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 18px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(26, 42, 108, 0.3);
            display: inline-flex;
            align-items: center;
            gap: 10px;
        }
        
        .btn-book:hover {
            background: linear-gradient(135deg, #2a3a7c, #3a4a8c);
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(26, 42, 108, 0.4);
        }
        
        .btn-book:active {
            transform: translateY(-1px);
        }
        
        .back-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 12px 25px;
            background: #f8f9fa;
            color: #1a2a6c;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 600;
            transition: all 0.3s ease;
            border: 1px solid #eaeaea;
            margin-top: 15px;
        }
        
        .back-btn:hover {
            background: #1a2a6c;
            color: white;
            transform: translateY(-2px);
        }
        
        .error-message {
            text-align: center;
            padding: 60px 20px;
            color: #666;
        }
        
        .error-message i {
            font-size: 4rem;
            color: #ddd;
            margin-bottom: 20px;
        }
        
        .error-message h3 {
            font-size: 1.5rem;
            margin-bottom: 10px;
            color: #888;
        }
        
        .error-message p {
            font-size: 1rem;
            max-width: 400px;
            margin: 0 auto 25px;
        }
        
        .event-image {
            width: 100%;
            height: 200px;
            background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 4rem;
            margin-bottom: 20px;
        }
        
        @media (max-width: 768px) {
            .container {
                padding: 30px 25px;
            }
            
            .page-header h1 {
                font-size: 2rem;
            }
            
            .event-details {
                grid-template-columns: 1fr;
                gap: 20px;
            }
            
            .btn-book {
                width: 100%;
                justify-content: center;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <%
        Event event = (Event) request.getAttribute("event");
        if (event != null) {
            int availableSeats = event.getTotalSeats() - event.getBookedSeats();
            String seatsClass = "seats-available";
            if (availableSeats < 10) seatsClass = "seats-low";
            if (availableSeats <= 0) seatsClass = "seats-soldout";
            
            String categoryIcon = "fa-film";
            if ("Concert".equals(event.getCategory())) categoryIcon = "fa-music";
            if ("Travel".equals(event.getCategory())) categoryIcon = "fa-plane";
    %>
    
    <div class="page-header">
        <h1><%= event.getEventName() %></h1>
        <span class="category-badge">
            <i class="fas <%= categoryIcon %>"></i> <%= event.getCategory() %>
        </span>
    </div>
    
    <div class="event-details">
        <div class="details-left">
            <div class="event-image">
                <i class="fas fa-calendar-alt"></i>
            </div>
            
            <div class="detail-card">
                <h3><i class="fas fa-info-circle"></i> Event Information</h3>
                <div class="detail-item">
                    <span class="detail-label"><i class="fas fa-map-marker-alt"></i> Venue:</span>
                    <span class="detail-value"><%= event.getLocation() %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label"><i class="fas fa-calendar-day"></i> Date:</span>
                    <span class="detail-value"><%= event.getDate() %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label"><i class="fas fa-clock"></i> Time:</span>
                    <span class="detail-value"><%= event.getTime() %></span>
                </div>
            </div>
            
            <div class="detail-card">
                <h3><i class="fas fa-chair"></i> Seating Information</h3>
                <div class="detail-item">
                    <span class="detail-label">Total Seats:</span>
                    <span class="detail-value"><%= event.getTotalSeats() %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Booked Seats:</span>
                    <span class="detail-value"><%= event.getBookedSeats() %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Available Seats:</span>
                    <span class="detail-value <%= seatsClass %>">
                        <i class="fas fa-chair"></i> <%= availableSeats %>
                    </span>
                </div>
            </div>
        </div>
        
        <div class="booking-section">
            <h3><i class="fas fa-ticket-alt"></i> Book Your Tickets</h3>
            
            <div class="detail-card">
                <h3><i class="fas fa-tag"></i> Pricing</h3>
                <div class="detail-item">
                    <span class="detail-label">Price per ticket:</span>
                    <span class="detail-value price-highlight">
                        <i class="fas fa-rupee-sign"></i><%= event.getPrice() %>
                    </span>
                </div>
            </div>
            
            <% if (availableSeats > 0) { %>
            <form action="bookTickets" method="get">
                <input type="hidden" name="eventId" value="<%= event.getId() %>">
                <div class="btn-container">
                    <button type="submit" class="btn-book">
                        <i class="fas fa-shopping-cart"></i> Book Now
                    </button>
                </div>
            </form>
            <% } else { %>
            <div class="btn-container">
                <button class="btn-book" disabled style="background: #6c757d; cursor: not-allowed;">
                    <i class="fas fa-times-circle"></i> Sold Out
                </button>
            </div>
            <% } %>
            
            <a href="browseEvents" class="back-btn">
                <i class="fas fa-arrow-left"></i> Back to Events
            </a>
        </div>
    </div>
    
    <% } else { %>
    <div class="error-message">
        <i class="fas fa-exclamation-triangle"></i>
        <h3>Event Not Found</h3>
        <p>Sorry, we couldn't find the event details you're looking for.</p>
        <a href="browseEvents.jsp" class="back-btn">
            <i class="fas fa-arrow-left"></i> Back to Events
        </a>
    </div>
    <% } %>
</div>
</body>
</html>