<%@ page import="com.r3sys.model.Booking" %>
<!DOCTYPE html>
<html>
<head>
    <title>Make Payment</title>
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
            max-width: 500px;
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
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
        }
        
        .booking-summary {
            background: #f8f9ff;
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 30px;
            border-left: 4px solid #1a2a6c;
        }
        
        .booking-summary h3 {
            color: #1a2a6c;
            margin-bottom: 15px;
            font-size: 1.3rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .summary-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            padding-bottom: 10px;
            border-bottom: 1px solid #eaeaea;
        }
        
        .summary-label {
            font-weight: 600;
            color: #555;
        }
        
        /* Rupee Icon Styles */
        .summary-value {
            color: #1a2a6c;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 4px;
        }
        
        .total-amount .summary-value {
            font-size: 1.5rem;
            font-weight: 700;
            color: #1a2a6c;
        }
        
        .fa-rupee-sign {
            font-size: 16px;
            opacity: 0.9;
        }
        
        .total-amount .fa-rupee-sign {
            font-size: 1.3rem;
        }
        
        button .fa-rupee-sign {
            font-size: 16px;
        }
        
        .total-amount {
            font-size: 1.5rem;
            font-weight: 700;
            color: #1a2a6c;
            border-top: 2px solid #eaeaea;
            padding-top: 15px;
            margin-top: 10px;
        }
        
        .payment-form {
            margin-top: 30px;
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
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        select {
            width: 100%;
            padding: 15px;
            border: 2px solid #e1e5ee;
            border-radius: 10px;
            font-size: 16px;
            transition: all 0.3s ease;
            background-color: #f8f9fa;
            cursor: pointer;
        }
        
        select:focus {
            outline: none;
            border-color: #1a2a6c;
            background-color: white;
            box-shadow: 0 0 0 3px rgba(26, 42, 108, 0.1);
        }
        
        .payment-methods {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(120px, 1fr));
            gap: 15px;
            margin-top: 15px;
        }
        
        .payment-option {
            border: 2px solid #e1e5ee;
            border-radius: 10px;
            padding: 15px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            background: white;
        }
        
        .payment-option:hover {
            border-color: #1a2a6c;
            transform: translateY(-2px);
        }
        
        .payment-option.selected {
            border-color: #1a2a6c;
            background: #f8f9ff;
            box-shadow: 0 4px 12px rgba(26, 42, 108, 0.15);
        }
        
        .payment-icon {
            font-size: 2rem;
            margin-bottom: 10px;
            color: #1a2a6c;
        }
        
        .payment-name {
            font-weight: 600;
            color: #333;
            font-size: 14px;
        }
        
        .btn-container {
            text-align: center;
            margin-top: 30px;
        }
        
        button {
            padding: 16px 40px;
            background: linear-gradient(135deg, #2e7d32, #4caf50);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 18px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(46, 125, 50, 0.3);
            display: inline-flex;
            align-items: center;
            gap: 10px;
            width: 100%;
            justify-content: center;
        }
        
        button:hover {
            background: linear-gradient(135deg, #4caf50, #66bb6a);
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(46, 125, 50, 0.4);
        }
        
        button:active {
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
            width: auto;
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
        
        .security-info {
            background: #e8f5e9;
            border-radius: 8px;
            padding: 15px;
            margin-top: 20px;
            text-align: center;
            border: 1px solid #c8e6c9;
        }
        
        .security-info i {
            color: #2e7d32;
            margin-right: 8px;
        }
        
        .security-text {
            color: #2e7d32;
            font-size: 14px;
            font-weight: 500;
        }
        
        @media (max-width: 768px) {
            .container {
                padding: 30px 25px;
            }
            
            .page-header h2 {
                font-size: 1.7rem;
            }
            
            .payment-methods {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <%
        Booking booking = (Booking) request.getAttribute("booking");
        if (booking != null) {
    %>
    
    <div class="page-header">
        <h2><i class="fas fa-credit-card"></i> Complete Payment</h2>
        <p>Secure and fast payment processing</p>
    </div>
    
    <div class="booking-summary">
        <h3><i class="fas fa-receipt"></i> Booking Summary</h3>
        <div class="summary-item">
            <span class="summary-label">Booking ID:</span>
            <span class="summary-value">#<%= booking.getId() %></span>
        </div>
        <div class="summary-item">
            <span class="summary-label">Event:</span>
            <span class="summary-value"><%= booking.getEventId() %></span>
        </div>
        <div class="summary-item">
            <span class="summary-label">Seats Booked:</span>
            <span class="summary-value"><%= booking.getSeatsBooked() %></span>
        </div>
        <div class="summary-item">
            <span class="summary-label">Booking Date:</span>
            <span class="summary-value"><%= booking.getBookingDate() %></span>
        </div>
        <div class="summary-item total-amount">
            <span class="summary-label">Total Amount:</span>
            <span class="summary-value">
                <i class="fas fa-rupee-sign"></i><%= booking.getTotalAmount() %>
            </span>
        </div>
    </div>

    <form action="submitPayment" method="post" id="paymentForm">
        <input type="hidden" name="bookingId" value="<%= booking.getId() %>">
        <input type="hidden" name="mode" id="paymentMode" value="card" required>
        <input type="hidden" name="amount" value="<%= booking.getTotalAmount() %>">

        <div class="form-group">
            <label for="paymentMethod">
                <i class="fas fa-wallet"></i> Select Payment Method
            </label>
            <div class="payment-methods">
                <div class="payment-option selected" data-value="card">
                    <div class="payment-icon">
                        <i class="fas fa-credit-card"></i>
                    </div>
                    <div class="payment-name">Credit/Debit Card</div>
                </div>
                <div class="payment-option" data-value="upi">
                    <div class="payment-icon">
                        <i class="fas fa-mobile-alt"></i>
                    </div>
                    <div class="payment-name">UPI</div>
                </div>
                <div class="payment-option" data-value="netbanking">
                    <div class="payment-icon">
                        <i class="fas fa-university"></i>
                    </div>
                    <div class="payment-name">Net Banking</div>
                </div>
            </div>
        </div>

        <div class="security-info">
            <i class="fas fa-shield-alt"></i>
            <span class="security-text">Your payment is secure and encrypted</span>
        </div>

        <div class="btn-container">
            <button type="submit">
                <i class="fas fa-lock"></i> Pay <i class="fas fa-rupee-sign"></i><%= booking.getTotalAmount() %>
            </button>
            <a href="bookingDetails.jsp" class="back-btn">
                <i class="fas fa-arrow-left"></i> Back to Booking
            </a>
        </div>
    </form>
    
    <% } else { %>
    <div class="error-message">
        <i class="fas fa-exclamation-triangle"></i>
        <h3>Booking Not Found</h3>
        <p>Sorry, we couldn't find the booking details for payment.</p>
        <a href="bookings.jsp" class="back-btn">
            <i class="fas fa-arrow-left"></i> Back to Bookings
        </a>
    </div>
    <% } %>
</div>

<script>
    // Payment method selection
    document.querySelectorAll('.payment-option').forEach(option => {
        option.addEventListener('click', function() {
            // Remove selected class from all options
            document.querySelectorAll('.payment-option').forEach(opt => {
                opt.classList.remove('selected');
            });
            
            // Add selected class to clicked option
            this.classList.add('selected');
            
            // Update hidden input value
            const paymentMode = this.getAttribute('data-value');
            document.getElementById('paymentMode').value = paymentMode;
        });
    });
    
    // Form submission animation
    document.getElementById('paymentForm').addEventListener('submit', function(e) {
        const button = this.querySelector('button[type="submit"]');
        const originalText = button.innerHTML;
        
        button.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Processing Payment...';
        button.disabled = true;
        
        // Simulate processing delay
        setTimeout(() => {
            button.innerHTML = originalText;
            button.disabled = false;
        }, 2000);
    });
</script>
</body>
</html>