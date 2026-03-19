<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Medical Insurance Management System - Login</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        
        /* Navigation Bar */
        .navbar {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: white;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        
        .navbar-brand {
            font-size: 24px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .navbar-brand i {
            font-size: 28px;
        }
        
        /* Main Container */
        .main-container {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 20px;
        }
        
        .login-wrapper {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
            max-width: 1000px;
            width: 100%;
            align-items: center;
        }
        
        .login-info {
            color: white;
            padding: 20px;
        }
        
        .login-info h2 {
            font-size: 36px;
            margin-bottom: 20px;
            line-height: 1.4;
        }
        
        .login-info p {
            font-size: 16px;
            margin-bottom: 20px;
            opacity: 0.95;
            line-height: 1.6;
        }
        
        .features {
            list-style: none;
        }
        
        .features li {
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 14px;
        }
        
        .features i {
            font-size: 18px;
            color: #ffd700;
        }
        
        .login-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            padding: 50px 40px;
            animation: slideIn 0.5s ease-out;
        }
        
        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .login-card-header {
            text-align: center;
            margin-bottom: 35px;
        }
        
        .login-card-header h1 {
            color: #333;
            font-size: 28px;
            margin-bottom: 8px;
        }
        
        .login-card-header p {
            color: #666;
            font-size: 14px;
        }
        
        .form-group {
            margin-bottom: 24px;
        }
        
        .form-group label {
            display: block;
            color: #333;
            font-weight: 600;
            margin-bottom: 10px;
            font-size: 14px;
        }
        
        .form-group-wrapper {
            position: relative;
        }
        
        .form-group input {
            width: 100%;
            padding: 14px 16px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s;
            background: #f9f9f9;
        }
        
        .form-group input:focus {
            outline: none;
            border-color: #667eea;
            background: white;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        
        .form-group input::placeholder {
            color: #aaa;
        }
        
        .input-icon {
            position: absolute;
            right: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: #999;
            font-size: 16px;
        }
        
        .error-message {
            color: #d32f2f;
            font-size: 13px;
            margin-top: 8px;
            display: none;
            animation: shake 0.4s;
        }
        
        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-5px); }
            75% { transform: translateX(5px); }
        }
        
        .error-message.show {
            display: block;
        }
        
        .alert {
            padding: 14px 16px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: none;
            animation: slideDown 0.3s ease-out;
        }
        
        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .alert.show {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .alert-error {
            background: #ffebee;
            border: 2px solid #d32f2f;
            color: #d32f2f;
        }
        
        .alert-success {
            background: #e8f5e9;
            border: 2px solid #388e3c;
            color: #388e3c;
        }
        
        .checkbox-group {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
            font-size: 14px;
        }
        
        .checkbox-group input[type="checkbox"] {
            width: 18px;
            height: 18px;
            cursor: pointer;
            accent-color: #667eea;
        }
        
        .checkbox-group label {
            cursor: pointer;
            color: #666;
        }
        
        .forgot-password {
            color: #667eea;
            text-decoration: none;
            font-weight: 500;
        }
        
        .forgot-password:hover {
            text-decoration: underline;
        }
        
        .login-button {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 8px;
        }
        
        .login-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
        }
        
        .login-button:active {
            transform: translateY(0);
        }
        
        .login-button:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none;
        }
        
        .spinner {
            width: 16px;
            height: 16px;
            border: 2px solid rgba(255, 255, 255, 0.3);
            border-top-color: white;
            border-radius: 50%;
            animation: spin 0.6s linear infinite;
            display: none;
        }
        
        @keyframes spin {
            to { transform: rotate(360deg); }
        }
        
        .spinner.show {
            display: inline-block;
        }
        
        .divider {
            text-align: center;
            margin: 24px 0;
            color: #999;
            font-size: 13px;
        }
        
        .auth-link {
            text-align: center;
            margin-top: 24px;
            color: #666;
            font-size: 14px;
        }
        
        .auth-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
        }
        
        .auth-link a:hover {
            text-decoration: underline;
        }
        
        /* Footer */
        .footer {
            background: rgba(0, 0, 0, 0.2);
            color: white;
            text-align: center;
            padding: 20px;
            font-size: 13px;
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            .login-wrapper {
                grid-template-columns: 1fr;
                gap: 30px;
            }
            
            .login-info {
                display: none;
            }
            
            .login-card {
                padding: 35px 25px;
            }
            
            .login-card-header h1 {
                font-size: 24px;
            }
            
            .navbar {
                padding: 12px 20px;
            }
            
            .navbar-brand {
                font-size: 18px;
            }
        }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar">
        <div class="navbar-brand">
            <i class="fas fa-hospital"></i>
            Medical Insurance System
        </div>
    </nav>
    
    <!-- Main Content -->
    <div class="main-container">
        <div class="login-wrapper">
            <!-- Left Side - Information (hidden on mobile) -->
            <div class="login-info">
                <h2>Welcome Back</h2>
                <p>Manage your medical insurance policies and claims efficiently with our comprehensive management system.</p>
                
                <ul class="features">
                    <li>
                        <i class="fas fa-check-circle"></i>
                        <span>Secure and reliable platform</span>
                    </li>
                    <li>
                        <i class="fas fa-check-circle"></i>
                        <span>Easy policy management</span>
                    </li>
                    <li>
                        <i class="fas fa-check-circle"></i>
                        <span>Quick claim processing</span>
                    </li>
                    <li>
                        <i class="fas fa-check-circle"></i>
                        <span>24/7 support available</span>
                    </li>
                </ul>
            </div>
            
            <!-- Right Side - Login Form -->
            <div class="login-card">
                <div class="login-card-header">
                    <h1>Sign In</h1>
                    <p>Enter your credentials to access your account</p>
                </div>
                
                <!-- Alert Messages -->
                <div id="alertContainer"></div>
                
                <form id="loginForm">
                    <!-- Email Field -->
                    <div class="form-group">
                        <label for="email">Email Address</label>
                        <div class="form-group-wrapper">
                            <input 
                                type="email" 
                                id="email" 
                                name="email" 
                                placeholder="Enter your email address" 
                                required
                                autocomplete="email"
                            >
                            <i class="fas fa-envelope input-icon"></i>
                        </div>
                        <div class="error-message" id="emailError"></div>
                    </div>
                    
                    <!-- Password Field -->
                    <div class="form-group">
                        <label for="password">Password</label>
                        <div class="form-group-wrapper">
                            <input 
                                type="password" 
                                id="password" 
                                name="password" 
                                placeholder="Enter your password" 
                                required
                                autocomplete="current-password"
                            >
                            <i class="fas fa-lock input-icon" id="lockIcon"></i>
                        </div>
                        <div class="error-message" id="passwordError"></div>
                    </div>
                    
                    <!-- Remember Me & Forgot Password -->
                    <div class="checkbox-group">
                        <label style="display: flex; align-items: center; gap: 8px;">
                            <input type="checkbox" id="rememberMe" name="rememberMe">
                            Remember me
                        </label>
                        <a href="#" class="forgot-password">Forgot Password?</a>
                    </div>
                    
                    <!-- Submit Button -->
                    <button type="submit" class="login-button" id="submitBtn">
                        <span class="spinner" id="spinner"></span>
                        <span id="btnText">Sign In</span>
                    </button>
                </form>
                
                <!-- Register Link -->
                <div class="auth-link">
                    Don't have an account? <a href="${pageContext.request.contextPath}/register.jsp">Create one now</a>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Footer -->
    <footer class="footer">
        <p>&copy; 2026 Medical Insurance Management System. All rights reserved.</p>
    </footer>
    
    <script>
        const loginForm = document.getElementById('loginForm');
        const emailInput = document.getElementById('email');
        const passwordInput = document.getElementById('password');
        const submitBtn = document.getElementById('submitBtn');
        const spinner = document.getElementById('spinner');
        const btnText = document.getElementById('btnText');
        const alertContainer = document.getElementById('alertContainer');
        
        // Show Alert Function
        function showAlert(message, type = 'error') {
            const alertDiv = document.createElement('div');
            alertDiv.className = `alert alert-${type} show`;
            alertDiv.innerHTML = `
                <i class="fas fa-${type === 'error' ? 'exclamation-circle' : 'check-circle'}"></i>
                <span>${message}</span>
            `;
            alertContainer.innerHTML = '';
            alertContainer.appendChild(alertDiv);
            
            // Auto-hide success alerts
            if (type === 'success') {
                setTimeout(() => {
                    alertDiv.style.display = 'none';
                }, 3000);
            }
        }
        
        // Clear Alert
        function clearAlert() {
            alertContainer.innerHTML = '';
        }
        
        // Validate Email
        function validateEmail(email) {
            const regex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            return regex.test(email);
        }
        
        // Real-time validation
        emailInput.addEventListener('blur', function() {
            const emailError = document.getElementById('emailError');
            if (this.value && !validateEmail(this.value)) {
                emailError.textContent = 'Please enter a valid email address';
                emailError.classList.add('show');
                this.style.borderColor = '#d32f2f';
            } else {
                emailError.classList.remove('show');
                this.style.borderColor = '#e0e0e0';
            }
        });
        
        emailInput.addEventListener('focus', function() {
            this.style.borderColor = '#667eea';
        });
        
        passwordInput.addEventListener('blur', function() {
            const passwordError = document.getElementById('passwordError');
            if (this.value && this.value.length < 6) {
                passwordError.textContent = 'Password must be at least 6 characters';
                passwordError.classList.add('show');
                this.style.borderColor = '#d32f2f';
            } else {
                passwordError.classList.remove('show');
                this.style.borderColor = '#e0e0e0';
            }
        });
        
        passwordInput.addEventListener('focus', function() {
            this.style.borderColor = '#667eea';
        });
        
        // Form Submission
        loginForm.addEventListener('submit', async function(e) {
            e.preventDefault();
            clearAlert();
            
            const email = emailInput.value.trim();
            const password = passwordInput.value;
            
            // Validation
            if (!validateEmail(email)) {
                showAlert('Please enter a valid email address', 'error');
                emailInput.focus();
                return;
            }
            
            if (password.length < 6) {
                showAlert('Password must be at least 6 characters', 'error');
                passwordInput.focus();
                return;
            }
            
            // Disable button and show loading state
            submitBtn.disabled = true;
            spinner.classList.add('show');
            btnText.textContent = 'Signing in...';
            
            try {
                const response = await fetch('${pageContext.request.contextPath}/api/auth/login', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                    },
                    body: JSON.stringify({ email, password })
                });
                
                const data = await response.json();
                
                if (response.ok) {
                    // Store auth token and user data
                    localStorage.setItem('token', data.token);
                    localStorage.setItem('user', JSON.stringify(data.user));
                    
                    if (document.getElementById('rememberMe').checked) {
                        localStorage.setItem('rememberEmail', email);
                    }
                    
                    showAlert('Login successful! Redirecting...', 'success');
                    
                    // Redirect after a short delay
                    setTimeout(() => {
                        window.location.href = '${pageContext.request.contextPath}/dashboard.jsp';
                    }, 1000);
                } else {
                    showAlert(data.message || 'Invalid email or password', 'error');
                }
            } catch (error) {
                console.error('Error:', error);
                showAlert('An error occurred. Please try again later.', 'error');
            } finally {
                // Reset button state
                submitBtn.disabled = false;
                spinner.classList.remove('show');
                btnText.textContent = 'Sign In';
            }
        });
        
        // Pre-fill email if remembered
        window.addEventListener('load', function() {
            const rememberedEmail = localStorage.getItem('rememberEmail');
            if (rememberedEmail) {
                emailInput.value = rememberedEmail;
                document.getElementById('rememberMe').checked = true;
            }
        });
    </script>
</body>
</html>
