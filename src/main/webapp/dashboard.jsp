<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Medical Insurance System</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f5f5;
        }
        
        .navbar {
            background: #2c3e50;
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }
        
        .navbar h1 {
            font-size: 20px;
        }
        
        .navbar-right {
            display: flex;
            gap: 20px;
            align-items: center;
        }
        
        .user-info {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .logout-btn {
            background: #e74c3c;
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
        }
        
        .logout-btn:hover {
            background: #c0392b;
        }
        
        .container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 20px;
        }
        
        .dashboard-header {
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
        }
        
        .dashboard-header h2 {
            color: #2c3e50;
            margin-bottom: 10px;
        }
        
        .dashboard-header p {
            color: #7f8c8d;
            font-size: 14px;
        }
        
        .cards-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .card {
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            cursor: pointer;
            transition: transform 0.3s, box-shadow 0.3s;
        }
        
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }
        
        .card-icon {
            font-size: 40px;
            margin-bottom: 15px;
        }
        
        .card h3 {
            color: #2c3e50;
            font-size: 18px;
            margin-bottom: 10px;
        }
        
        .card p {
            color: #7f8c8d;
            font-size: 14px;
            margin-bottom: 15px;
        }
        
        .card-button {
            background: #3498db;
            color: white;
            border: none;
            padding: 10px 15px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            width: 100%;
        }
        
        .card-button:hover {
            background: #2980b9;
        }
        
        .section {
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
        }
        
        .section h3 {
            color: #2c3e50;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #ecf0f1;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        table th {
            background: #ecf0f1;
            color: #2c3e50;
            padding: 12px;
            text-align: left;
            font-weight: 600;
        }
        
        table td {
            padding: 12px;
            border-bottom: 1px solid #ecf0f1;
        }
        
        table tr:hover {
            background: #f8f9fa;
        }
        
        .badge {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .badge-pending {
            background: #f39c12;
            color: white;
        }
        
        .badge-approved {
            background: #27ae60;
            color: white;
        }
        
        .badge-rejected {
            background: #e74c3c;
            color: white;
        }
        
        .modal {
            display: none;
            position: fixed;
            z-index: 1;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
        }
        
        .modal-content {
            background: white;
            margin: 10% auto;
            padding: 30px;
            border-radius: 8px;
            width: 80%;
            max-width: 500px;
        }
        
        .modal-header {
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 20px;
            color: #2c3e50;
        }
        
        .close {
            color: #aaa;
            float: right;
            font-size: 28px;
            font-weight: bold;
            cursor: pointer;
        }
        
        .close:hover {
            color: #000;
        }
        
        .form-group {
            margin-bottom: 15px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #2c3e50;
            font-weight: 500;
        }
        
        .form-group input,
        .form-group textarea,
        .form-group select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
        }
        
        .form-group textarea {
            resize: vertical;
            min-height: 100px;
        }
        
        .button-group {
            display: flex;
            gap: 10px;
            justify-content: flex-end;
            margin-top: 20px;
        }
        
        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
        }
        
        .btn-primary {
            background: #3498db;
            color: white;
        }
        
        .btn-primary:hover {
            background: #2980b9;
        }
        
        .btn-secondary {
            background: #95a5a6;
            color: white;
        }
        
        .btn-secondary:hover {
            background: #7f8c8d;
        }
        
        .message {
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            display: none;
        }
        
        .message.success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .message.error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        .message.show {
            display: block;
        }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <div class="navbar">
        <h1>🏥 Medical Insurance System</h1>
        <div class="navbar-right">
            <div class="user-info">
                <span id="userName">User</span>
            </div>
            <button class="logout-btn" onclick="logout()">Logout</button>
        </div>
    </div>
    
    <!-- Main Container -->
    <div class="container">
        <!-- Welcome Header -->
        <div class="dashboard-header">
            <h2>Welcome to Your Dashboard</h2>
            <p>Manage your insurance policies, claims, and payments</p>
        </div>
        
        <!-- Quick Actions Cards -->
        <div class="cards-grid">
            <div class="card" onclick="openSection('policies')">
                <div class="card-icon">📋</div>
                <h3>View Policies</h3>
                <p>Browse and manage your insurance policies</p>
                <button class="card-button">View Policies</button>
            </div>
            
            <div class="card" onclick="openSection('claims')">
                <div class="card-icon">📝</div>
                <h3>My Claims</h3>
                <p>Track and manage your insurance claims</p>
                <button class="card-button">View Claims</button>
            </div>
            
            <div class="card" onclick="openSection('payments')">
                <div class="card-icon">💳</div>
                <h3>Payments</h3>
                <p>View payment history and make payments</p>
                <button class="card-button">View Payments</button>
            </div>
            
            <div class="card" onclick="openSection('profile')">
                <div class="card-icon">👤</div>
                <h3>My Profile</h3>
                <p>Update your personal information</p>
                <button class="card-button">Edit Profile</button>
            </div>
        </div>
        
        <!-- Policies Section -->
        <div id="policiesSection" class="section" style="display: none;">
            <h3>Available Policies</h3>
            <div id="policiesMessage" class="message"></div>
            <table>
                <thead>
                    <tr>
                        <th>Policy Name</th>
                        <th>Type</th>
                        <th>Coverage</th>
                        <th>Premium</th>
                        <th>Duration</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody id="policiesTable">
                    <tr><td colspan="6" style="text-align: center;">Loading policies...</td></tr>
                </tbody>
            </table>
        </div>
        
        <!-- Claims Section -->
        <div id="claimsSection" class="section" style="display: none;">
            <h3>My Claims</h3>
            <button class="btn btn-primary" onclick="openClaimModal()">File New Claim</button>
            <div id="claimsMessage" class="message"></div>
            <table style="margin-top: 20px;">
                <thead>
                    <tr>
                        <th>Claim ID</th>
                        <th>Amount</th>
                        <th>Status</th>
                        <th>Date</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody id="claimsTable">
                    <tr><td colspan="5" style="text-align: center;">Loading claims...</td></tr>
                </tbody>
            </table>
        </div>
        
        <!-- Payments Section -->
        <div id="paymentsSection" class="section" style="display: none;">
            <h3>Payments</h3>
            <button class="btn btn-primary" onclick="openPaymentModal()">Make Payment</button>
            <div id="paymentsMessage" class="message"></div>
            <table style="margin-top: 20px;">
                <thead>
                    <tr>
                        <th>Transaction ID</th>
                        <th>Amount</th>
                        <th>Status</th>
                        <th>Date</th>
                    </tr>
                </thead>
                <tbody id="paymentsTable">
                    <tr><td colspan="4" style="text-align: center;">Loading payments...</td></tr>
                </tbody>
            </table>
        </div>
        
        <!-- Profile Section -->
        <div id="profileSection" class="section" style="display: none;">
            <h3>My Profile</h3>
            <form id="profileForm" onsubmit="updateProfile(event)">
                <div class="form-group">
                    <label>Name</label>
                    <input type="text" id="profileName" required>
                </div>
                <div class="form-group">
                    <label>Email</label>
                    <input type="email" id="profileEmail" disabled>
                </div>
                <div class="form-group">
                    <label>Contact</label>
                    <input type="tel" id="profileContact" required>
                </div>
                <div class="form-group">
                    <label>Address</label>
                    <textarea id="profileAddress" required></textarea>
                </div>
                <div class="button-group">
                    <button type="submit" class="btn btn-primary">Update Profile</button>
                </div>
            </form>
        </div>
    </div>
    
    <!-- Claim Modal -->
    <div id="claimModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="closeClaimModal()">&times;</span>
            <div class="modal-header">File New Claim</div>
            <form id="claimForm" onsubmit="submitClaim(event)">
                <div class="form-group">
                    <label>Policy</label>
                    <select id="policySelect" required>
                        <option value="">Select a policy</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Claim Amount</label>
                    <input type="number" id="claimAmount" placeholder="Enter amount" required>
                </div>
                <div class="form-group">
                    <label>Description</label>
                    <textarea id="claimDescription" placeholder="Describe your claim" required></textarea>
                </div>
                <div class="button-group">
                    <button type="submit" class="btn btn-primary">Submit Claim</button>
                    <button type="button" class="btn btn-secondary" onclick="closeClaimModal()">Cancel</button>
                </div>
            </form>
        </div>
    </div>
    
    <!-- Payment Modal -->
    <div id="paymentModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="closePaymentModal()">&times;</span>
            <div class="modal-header">Make Payment</div>
            <form id="paymentForm" onsubmit="submitPayment(event)">
                <div class="form-group">
                    <label>Policy</label>
                    <select id="paymentPolicySelect" required>
                        <option value="">Select a policy</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Amount</label>
                    <input type="number" id="paymentAmount" placeholder="Enter amount" required>
                </div>
                <div class="form-group">
                    <label>Payment Method</label>
                    <select id="paymentMethod" required>
                        <option value="">Select payment method</option>
                        <option value="CREDIT_CARD">Credit Card</option>
                        <option value="DEBIT_CARD">Debit Card</option>
                        <option value="NET_BANKING">Net Banking</option>
                    </select>
                </div>
                <div class="button-group">
                    <button type="submit" class="btn btn-primary">Process Payment</button>
                    <button type="button" class="btn btn-secondary" onclick="closePaymentModal()">Cancel</button>
                </div>
            </form>
        </div>
    </div>
    
    <script>
        const token = localStorage.getItem('token');
        const user = JSON.parse(localStorage.getItem('user'));
        
        // Check authentication
        if (!token) {
            window.location.href = '/login.jsp';
        }
        
        // Set user name
        if (user) {
            document.getElementById('userName').textContent = user.name;
        }
        
        // Headers for API calls
        const headers = {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer ' + token
        };
        
        // Load policies on page load
        window.addEventListener('load', function() {
            loadPolicies();
            loadClaims();
            loadPayments();
            loadProfile();
        });
        
        function openSection(section) {
            // Hide all sections
            document.getElementById('policiesSection').style.display = 'none';
            document.getElementById('claimsSection').style.display = 'none';
            document.getElementById('paymentsSection').style.display = 'none';
            document.getElementById('profileSection').style.display = 'none';
            
            // Show selected section
            document.getElementById(section + 'Section').style.display = 'block';
        }
        
        async function loadPolicies() {
            try {
                const response = await fetch('/api/policies/active', { headers });
                if (response.ok) {
                    const policies = await response.json();
                    displayPolicies(policies);
                    populatePolicySelects(policies);
                }
            } catch (error) {
                console.error('Error loading policies:', error);
            }
        }
        
        function displayPolicies(policies) {
            const tbody = document.getElementById('policiesTable');
            tbody.innerHTML = '';
            
            if (policies.length === 0) {
                tbody.innerHTML = '<tr><td colspan="6" style="text-align: center;">No policies available</td></tr>';
                return;
            }
            
            policies.forEach(policy => {
                tbody.innerHTML += `
                    <tr>
                        <td>${policy.policyName}</td>
                        <td>${policy.policyType}</td>
                        <td>₹${policy.coverageAmount}</td>
                        <td>₹${policy.premiumAmount}</td>
                        <td>${policy.duration} months</td>
                        <td><button class="btn btn-primary" onclick="applyPolicy(${policy.policyId})">Apply</button></td>
                    </tr>
                `;
            });
        }
        
        function populatePolicySelects(policies) {
            const selects = [
                document.getElementById('policySelect'),
                document.getElementById('paymentPolicySelect')
            ];
            
            selects.forEach(select => {
                policies.forEach(policy => {
                    const option = document.createElement('option');
                    option.value = policy.policyId;
                    option.textContent = policy.policyName;
                    select.appendChild(option);
                });
            });
        }
        
        async function loadClaims() {
            try {
                const response = await fetch('/api/claims/user/' + user.userId, { headers });
                if (response.ok) {
                    const claims = await response.json();
                    displayClaims(claims);
                }
            } catch (error) {
                console.error('Error loading claims:', error);
            }
        }
        
        function displayClaims(claims) {
            const tbody = document.getElementById('claimsTable');
            tbody.innerHTML = '';
            
            if (claims.length === 0) {
                tbody.innerHTML = '<tr><td colspan="5" style="text-align: center;">No claims filed</td></tr>';
                return;
            }
            
            claims.forEach(claim => {
                const statusBadge = `<span class="badge badge-${claim.status.toLowerCase()}">${claim.status}</span>`;
                tbody.innerHTML += `
                    <tr>
                        <td>#${claim.claimId}</td>
                        <td>₹${claim.claimAmount}</td>
                        <td>${statusBadge}</td>
                        <td>${new Date(claim.claimDate).toLocaleDateString()}</td>
                        <td><button class="btn btn-primary" onclick="viewClaim(${claim.claimId})">View</button></td>
                    </tr>
                `;
            });
        }
        
        async function loadPayments() {
            try {
                const response = await fetch('/api/payments/user/' + user.userId, { headers });
                if (response.ok) {
                    const payments = await response.json();
                    displayPayments(payments);
                }
            } catch (error) {
                console.error('Error loading payments:', error);
            }
        }
        
        function displayPayments(payments) {
            const tbody = document.getElementById('paymentsTable');
            tbody.innerHTML = '';
            
            if (payments.length === 0) {
                tbody.innerHTML = '<tr><td colspan="4" style="text-align: center;">No payments made</td></tr>';
                return;
            }
            
            payments.forEach(payment => {
                tbody.innerHTML += `
                    <tr>
                        <td>${payment.transactionId}</td>
                        <td>₹${payment.amount}</td>
                        <td><span class="badge badge-${payment.status.toLowerCase()}">${payment.status}</span></td>
                        <td>${new Date(payment.paymentDate).toLocaleDateString()}</td>
                    </tr>
                `;
            });
        }
        
        async function loadProfile() {
            document.getElementById('profileName').value = user.name;
            document.getElementById('profileEmail').value = user.email;
            document.getElementById('profileContact').value = user.contact || '';
            document.getElementById('profileAddress').value = user.address || '';
        }
        
        function openClaimModal() {
            document.getElementById('claimModal').style.display = 'block';
        }
        
        function closeClaimModal() {
            document.getElementById('claimModal').style.display = 'none';
        }
        
        function openPaymentModal() {
            document.getElementById('paymentModal').style.display = 'block';
        }
        
        function closePaymentModal() {
            document.getElementById('paymentModal').style.display = 'none';
        }
        
        async function submitClaim(event) {
            event.preventDefault();
            
            const claim = {
                userId: user.userId,
                policyId: parseInt(document.getElementById('policySelect').value),
                claimAmount: parseFloat(document.getElementById('claimAmount').value),
                description: document.getElementById('claimDescription').value
            };
            
            try {
                const response = await fetch('/api/claims', {
                    method: 'POST',
                    headers,
                    body: JSON.stringify(claim)
                });
                
                if (response.ok) {
                    showMessage('claimsMessage', 'Claim submitted successfully!', 'success');
                    closeClaimModal();
                    loadClaims();
                } else {
                    showMessage('claimsMessage', 'Failed to submit claim', 'error');
                }
            } catch (error) {
                console.error('Error:', error);
                showMessage('claimsMessage', 'An error occurred', 'error');
            }
        }
        
        async function submitPayment(event) {
            event.preventDefault();
            
            const payment = {
                userId: user.userId,
                policyId: parseInt(document.getElementById('paymentPolicySelect').value),
                amount: parseFloat(document.getElementById('paymentAmount').value),
                paymentMethod: document.getElementById('paymentMethod').value
            };
            
            try {
                const response = await fetch('/api/payments', {
                    method: 'POST',
                    headers,
                    body: JSON.stringify(payment)
                });
                
                if (response.ok) {
                    showMessage('paymentsMessage', 'Payment processed successfully!', 'success');
                    closePaymentModal();
                    loadPayments();
                } else {
                    showMessage('paymentsMessage', 'Failed to process payment', 'error');
                }
            } catch (error) {
                console.error('Error:', error);
                showMessage('paymentsMessage', 'An error occurred', 'error');
            }
        }
        
        async function updateProfile(event) {
            event.preventDefault();
            
            const updatedUser = {
                name: document.getElementById('profileName').value,
                contact: document.getElementById('profileContact').value,
                address: document.getElementById('profileAddress').value
            };
            
            try {
                const response = await fetch('/api/users/' + user.userId, {
                    method: 'PUT',
                    headers,
                    body: JSON.stringify(updatedUser)
                });
                
                if (response.ok) {
                    showMessage('profileSection', 'Profile updated successfully!', 'success');
                    setTimeout(() => {
                        location.reload();
                    }, 2000);
                } else {
                    showMessage('profileSection', 'Failed to update profile', 'error');
                }
            } catch (error) {
                console.error('Error:', error);
                showMessage('profileSection', 'An error occurred', 'error');
            }
        }
        
        function showMessage(elementId, message, type) {
            const element = document.getElementById(elementId);
            const messageDiv = element.querySelector('.message') || element;
            messageDiv.textContent = message;
            messageDiv.className = 'message ' + type + ' show';
            
            setTimeout(() => {
                messageDiv.classList.remove('show');
            }, 3000);
        }
        
        function logout() {
            localStorage.removeItem('token');
            localStorage.removeItem('user');
            window.location.href = '/login.jsp';
        }
        
        // Close modal when clicking outside
        window.onclick = function(event) {
            const claimModal = document.getElementById('claimModal');
            const paymentModal = document.getElementById('paymentModal');
            if (event.target === claimModal) {
                claimModal.style.display = 'none';
            }
            if (event.target === paymentModal) {
                paymentModal.style.display = 'none';
            }
        }
    </script>
</body>
</html>
