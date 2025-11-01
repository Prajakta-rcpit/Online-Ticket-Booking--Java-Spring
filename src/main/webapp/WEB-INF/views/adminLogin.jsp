<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Admin Login</title>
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
    }
    
    .login-footer a {
        color: #1a2a6c;
        text-decoration: none;
        font-weight: 600;
        transition: color 0.3s ease;
    }
    
    .login-footer a:hover {
        color: #4dabf7;
        text-decoration: underline;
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
    }
</style>
</head>
<body>
    <div class="decoration dec1"></div>
    <div class="decoration dec2"></div>
    <div class="decoration dec3"></div>
    
    <div class="login-container">
        <div class="login-header">
            <i class="fas fa-user-shield"></i>
            <h1>Admin Login</h1>
            <p>Access your admin dashboard</p>
        </div>
        
        <form action="SubmitLogin" method="post">
            <div class="form-group">
                <i class="fas fa-envelope input-icon"></i>
                <input type="text" name="email" placeholder="Enter email" required>
            </div>
            
            <div class="form-group">
                <i class="fas fa-lock input-icon"></i>
                <input type="password" name="pass" placeholder="Enter password" required>
            </div>
            
            <div class="btn-container">
                <button type="submit">
                    <i class="fas fa-sign-in-alt"></i>
                    Sign In
                </button>
            </div>
        </form>
        
        <div class="login-footer">
            <p>Having trouble? <a href="#">Contact Support</a></p>
        </div>
    </div>
</body>
</html>