<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Medical Insurance Management System</title>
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
        }
        
        .navbar {
            background: rgba(0, 0, 0, 0.2);
            color: white;
            padding: 20px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            backdrop-filter: blur(10px);
        }
        
        .navbar-brand {
            font-size: 24px;
            font-weight: 600;
        }
        
        .navbar-links {
            display: flex;
            gap: 20px;
        }
        
        .navbar-links a {
            color: white;
            text-decoration: none;
            font-weight: 500;
            padding: 10px 15px;
            border-radius: 5px;
            transition: background 0.3s;
        }
        
        .navbar-links a:hover {
            background: rgba(255, 255, 255, 0.2);
        }
        
        .hero-section {
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: calc(100vh - 80px);
            color: white;
            text-align: center;
            padding: 20px;
        }
        
        .hero-content {
            max-width: 800px;
        }
        
        .hero-content h1 {
            font-size: 48px;
            margin-bottom: 20px;
            font-weight: 700;
        }
        
        .hero-content p {
            font-size: 20px;
            margin-bottom: 30px;
            opacity: 0.9;
        }
        
        .hero-buttons {
            display: flex;
            gap: 15px;
            justify-content: center;
            flex-wrap: wrap;
        }
        
        .btn {
            padding: 15px 40px;
            font-size: 16px;
            font-weight: 600;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        
        .btn-primary {
            background: white;
            color: #667eea;
        }
        
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        }
        
        .btn-secondary {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: 2px solid white;
        }
        
        .btn-secondary:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: translateY(-2px);
        }
        
        .features-section {
            background: white;
            padding: 60px 30px;
            margin-top: 30px;
        }
        
        .features-container {
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .section-title {
            text-align: center;
            color: #2c3e50;
            font-size: 36px;
            margin-bottom: 50px;
        }
        
        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 30px;
        }
        
        .feature-card {
            background: #f8f9fa;
            padding: 30px;
            border-radius: 8px;
            text-align: center;
            transition: transform 0.3s, box-shadow 0.3s;
        }
        
        .feature-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        }
        
        .feature-icon {
            font-size: 48px;
            margin-bottom: 20px;
        }
        
        .feature-card h3 {
            color: #2c3e50;
            margin-bottom: 15px;
            font-size: 20px;
        }
        
        .feature-card p {
            color: #7f8c8d;
            line-height: 1.6;
        }
        
        .footer {
            background: #2c3e50;
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: 30px;
        }
        
        .isLoggedIn {
            display: none;
        }
        
        .isLoggedIn.show {
            display: block;
        }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <div class="navbar">
        <div class="navbar-brand">🏥 MediCare Insurance</div>
        <div class="navbar-links" id="navLinks">
            <a href="#" onclick="redirectToLogin()">Login</a>
            <a href="#" onclick="redirectToRegister()">Register</a>
        </div>
        <div class="navbar-links isLoggedIn" id="loggedInLinks">
            <a href="#" onclick="redirectToDashboard()">Dashboard</a>
            <a href="#" onclick="logout()">Logout</a>
        </div>
    </div>
    
    <!-- Hero Section -->
    <div class="hero-section">
        <div class="hero-content">
            <h1>Medical Insurance Made Simple</h1>
            <p>Manage your insurance policies, file claims, and track payments all in one place</p>
            <div class="hero-buttons">
                <button class="btn btn-primary" onclick="redirectToLogin()" id="btnLogin">Get Started</button>
                <button class="btn btn-secondary" id="btnDashboard" style="display: none;" onclick="redirectToDashboard()">Go to Dashboard</button>
                <button class="btn btn-secondary" onclick="scrollToFeatures()">Learn More</button>
            </div>
        </div>
    </div>
    
    <!-- Features Section -->
    <div class="features-section" id="featuresSection">
        <div class="features-container">
            <h2 class="section-title">Why Choose MediCare?</h2>
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon">📋</div>
                    <h3>Easy Policy Management</h3>
                    <p>Browse, select, and manage multiple insurance policies with ease. Compare coverage options and choose what's best for you.</p>
                </div>
                
                <div class="feature-card">
                    <div class="feature-icon">📝</div>
                    <h3>Quick Claims Filing</h3>
                    <p>File insurance claims in minutes. Upload documents, track status, and receive updates on your claim approval process.</p>
                </div>
                
                <div class="feature-card">
                    <div class="feature-icon">💳</div>
                    <h3>Flexible Payments</h3>
                    <p>Pay your premiums conveniently. Support for multiple payment methods including credit cards, debit cards, and net banking.</p>
                </div>
                
                <div class="feature-card">
                    <div class="feature-icon">🔐</div>
                    <h3>Secure & Safe</h3>
                    <p>Your data is protected with industry-leading security. SSL encryption and secure authentication for peace of mind.</p>
                </div>
                
                <div class="feature-card">
                    <div class="feature-icon">📊</div>
                    <h3>Real-time Tracking</h3>
                    <p>Track all your claims and payments in real-time. Get instant notifications about status updates and approvals.</p>
                </div>
                
                <div class="feature-card">
                    <div class="feature-icon">👨‍💼</div>
                    <h3>Expert Support</h3>
                    <p>Dedicated admin team available to assist with claims approval, policy questions, and payment issues.</p>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Footer -->
    <div class="footer">
        <p>&copy; 2026 Medical Insurance Management System. All rights reserved.</p>
    </div>
    
    <script>
        // Check if user is logged in
        const token = localStorage.getItem('token');
        const user = JSON.parse(localStorage.getItem('user'));
        
        if (token && user) {
            document.getElementById('navLinks').style.display = 'none';
            document.getElementById('loggedInLinks').classList.add('show');
            document.getElementById('btnLogin').style.display = 'none';
            document.getElementById('btnDashboard').style.display = 'inline-block';
        }
        
        function redirectToLogin() {
            window.location.href = '/login.jsp';
        }
        
        function redirectToRegister() {
            window.location.href = '/register.jsp';
        }
        
        function redirectToDashboard() {
            if (user && user.role === 'ADMIN') {
                window.location.href = '/admin.jsp';
            } else {
                window.location.href = '/dashboard.jsp';
            }
        }
        
        function scrollToFeatures() {
            document.getElementById('featuresSection').scrollIntoView({ behavior: 'smooth' });
        }
        
        function logout() {
            localStorage.removeItem('token');
            localStorage.removeItem('user');
            window.location.reload();
        }
    </script>
</body>
</html>
