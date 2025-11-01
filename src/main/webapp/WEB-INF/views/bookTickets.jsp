<%@ page import="com.r3sys.model.Event" %>
<!DOCTYPE html>
<html>
<head>
    <title>Book Tickets</title>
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
            max-width: 600px;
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
        
        .page-header h2 {
            color: #1a2a6c;
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
        }
        
        .page-header h2 i {
            color: #1a2a6c;
        }
        
        .event-details {
            background: #f8f9ff;
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 30px;
            border-left: 4px solid #1a2a6c;
        }
        
        .event-details h3 {
            color: #1a2a6c;
            margin-bottom: 15px;
            font-size: 1.3rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .detail-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            padding-bottom: 8px;
            border-bottom: 1px solid #eaeaea;
        }
        
        .detail-label {
            font-weight: 600;
            color: #555;
        }
        
        .detail-value {
            color: #1a2a6c;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 4px;
        }
        
        .price-row span:last-child {
            display: flex;
            align-items: center;
            gap: 4px;
            font-weight: 600;
        }
        
        .availability {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
            margin-top: 5px;
        }
        
        .available {
            background: #e7f5e9;
            color: #2e7d32;
        }
        
        .limited {
            background: #fff3e0;
            color: #ef6c00;
        }
        
        .sold-out {
            background: #ffebee;
            color: #c62828;
        }
        
        .form-group {
            margin-bottom: 25px;
        }
        
        label {
            display: block;
            margin-bottom: 10px;
            font-weight: 600;
            color: #333;
            font-size: 16px;
        }
        
        input {
            width: 100%;
            padding: 15px;
            border: 2px solid #e1e5ee;
            border-radius: 10px;
            font-size: 16px;
            transition: all 0.3s ease;
            background-color: #f8f9fa;
        }
        
        input:focus {
            outline: none;
            border-color: #1a2a6c;
            background-color: white;
            box-shadow: 0 0 0 3px rgba(26, 42, 108, 0.1);
        }
        
        .seats-info {
            margin-top: 8px;
            font-size: 14px;
            color: #666;
            display: flex;
            align-items: center;
            gap: 5px;
        }
        
        .btn-container {
            text-align: center;
            margin-top: 30px;
        }
        
        button {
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
        
        button:hover {
            background: linear-gradient(135deg, #2a3a7c, #3a4a8c);
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(26, 42, 108, 0.4);
        }
        
        button:active {
            transform: translateY(-1px);
        }
        
        .error-message {
            text-align: center;
            padding: 40px 20px;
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
        
        .price-calculation {
            background: #f0f7ff;
            border-radius: 10px;
            padding: 20px;
            margin-top: 20px;
            border: 1px solid #e1e8f0;
        }
        
        .price-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
        }
        
        .total-price {
            font-size: 1.2rem;
            font-weight: 700;
            color: #1a2a6c;
            border-top: 2px solid #eaeaea;
            padding-top: 10px;
            margin-top: 10px;
        }
        
        @media (max-width: 768px) {
            .container {
                padding: 30px 25px;
            }
            
            .page-header h2 {
                font-size: 24px;
            }
            
            button {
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
            String availabilityClass = "available";
            String availabilityText = "Available";
            
            if (availableSeats < 10) {
                availabilityClass = "limited";
                availabilityText = "Limited Seats";
            }
            if (availableSeats <= 0) {
                availabilityClass = "sold-out";
                availabilityText = "Sold Out";
            }
    %>
    <div class="page-header">
        <h2><i class="fas fa-ticket-alt"></i> Book Tickets</h2>
        <p>Complete your booking for</p>
    </div>
    
    <div class="event-details">
        <h3><i class="fas fa-info-circle"></i> Event Details</h3>
        <div class="detail-row">
            <span class="detail-label">Event Name:</span>
            <span class="detail-value"><%= event.getEventName() %></span>
        </div>
        <div class="detail-row">
            <span class="detail-label">Category:</span>
            <span class="detail-value"><%= event.getCategory() %></span>
        </div>
        <div class="detail-row">
            <span class="detail-label">Venue:</span>
            <span class="detail-value"><%= event.getLocation() %></span>
        </div>
        <div class="detail-row">
            <span class="detail-label">Date & Time:</span>
            <span class="detail-value"><%= event.getDate() %> at <%= event.getTime() %></span>
        </div>
        <div class="detail-row">
            <span class="detail-label">Price per Ticket:</span>
            <span class="detail-value">
                <i class="fas fa-rupee-sign"></i><%= event.getPrice() %>
            </span>
        </div>
        <div class="detail-row">
            <span class="detail-label">Seats Available:</span>
            <span class="detail-value">
                <%= availableSeats %> / <%= event.getTotalSeats() %>
                <span class="availability <%= availabilityClass %>"><%= availabilityText %></span>
            </span>
        </div>
    </div>
    
    <form action="<%= request.getContextPath() %>/confirmBooking" method="post">
        <input type="hidden" name="eventId" value="<%= event.getId() %>">
        
        <div class="form-group">
            <label for="seatsBooked">
                <i class="fas fa-chair"></i> Number of Seats:
            </label>
            <input type="number" 
                   id="seatsBooked" 
                   name="seatsBooked"
                   min="1"
                   max="<%= availableSeats %>"
                   value="1"
                   required>
            <div class="seats-info">
                <i class="fas fa-info-circle"></i>
                Maximum <%= availableSeats %> seats available
            </div>
        </div>
        
        <div class="price-calculation">
            <h4><i class="fas fa-calculator"></i> Price Calculation</h4>
            <div class="price-row">
                <span>Price per ticket:</span>
                <span><i class="fas fa-rupee-sign"></i><%= event.getPrice() %></span>
            </div>
            <div class="price-row">
                <span>Number of seats:</span>
                <span id="seatCount">1</span>
            </div>
            <div class="price-row total-price">
                <span>Total Amount:</span>
                <span id="totalAmount"><i class="fas fa-rupee-sign"></i><%= event.getPrice() %></span>
            </div>
        </div>
        
        <div class="btn-container">
            <button type="submit">
                <i class="fas fa-credit-card"></i> Proceed to Payment
            </button>
            <a href="browseEvents" class="back-btn">
                <i class="fas fa-arrow-left"></i> Back to Events
            </a>
        </div>
    </form>
    
    <script>
        // Update price calculation when seats change
        document.getElementById('seatsBooked').addEventListener('input', function() {
            const seatCount = this.value;
            const pricePerTicket = <%= event.getPrice() %>;
            const totalAmount = seatCount * pricePerTicket;
            
            document.getElementById('seatCount').textContent = seatCount;
            document.getElementById('totalAmount').innerHTML = '<i class="fas fa-rupee-sign"></i>' + totalAmount.toFixed(2);
        });
    </script>
    
    <% } else { %>
    <div class="error-message">
        <i class="fas fa-exclamation-triangle"></i>
        <h3>Event Not Found</h3>
        <p>Sorry, we couldn't find the event details you're looking for.</p>
        <a href="events.jsp" class="back-btn">
            <i class="fas fa-arrow-left"></i> Back to Events
        </a>
    </div>
    <% } %>
</div>
</body>
</html>