<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>User Login</title>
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
    
    .login-container {
        width: 100%;
        max-width: 450px;
        background: rgba(255, 255, 255, 0.95);
        border-radius: 16px;
        box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
        padding: 40px;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        backdrop-filter: blur(10px);
        border: 1px solid rgba(255, 255, 255, 0.2);
    }
    
    .login-container:hover {
        transform: translateY(-5px);
        box-shadow: 0 20px 40px rgba(0, 0, 0, 0.25);
    }
    
    .login-header {
        text-align: center;
        margin-bottom: 35px;
    }
    
    .login-header i {
        font-size: 3.5rem;
        color: #1a2a6c;
        margin-bottom: 15px;
        display: block;
    }
    
    .login-header h1 {
        font-size: 2rem;
        color: #1a2a6c;
        font-weight: 700;
        margin-bottom: 8px;
    }
    
    .login-header p {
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
    
    .btn-container {
        margin-top: 30px;
    }
    
    button {
        width: 100%;
        padding: 16px;
        background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
        color: white;
        border: none;
        border-radius: 10px;
        font-size: 1.1rem;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 4px 15px rgba(26, 42, 108, 0.3);
        display: flex;
        align-items: center;
        justify-content: center;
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
    
    .login-footer {
        text-align: center;
        margin-top: 25px;
        padding-top: 20px;
        border-top: 1px solid #eaeaea;
    }
    
    .login-footer p {
        color: #666;
        font-size: 0.9rem;
        margin-bottom: 15px;
    }
    
    .footer-links {
        display: flex;
        justify-content: center;
        gap: 20px;
        flex-wrap: wrap;
    }
    
    .footer-link {
        color: #1a2a6c;
        text-decoration: none;
        font-weight: 600;
        font-size: 0.9rem;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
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
    
    .remember-forgot {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-top: 15px;
        font-size: 0.9rem;
    }
    
    .remember-me {
        display: flex;
        align-items: center;
        gap: 8px;
        color: #666;
    }
    
    .remember-me input {
        width: auto;
        padding: 0;
        margin: 0;
    }
    
    .forgot-password {
        color: #1a2a6c;
        text-decoration: none;
        font-weight: 500;
        transition: color 0.3s ease;
    }
    
    .forgot-password:hover {
        color: #4dabf7;
        text-decoration: underline;
    }
    
    @media (max-width: 480px) {
        .login-container {
            padding: 30px 25px;
        }
        
        .login-header h1 {
            font-size: 1.7rem;
        }
        
        input {
            padding: 13px 13px 13px 40px;
        }
        
        .footer-links {
            flex-direction: column;
            gap: 10px;
        }
        
        .footer-link {
            justify-content: center;
        }
        
        .remember-forgot {
            flex-direction: column;
            gap: 10px;
            align-items: flex-start;
        }
    }
</style>
</head>
<body>
    <div class="decoration dec1"></div>
    <div class="decoration dec2"></div>
    <div class="decoration dec3"></div>
    
    <div class="login-container">
        <div class="login-header">
            <i class="fas fa-user"></i>
            <h1>User Login</h1>
            <p>Welcome back! Please sign in to your account</p>
        </div>
        
        <form action="SubmitUserLogin" method="post" id="loginForm">
            <div class="form-group">
                <i class="fas fa-envelope input-icon"></i>
                <input type="text" name="uEmail" placeholder="Enter email" required>
            </div>
            
            <div class="form-group">
                <i class="fas fa-lock input-icon"></i>
                <input type="password" name="uPassword" id="password" placeholder="Enter password" required>
                <button type="button" class="toggle-password" onclick="togglePassword()">
                    <i class="fas fa-eye"></i>
                </button>
            </div>

            <div class="remember-forgot">
                <label class="remember-me">
                    <input type="checkbox" name="remember">
                    Remember me
                </label>
                <a href="userChangePassword" class="forgot-password">
                    Forgot Password?
                </a>
            </div>
            
            <div class="btn-container">
                <button type="submit">
                    <i class="fas fa-sign-in-alt"></i>
                    Sign In
                </button>
            </div>
        </form>
        
        <div class="login-footer">
            <p>Don't have an account?</p>
            <div class="footer-links">
                <a href="userRegister" class="footer-link">
                    <i class="fas fa-user-plus"></i>
                    Register here
                </a>
                <a href="userChangePassword" class="footer-link">
                    <i class="fas fa-key"></i>
                    Change Password
                </a>
            </div>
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
        
        // Form submission animation
        document.getElementById('loginForm').addEventListener('submit', function(e) {
            const button = this.querySelector('button[type="submit"]');
            const originalText = button.innerHTML;
            
            button.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Signing In...';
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