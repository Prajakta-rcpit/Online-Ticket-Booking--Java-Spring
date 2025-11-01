<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>User Registration</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    
    body {
        background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 20px;
    }
    
    .register-container {
        width: 100%;
        max-width: 500px;
        background: rgba(255, 255, 255, 0.95);
        border-radius: 16px;
        box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
        padding: 40px;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        backdrop-filter: blur(10px);
        border: 1px solid rgba(255, 255, 255, 0.2);
    }
    
    .register-container:hover {
        transform: translateY(-5px);
        box-shadow: 0 20px 40px rgba(0, 0, 0, 0.25);
    }
    
    .register-header {
        text-align: center;
        margin-bottom: 35px;
    }
    
    .register-header i {
        font-size: 3.5rem;
        color: #1a2a6c;
        margin-bottom: 15px;
        display: block;
    }
    
    .register-header h1 {
        font-size: 2rem;
        color: #1a2a6c;
        font-weight: 700;
        margin-bottom: 8px;
    }
    
    .register-header p {
        color: #666;
        font-size: 1rem;
    }
    
    .form-group {
        margin-bottom: 25px;
        position: relative;
    }
    
    .input-icon {
        position: absolute;
        left: 15px;
        top: 50%;
        transform: translateY(-50%);
        color: #1a2a6c;
        font-size: 1.1rem;
    }
    
    input {
        width: 100%;
        padding: 15px 15px 15px 45px;
        border: 2px solid #e1e5ee;
        border-radius: 10px;
        font-size: 1rem;
        transition: all 0.3s ease;
        background-color: #f8f9fa;
    }
    
    input:focus {
        outline: none;
        border-color: #1a2a6c;
        background-color: white;
        box-shadow: 0 0 0 3px rgba(26, 42, 108, 0.1);
    }
    
    input::placeholder {
        color: #a0a4b0;
    }
    
    .password-strength {
        margin-top: 8px;
        height: 4px;
        background: #e1e5ee;
        border-radius: 2px;
        overflow: hidden;
    }
    
    .strength-bar {
        height: 100%;
        width: 0%;
        transition: all 0.3s ease;
        border-radius: 2px;
    }
    
    .strength-weak {
        background: #c62828;
        width: 33%;
    }
    
    .strength-medium {
        background: #ef6c00;
        width: 66%;
    }
    
    .strength-strong {
        background: #2e7d32;
        width: 100%;
    }
    
    .strength-text {
        font-size: 12px;
        color: #666;
        margin-top: 5px;
        text-align: right;
    }
    
    .toggle-password {
        position: absolute;
        right: 15px;
        top: 50%;
        transform: translateY(-50%);
        background: none;
        border: none;
        color: #666;
        cursor: pointer;
        font-size: 1rem;
        padding: 5px;
        width: auto;
    }
    
    .toggle-password:hover {
        color: #1a2a6c;
        background: none;
        transform: translateY(-50%);
        box-shadow: none;
    }
    
    .btn-container {
        text-align: center;
        margin-top: 30px;
    }
    
    button {
        width: 100%;
        padding: 16px;
        background: linear-gradient(135deg, #2e7d32, #4caf50);
        color: white;
        border: none;
        border-radius: 10px;
        font-size: 1.1rem;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 4px 15px rgba(46, 125, 50, 0.3);
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
    }
    
    button:hover {
        background: linear-gradient(135deg, #4caf50, #66bb6a);
        transform: translateY(-3px);
        box-shadow: 0 6px 20px rgba(46, 125, 50, 0.4);
    }
    
    button:active {
        transform: translateY(-1px);
    }
    
    .register-footer {
        text-align: center;
        margin-top: 25px;
        padding-top: 20px;
        border-top: 1px solid #eaeaea;
    }
    
    .register-footer p {
        color: #666;
        font-size: 0.9rem;
        margin-bottom: 15px;
    }
    
    .footer-link {
        color: #1a2a6c;
        text-decoration: none;
        font-weight: 600;
        font-size: 0.9rem;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 5px;
        padding: 8px 12px;
        border-radius: 6px;
    }
    
    .footer-link:hover {
        color: #4dabf7;
        background: #f8f9ff;
        transform: translateY(-2px);
    }
    
    .decoration {
        position: absolute;
        width: 100px;
        height: 100px;
        border-radius: 50%;
        background: rgba(255, 255, 255, 0.1);
        animation: float 6s ease-in-out infinite;
        z-index: -1;
    }
    
    .dec1 {
        top: 10%;
        left: 10%;
        width: 80px;
        height: 80px;
        animation-delay: 0s;
    }
    
    .dec2 {
        bottom: 15%;
        right: 10%;
        width: 120px;
        height: 120px;
        animation-delay: 2s;
    }
    
    .dec3 {
        top: 40%;
        right: 20%;
        width: 60px;
        height: 60px;
        animation-delay: 4s;
    }
    
    @keyframes float {
        0% { transform: translateY(0) rotate(0deg); }
        50% { transform: translateY(-20px) rotate(180deg); }
        100% { transform: translateY(0) rotate(360deg); }
    }
    
    .password-requirements {
        background: #f8f9ff;
        border-radius: 8px;
        padding: 15px;
        margin-top: 20px;
        border-left: 3px solid #1a2a6c;
    }
    
    .password-requirements h4 {
        color: #1a2a6c;
        margin-bottom: 10px;
        font-size: 14px;
        display: flex;
        align-items: center;
        gap: 8px;
    }
    
    .requirement {
        display: flex;
        align-items: center;
        gap: 8px;
        margin-bottom: 5px;
        font-size: 13px;
        color: #666;
    }
    
    .requirement i {
        font-size: 12px;
        color: #ccc;
    }
    
    .requirement.valid i {
        color: #2e7d32;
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
    
    @media (max-width: 480px) {
        .register-container {
            padding: 30px 25px;
        }
        
        .register-header h1 {
            font-size: 1.7rem;
        }
        
        input {
            padding: 13px 13px 13px 40px;
        }
    }
</style>
</head>
<body>
    <div class="decoration dec1"></div>
    <div class="decoration dec2"></div>
    <div class="decoration dec3"></div>
    
    <div class="register-container">
        <div class="register-header">
            <i class="fas fa-user-plus"></i>
            <h1>Create Account</h1>
            <p>Join us and start booking amazing events</p>
        </div>
        
        <form action="SubmitUserRegister" method="post" id="registerForm">
            <div class="form-group">
                <i class="fas fa-user input-icon"></i>
                <input type="text" name="uName" placeholder="Enter your full name" required>
            </div>
            
            <div class="form-group">
                <i class="fas fa-envelope input-icon"></i>
                <input type="text" name="uEmail" placeholder="Enter your email address" required>
            </div>
            
            <div class="form-group">
                <i class="fas fa-lock input-icon"></i>
                <input type="password" name="uPassword" id="password" placeholder="Create a strong password" required>
                <button type="button" class="toggle-password" onclick="togglePassword()">
                    <i class="fas fa-eye"></i>
                </button>
                
                <div class="password-strength">
                    <div class="strength-bar" id="strengthBar"></div>
                </div>
                <div class="strength-text" id="strengthText">Password strength</div>
            </div>

            <div class="password-requirements">
                <h4><i class="fas fa-info-circle"></i> Password Requirements</h4>
                <div class="requirement" id="reqLength">
                    <i class="fas fa-circle"></i> At least 8 characters
                </div>
                <div class="requirement" id="reqUppercase">
                    <i class="fas fa-circle"></i> One uppercase letter
                </div>
                <div class="requirement" id="reqLowercase">
                    <i class="fas fa-circle"></i> One lowercase letter
                </div>
                <div class="requirement" id="reqNumber">
                    <i class="fas fa-circle"></i> One number
                </div>
                <div class="requirement" id="reqSpecial">
                    <i class="fas fa-circle"></i> One special character
                </div>
            </div>
            
            <div class="form-group">
                <i class="fas fa-phone input-icon"></i>
                <input type="text" name="uContact" placeholder="Enter your contact number" required>
            </div>

            <div class="security-info">
                <i class="fas fa-shield-alt"></i>
                <span class="security-text">Your information is secure and encrypted</span>
            </div>
            
            <div class="btn-container">
                <button type="submit">
                    <i class="fas fa-user-plus"></i>
                    Create Account
                </button>
            </div>
        </form>
        
        <div class="register-footer">
            <p>Already have an account?</p>
            <a href="userLogin.jsp" class="footer-link">
                <i class="fas fa-sign-in-alt"></i>
                Sign in to your account
            </a>
        </div>
    </div>

    <script>
        // Password visibility toggle
        function togglePassword() {
            const passwordField = document.getElementById('password');
            const icon = document.querySelector('.toggle-password i');
            
            if (passwordField.type === 'password') {
                passwordField.type = 'text';
                icon.classList.remove('fa-eye');
                icon.classList.add('fa-eye-slash');
            } else {
                passwordField.type = 'password';
                icon.classList.remove('fa-eye-slash');
                icon.classList.add('fa-eye');
            }
        }
        
        // Password strength checker
        document.getElementById('password').addEventListener('input', function() {
            const password = this.value;
            const strengthBar = document.getElementById('strengthBar');
            const strengthText = document.getElementById('strengthText');
            
            // Reset requirements
            document.querySelectorAll('.requirement').forEach(req => {
                req.classList.remove('valid');
            });
            
            let strength = 0;
            
            // Check length
            if (password.length >= 8) {
                strength += 20;
                document.getElementById('reqLength').classList.add('valid');
            }
            
            // Check uppercase
            if (/[A-Z]/.test(password)) {
                strength += 20;
                document.getElementById('reqUppercase').classList.add('valid');
            }
            
            // Check lowercase
            if (/[a-z]/.test(password)) {
                strength += 20;
                document.getElementById('reqLowercase').classList.add('valid');
            }
            
            // Check numbers
            if (/[0-9]/.test(password)) {
                strength += 20;
                document.getElementById('reqNumber').classList.add('valid');
            }
            
            // Check special characters
            if (/[^A-Za-z0-9]/.test(password)) {
                strength += 20;
                document.getElementById('reqSpecial').classList.add('valid');
            }
            
            // Update strength bar and text
            strengthBar.className = 'strength-bar';
            if (strength <= 40) {
                strengthBar.classList.add('strength-weak');
                strengthText.textContent = 'Weak password';
                strengthText.style.color = '#c62828';
            } else if (strength <= 80) {
                strengthBar.classList.add('strength-medium');
                strengthText.textContent = 'Medium strength';
                strengthText.style.color = '#ef6c00';
            } else {
                strengthBar.classList.add('strength-strong');
                strengthText.textContent = 'Strong password';
                strengthText.style.color = '#2e7d32';
            }
        });
        
        // Form submission handler
        document.getElementById('registerForm').addEventListener('submit', function(e) {
            const password = document.getElementById('password').value;
            const contact = document.querySelector('input[name="uContact"]').value;
            const email = document.querySelector('input[name="uEmail"]').value;
            const name = document.querySelector('input[name="uName"]').value;
            
            // Basic validation
            if (password.length < 8) {
                e.preventDefault();
                alert('Password must be at least 8 characters long');
                return;
            }
            
            if (!name) {
                e.preventDefault();
                alert('Please enter your full name');
                return;
            }
            
            if (!email) {
                e.preventDefault();
                alert('Please enter your email address');
                return;
            }
            
            if (!contact) {
                e.preventDefault();
                alert('Please enter your contact number');
                return;
            }
            
            // Show loading state
            const button = this.querySelector('button[type="submit"]');
            const originalText = button.innerHTML;
            button.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Creating Account...';
            button.disabled = true;
            
            // Re-enable after 2 seconds (in case of error)
            setTimeout(() => {
                button.innerHTML = originalText;
                button.disabled = false;
            }, 2000);
        });
        
        // Add focus effects to inputs
        document.querySelectorAll('input').forEach(input => {
            input.addEventListener('focus', function() {
                this.parentElement.style.transform = 'translateY(-2px)';
            });
            
            input.addEventListener('blur', function() {
                this.parentElement.style.transform = 'translateY(0)';
            });
        });
    </script>
</body>
</html>