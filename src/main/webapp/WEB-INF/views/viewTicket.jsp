<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.r3sys.model.Event, com.r3sys.model.Booking" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Your Ticket</title>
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
        
        .ticket-container {
            width: 100%;
            max-width: 500px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
            overflow: hidden;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .ticket-container:hover {
            transform: translateY(-10px);
            box-shadow: 0 30px 60px rgba(0, 0, 0, 0.2);
        }
        
        .ticket-header {
            background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
            color: white;
            padding: 30px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }
        
        .ticket-header::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 1px, transparent 1px);
            background-size: 20px 20px;
            animation: float 20s linear infinite;
        }
        
        .ticket-icon {
            font-size: 3rem;
            margin-bottom: 15px;
            display: block;
        }
        
        .ticket-title {
            font-size: 1.8rem;
            font-weight: 700;
            margin-bottom: 10px;
        }
        
        .ticket-subtitle {
            font-size: 1rem;
            opacity: 0.9;
        }
        
        .ticket-content {
            padding: 30px;
        }
        
        .event-name {
            font-size: 1.5rem;
            font-weight: 700;
            color: #1a2a6c;
            margin-bottom: 20px;
            text-align: center;
            padding-bottom: 15px;
            border-bottom: 2px solid #eaeaea;
        }
        
        .ticket-details {
            display: grid;
            gap: 15px;
            margin-bottom: 25px;
        }
        
        .detail-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 12px 0;
            border-bottom: 1px solid #f0f0f0;
        }
        
        .detail-label {
            font-weight: 600;
            color: #666;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .detail-value {
            font-weight: 600;
            color: #333;
        }
        
        .amount-highlight {
            font-size: 1.3rem;
            color: #1a2a6c;
            font-weight: 700;
        }
        
        .ticket-footer {
            background: #f8f9ff;
            padding: 25px;
            text-align: center;
            border-top: 2px dashed #eaeaea;
        }
        
        .booking-id {
            font-size: 0.9rem;
            color: #666;
            margin-bottom: 15px;
        }
        
        .barcode {
            font-family: 'Courier New', monospace;
            font-size: 1.2rem;
            letter-spacing: 3px;
            color: #333;
            margin: 15px 0;
            padding: 10px;
            background: white;
            border-radius: 8px;
            border: 1px solid #eaeaea;
        }
        
        .action-buttons {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 20px;
        }
        
        .btn {
            padding: 12px 25px;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            text-decoration: none;
        }
        
        .btn-print {
            background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
            color: white;
        }
        
        .btn-print:hover {
            background: linear-gradient(135deg, #2a3a7c, #3a4a8c);
            transform: translateY(-2px);
        }
        
        .btn-download {
            background: linear-gradient(135deg, #2e7d32, #4caf50);
            color: white;
        }
        
        .btn-download:hover {
            background: linear-gradient(135deg, #4caf50, #66bb6a);
            transform: translateY(-2px);
        }
        
        .error-message {
            text-align: center;
            padding: 60px 30px;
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
        }
        
        .back-btn:hover {
            background: #1a2a6c;
            color: white;
            transform: translateY(-2px);
        }
        
        .security-features {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 20px;
            padding-top: 15px;
            border-top: 1px solid #eaeaea;
        }
        
        .security-text {
            font-size: 0.8rem;
            color: #666;
            display: flex;
            align-items: center;
            gap: 5px;
        }
        
        .watermark {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%) rotate(-45deg);
            font-size: 6rem;
            color: rgba(26, 42, 108, 0.03);
            font-weight: 900;
            pointer-events: none;
            z-index: 0;
        }
        
        @keyframes float {
            0% { transform: translate(0, 0) rotate(0deg); }
            100% { transform: translate(-20px, -20px) rotate(360deg); }
        }
        
        @media (max-width: 768px) {
            .ticket-container {
                max-width: 100%;
            }
            
            .ticket-header {
                padding: 25px 20px;
            }
            
            .ticket-content {
                padding: 25px 20px;
            }
            
            .action-buttons {
                flex-direction: column;
            }
            
            .btn {
                justify-content: center;
            }
        }
        
        @media print {
            body {
                background: white;
                padding: 0;
            }
            
            .ticket-container {
                box-shadow: none;
                max-width: 100%;
            }
            
            .action-buttons {
                display: none;
            }
            
            .back-btn {
                display: none;
            }
        }
    </style>
</head>
<body>

<%
    String error = (String) request.getAttribute("error");
    Event event = (Event) request.getAttribute("event");
    Booking booking = (Booking) request.getAttribute("booking");
%>

<div class="ticket-container">
    <% if (error != null) { %>
        <div class="error-message">
            <i class="fas fa-exclamation-triangle"></i>
            <h3>Ticket Not Found</h3>
            <p><%= error %></p>
            <a href="bookingHistory" class="back-btn">
                <i class="fas fa-arrow-left"></i> Back to Bookings
            </a>
        </div>
    <% } else if (event != null && booking != null) { %>
        <div class="ticket-header">
            <div class="watermark">TICKET</div>
            <i class="fas fa-ticket-alt ticket-icon"></i>
            <h1 class="ticket-title">E-Ticket</h1>
            <p class="ticket-subtitle">Present this ticket at the venue</p>
        </div>
        
        <div class="ticket-content">
            <h2 class="event-name"><%= event.getEventName() %></h2>
            
            <div class="ticket-details">
                <div class="detail-row">
                    <span class="detail-label">
                        <i class="fas fa-map-marker-alt"></i> Venue
                    </span>
                    <span class="detail-value"><%= event.getLocation() %></span>
                </div>
                
                <div class="detail-row">
                    <span class="detail-label">
                        <i class="fas fa-calendar-day"></i> Date
                    </span>
                    <span class="detail-value"><%= event.getDate() %></span>
                </div>
                
                <div class="detail-row">
                    <span class="detail-label">
                        <i class="fas fa-clock"></i> Time
                    </span>
                    <span class="detail-value"><%= event.getTime() %></span>
                </div>
                
                <div class="detail-row">
                    <span class="detail-label">
                        <i class="fas fa-chair"></i> Seats Booked
                    </span>
                    <span class="detail-value"><%= booking.getSeatsBooked() %></span>
                </div>
                
                <div class="detail-row">
                    <span class="detail-label">
                        <i class="fas fa-tag"></i> Category
                    </span>
                    <span class="detail-value"><%= event.getCategory() %></span>
                </div>
                
                <div class="detail-row">
                    <span class="detail-label">
                        <i class="fas fa-wallet"></i> Total Paid
                    </span>
                    <span class="detail-value amount-highlight">₹<%= booking.getTotalAmount() %></span>
                </div>
            </div>
            
            <div class="security-features">
                <span class="security-text">
                    <i class="fas fa-shield-alt"></i> Secure E-Ticket
                </span>
                <span class="security-text">
                    <i class="fas fa-qrcode"></i> Digital QR Code
                </span>
            </div>
        </div>
        
        <div class="ticket-footer">
            <div class="booking-id">
                Booking ID: #<%= booking.getId() %> | Event ID: #<%= event.getId() %>
            </div>
            <div class="barcode">
                TKT-<%= booking.getId() %>-<%= event.getId() %>-<%= booking.getSeatsBooked() %>
            </div>
            <div class="action-buttons">
                <button class="btn btn-print" onclick="window.print()">
                    <i class="fas fa-print"></i> Print Ticket
                </button>
                <button class="btn btn-download" onclick="downloadTicket()">
                    <i class="fas fa-download"></i> Download PDF
                </button>
            </div>
            <a href="bookingHistory" class="back-btn" style="margin-top: 15px;">
                <i class="fas fa-arrow-left"></i> Back to My Bookings
            </a>
        </div>
    <% } else { %>
        <div class="error-message">
            <i class="fas fa-ticket-alt"></i>
            <h3>No Ticket Data</h3>
            <p>Unable to load ticket information. Please try again.</p>
            <a href="bookingHistory" class="back-btn">
                <i class="fas fa-arrow-left"></i> Back to Bookings
            </a>
        </div>
    <% } %>
</div>

<script>
    function downloadTicket() {
        // This would typically generate and download a PDF ticket
        alert('Downloading ticket as PDF...');
        // In a real implementation, this would call a PDF generation service
        // window.location.href = 'downloadTicket?id=' + <%= booking != null ? booking.getId() : "null" %>;
    }
    
    // Add some interactive effects
    document.addEventListener('DOMContentLoaded', function() {
        const ticket = document.querySelector('.ticket-container');
        if (ticket) {
            ticket.style.opacity = '0';
            ticket.style.transform = 'scale(0.9)';
            
            setTimeout(() => {
                ticket.style.transition = 'all 0.5s ease';
                ticket.style.opacity = '1';
                ticket.style.transform = 'scale(1)';
            }, 100);
        }
    });
    
    // Add barcode animation
    const barcode = document.querySelector('.barcode');
    if (barcode) {
        setInterval(() => {
            barcode.style.transform = 'scale(1.02)';
            setTimeout(() => {
                barcode.style.transform = 'scale(1)';
            }, 200);
        }, 3000);
    }
</script>

</body>
</html>