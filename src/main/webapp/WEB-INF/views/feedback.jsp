<%@ page import="com.r3sys.model.Event" %>
<%
    Event event = (Event) request.getAttribute("event");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Event Feedback</title>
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
        
        .event-info {
            background: #f8f9ff;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 25px;
            border-left: 4px solid #1a2a6c;
        }
        
        .event-info h3 {
            color: #1a2a6c;
            margin-bottom: 10px;
            font-size: 1.2rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .event-details {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }
        
        .event-detail {
            display: flex;
            justify-content: space-between;
            padding: 5px 0;
            border-bottom: 1px solid #eaeaea;
        }
        
        .detail-label {
            font-weight: 600;
            color: #555;
        }
        
        .detail-value {
            color: #1a2a6c;
            font-weight: 500;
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
        
        .rating-container {
            display: flex;
            justify-content: center;
            gap: 8px;
            margin: 20px 0;
            flex-direction: row-reverse;
        }
        
        .rating-input {
            display: none;
        }
        
        .rating-label {
            font-size: 2.5rem;
            color: #e0e0e0;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            text-shadow: 1px 1px 3px rgba(0,0,0,0.2);
        }
        
        .rating-label:hover,
        .rating-label:hover ~ .rating-label {
            color: #ffc107;
            transform: scale(1.2);
        }
        
        .rating-input:checked ~ .rating-label {
            color: #ffc107;
        }
        
        .rating-input:checked + .rating-label {
            color: #ff9800;
            transform: scale(1.3);
            filter: drop-shadow(0 0 8px rgba(255, 152, 0, 0.6));
        }
        
        textarea {
            width: 100%;
            padding: 15px;
            border: 2px solid #e1e5ee;
            border-radius: 10px;
            font-size: 16px;
            transition: all 0.3s ease;
            background-color: #f8f9fa;
            resize: vertical;
            min-height: 120px;
            font-family: inherit;
        }
        
        textarea:focus {
            outline: none;
            border-color: #1a2a6c;
            background-color: white;
            box-shadow: 0 0 0 3px rgba(26, 42, 108, 0.1);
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
        
        .character-count {
            text-align: right;
            font-size: 14px;
            color: #666;
            margin-top: 5px;
        }
        
        .required {
            color: #c62828;
        }
        
        @media (max-width: 768px) {
            .container {
                padding: 30px 25px;
            }
            
            .page-header h2 {
                font-size: 1.7rem;
            }
            
            button {
                width: 100%;
                justify-content: center;
            }
            
            .rating-label {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="page-header">
            <h2><i class="fas fa-comment-dots"></i> Event Feedback</h2>
            <p>Share your experience with us</p>
        </div>

        <% if (event != null) { %>
        <div class="event-info">
            <h3><i class="fas fa-info-circle"></i> Event Details</h3>
            <div class="event-details">
                <div class="event-detail">
                    <span class="detail-label">Event Name:</span>
                    <span class="detail-value"><%= event.getEventName() %></span>
                </div>
                <div class="event-detail">
                    <span class="detail-label">Category:</span>
                    <span class="detail-value"><%= event.getCategory() %></span>
                </div>
                <div class="event-detail">
                    <span class="detail-label">Date:</span>
                    <span class="detail-value"><%= event.getDate() %></span>
                </div>
                <div class="event-detail">
                    <span class="detail-label">Venue:</span>
                    <span class="detail-value"><%= event.getLocation() %></span>
                </div>
            </div>
        </div>
        <% } %>

        <form action="submitFeedback" method="post">
            <input type="hidden" name="eventId" value="<%= event != null ? event.getId() : "" %>">

            <div class="form-group">
                <label for="rating">
                    <i class="fas fa-star"></i> Rating <span class="required">*</span>
                </label>
                <div class="rating-container">
                    <% for (int i = 5; i >= 1; i--) { %>
                    <input type="radio" id="star<%= i %>" name="rating" value="<%= i %>" class="rating-input" <%= i == 5 ? "checked" : "" %>>
                    <label for="star<%= i %>" class="rating-label">
                        <i class="fas fa-star"></i>
                    </label>
                    <% } %>
                </div>
                <div style="text-align: center; color: #666; font-size: 14px; margin-top: 5px;">
                    (1 = Poor, 5 = Excellent)
                </div>
            </div>

            <div class="form-group">
                <label for="comment">
                    <i class="fas fa-edit"></i> Your Feedback <span class="required">*</span>
                </label>
                <textarea 
                    id="comment" 
                    name="comment" 
                    placeholder="Please share your experience with this event. What did you like? What could be improved?" 
                    required
                    maxlength="500"
                    oninput="updateCharacterCount(this)"></textarea>
                <div class="character-count">
                    <span id="charCount">0</span>/500 characters
                </div>
            </div>

            <div class="btn-container">
                <button type="submit">
                    <i class="fas fa-paper-plane"></i> Submit Feedback
                </button>
                <br>
                <a href="browseEvents" class="back-btn">
                    <i class="fas fa-arrow-left"></i> Back to Events
                </a>
            </div>
        </form>
    </div>

    <script>
        function updateCharacterCount(textarea) {
            const charCount = textarea.value.length;
            document.getElementById('charCount').textContent = charCount;
            
            // Change color when approaching limit
            const charCountElement = document.getElementById('charCount');
            if (charCount > 450) {
                charCountElement.style.color = '#c62828';
                charCountElement.style.fontWeight = 'bold';
            } else if (charCount > 400) {
                charCountElement.style.color = '#ef6c00';
            } else {
                charCountElement.style.color = '#666';
                charCountElement.style.fontWeight = 'normal';
            }
        }
        
        // Initialize character count on page load
        document.addEventListener('DOMContentLoaded', function() {
            const textarea = document.getElementById('comment');
            updateCharacterCount(textarea);
        });
        
        // Add animation to rating stars
        document.querySelectorAll('.rating-label').forEach(star => {
            star.addEventListener('mouseenter', function() {
                this.style.transform = 'scale(1.3)';
            });
            
            star.addEventListener('mouseleave', function() {
                this.style.transform = 'scale(1)';
            });
        });
    </script>
</body>
</html>