<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Change Password</title>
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
    
    .page-header h1 {
        color: #1a2a6c;
        font-size: 2.2rem;
        font-weight: 700;
        margin-bottom: 10px;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 12px;
    }
    
    .page-header p {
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
        width: 100%;
        justify-content: center;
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
        width: auto;
    }
    
    .back-btn:hover {
        background: #1a2a6c;
        color: white;
        transform: translateY(-2px);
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
    
    @media (max-width: 768px) {
        .container {
            padding: 30px 25px;
        }
        
        .page-header h1 {
            font-size: 1.8rem;
        }
        
        button {
            padding: 14px 30px;
        }
    }
</style>
</head>
<body>
    <div class="container">
        <div class="page-header">
            <h1><i class="fas fa-key"></i> Change Password</h1>
            <p>Update your account password securely</p>
        </div>
        
        <form action="SubmitChangePass" method="post" id="changePasswordForm">
            <div class="form-group">
                <i class="fas fa-phone input-icon"></i>
                <input type="text" id="uContact" name="uContact" required placeholder="Enter your registered contact number">
            </div>
            
            <div class="form-group">
                <i class="fas fa-lock input-icon"></i>
                <input type="password" id="oldPassword" name="oldPassword" required placeholder="Enter your current password" class="password-field">
                <button type="button" class="toggle-password" data-target="oldPassword">
                    <i class="fas fa-eye"></i>
                </button>
            </div>
            
            <div class="form-group">
                <i class="fas fa-lock input-icon"></i>
                <input type="password" id="newPassword" name="newPassword" placeholder="Enter your new password" required class="password-field">
                <button type="button" class="toggle-password" data-target="newPassword">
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

            <div class="security-info">
                <i class="fas fa-shield-alt"></i>
                <span class="security-text">Your password change is secure and encrypted</span>
            </div>

            <div class="btn-container">
                <button type="submit">
                    <i class="fas fa-sync-alt"></i> Change Password
                </button>
                <a href="dashboard.jsp" class="back-btn">
                    <i class="fas fa-arrow-left"></i> Back to Dashboard
                </a>
            </div>
        </form>
    </div>

    <script>
        // Password visibility toggle
        document.querySelectorAll('.toggle-password').forEach(button => {
            button.addEventListener('click', function() {
                const targetId = this.getAttribute('data-target');
                const passwordField = document.getElementById(targetId);
                const icon = this.querySelector('i');
                
                if (passwordField.type === 'password') {
                    passwordField.type = 'text';
                    icon.classList.remove('fa-eye');
                    icon.classList.add('fa-eye-slash');
                } else {
                    passwordField.type = 'password';
                    icon.classList.remove('fa-eye-slash');
                    icon.classList.add('fa-eye');
                }
            });
        });
        
        // Password strength checker
        document.getElementById('newPassword').addEventListener('input', function() {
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
        document.getElementById('changePasswordForm').addEventListener('submit', function(e) {
            const newPassword = document.getElementById('newPassword').value;
            const contact = document.getElementById('uContact').value;
            
            // Basic validation
            if (newPassword.length < 8) {
                e.preventDefault();
                alert('Password must be at least 8 characters long');
                return;
            }
            
            if (!contact) {
                e.preventDefault();
                alert('Please enter your registered contact number');
                return;
            }
            
            // Show loading state
            const button = this.querySelector('button[type="submit"]');
            const originalText = button.innerHTML;
            button.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Changing Password...';
            button.disabled = true;
            
            // Re-enable after 2 seconds (in case of error)
            setTimeout(() => {
                button.innerHTML = originalText;
                button.disabled = false;
            }, 2000);
        });
    </script>
</body>
</html>