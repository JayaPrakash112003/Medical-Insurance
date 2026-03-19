<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Medical Insurance System</title>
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
            background: #1a1a2e;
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
        
        .logout-btn {
            background: #e74c3c;
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 5px;
            cursor: pointer;
        }
        
        .container {
            max-width: 1400px;
            margin: 30px auto;
            padding: 0 20px;
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .stat-card {
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            border-left: 4px solid #3498db;
        }
        
        .stat-card.green {
            border-left-color: #27ae60;
        }
        
        .stat-card.orange {
            border-left-color: #f39c12;
        }
        
        .stat-card.red {
            border-left-color: #e74c3c;
        }
        
        .stat-label {
            color: #7f8c8d;
            font-size: 13px;
            text-transform: uppercase;
            margin-bottom: 10px;
        }
        
        .stat-value {
            color: #2c3e50;
            font-size: 28px;
            font-weight: 600;
        }
        
        .section {
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
        }
        
        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #ecf0f1;
        }
        
        .section h3 {
            color: #2c3e50;
            font-size: 18px;
        }
        
        .btn {
            padding: 10px 15px;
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
        
        .btn-success {
            background: #27ae60;
            color: white;
        }
        
        .btn-danger {
            background: #e74c3c;
            color: white;
        }
        
        .btn-warning {
            background: #f39c12;
            color: white;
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
        
        .badge-completed {
            background: #27ae60;
            color: white;
        }
        
        .tab-navigation {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
            border-bottom: 2px solid #ecf0f1;
        }
        
        .tab-btn {
            padding: 10px 20px;
            background: transparent;
            border: none;
            border-bottom: 3px solid transparent;
            color: #7f8c8d;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s;
        }
        
        .tab-btn.active {
            color: #3498db;
            border-bottom-color: #3498db;
        }
        
        .tab-content {
            display: none;
        }
        
        .tab-content.active {
            display: block;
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
            margin: 5% auto;
            padding: 30px;
            border-radius: 8px;
            width: 80%;
            max-width: 600px;
            max-height: 80vh;
            overflow-y: auto;
        }
        
        .close {
            color: #aaa;
            float: right;
            font-size: 28px;
            font-weight: bold;
            cursor: pointer;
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
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <div class="navbar">
        <h1>👨‍💼 Admin Dashboard - Medical Insurance System</h1>
        <div class="navbar-right">
            <span id="userName">Admin</span>
            <button class="logout-btn" onclick="logout()">Logout</button>
        </div>
    </div>
    
    <!-- Main Container -->
    <div class="container">
        <!-- Statistics Cards -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-label">Total Users</div>
                <div class="stat-value" id="totalUsers">0</div>
            </div>
            <div class="stat-card">
                <div class="stat-label">Total Policies</div>
                <div class="stat-value" id="totalPolicies">0</div>
            </div>
            <div class="stat-card orange">
                <div class="stat-label">Pending Claims</div>
                <div class="stat-value" id="pendingClaims">0</div>
            </div>
            <div class="stat-card green">
                <div class="stat-label">Approved Claims</div>
                <div class="stat-value" id="approvedClaims">0</div>
            </div>
            <div class="stat-card red">
                <div class="stat-label">Rejected Claims</div>
                <div class="stat-value" id="rejectedClaims">0</div>
            </div>
            <div class="stat-card">
                <div class="stat-label">Total Payments</div>
                <div class="stat-value" id="totalPayments">0</div>
            </div>
        </div>
        
        <!-- Tab Navigation -->
        <div class="section">
            <div class="tab-navigation">
                <button class="tab-btn active" onclick="switchTab('users')">Users</button>
                <button class="tab-btn" onclick="switchTab('policies')">Policies</button>
                <button class="tab-btn" onclick="switchTab('claims')">Claims</button>
                <button class="tab-btn" onclick="switchTab('payments')">Payments</button>
            </div>
            
            <!-- Users Tab -->
            <div id="users" class="tab-content active">
                <h3 style="margin-bottom: 20px;">All Users</h3>
                <table>
                    <thead>
                        <tr>
                            <th>User ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Role</th>
                            <th>Contact</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody id="usersTable">
                        <tr><td colspan="7" style="text-align: center;">Loading...</td></tr>
                    </tbody>
                </table>
            </div>
            
            <!-- Policies Tab -->
            <div id="policies" class="tab-content">
                <div style="margin-bottom: 20px;">
                    <h3 style="display: inline;">All Policies</h3>
                    <button class="btn btn-primary" onclick="openPolicyModal()" style="float: right;">Add New Policy</button>
                </div>
                <table style="clear: both;">
                    <thead>
                        <tr>
                            <th>Policy ID</th>
                            <th>Policy Name</th>
                            <th>Type</th>
                            <th>Coverage</th>
                            <th>Premium</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody id="policiesTable">
                        <tr><td colspan="7" style="text-align: center;">Loading...</td></tr>
                    </tbody>
                </table>
            </div>
            
            <!-- Claims Tab -->
            <div id="claims" class="tab-content">
                <h3 style="margin-bottom: 20px;">All Claims</h3>
                <table>
                    <thead>
                        <tr>
                            <th>Claim ID</th>
                            <th>User</th>
                            <th>Amount</th>
                            <th>Policy</th>
                            <th>Status</th>
                            <th>Date</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody id="claimsTable">
                        <tr><td colspan="7" style="text-align: center;">Loading...</td></tr>
                    </tbody>
                </table>
            </div>
            
            <!-- Payments Tab -->
            <div id="payments" class="tab-content">
                <h3 style="margin-bottom: 20px;">All Payments</h3>
                <table>
                    <thead>
                        <tr>
                            <th>Transaction ID</th>
                            <th>User</th>
                            <th>Policy</th>
                            <th>Amount</th>
                            <th>Method</th>
                            <th>Status</th>
                            <th>Date</th>
                        </tr>
                    </thead>
                    <tbody id="paymentsTable">
                        <tr><td colspan="7" style="text-align: center;">Loading...</td></tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    
    <!-- Policy Modal -->
    <div id="policyModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="closePolicyModal()">&times;</span>
            <h2 style="margin-bottom: 20px;">Add New Policy</h2>
            <form id="policyForm" onsubmit="submitPolicy(event)">
                <div class="form-group">
                    <label>Policy Name</label>
                    <input type="text" name="policyName" required>
                </div>
                <div class="form-group">
                    <label>Policy Type</label>
                    <select name="policyType" required>
                        <option value="">Select Type</option>
                        <option value="Health">Health</option>
                        <option value="Life">Life</option>
                        <option value="Dental">Dental</option>
                        <option value="Accident">Accident</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Coverage Amount</label>
                    <input type="number" name="coverageAmount" required>
                </div>
                <div class="form-group">
                    <label>Premium Amount</label>
                    <input type="number" name="premiumAmount" required>
                </div>
                <div class="form-group">
                    <label>Duration (months)</label>
                    <input type="number" name="duration" required>
                </div>
                <div class="form-group">
                    <label>Description</label>
                    <textarea name="description" required></textarea>
                </div>
                <button type="submit" class="btn btn-primary">Create Policy</button>
            </form>
        </div>
    </div>
    
    <script>
        const token = localStorage.getItem('token');
        const user = JSON.parse(localStorage.getItem('user'));
        
        // Check if admin
        if (!token || user.role !== 'ADMIN') {
            window.location.href = '/login.jsp';
        }
        
        if (user) {
            document.getElementById('userName').textContent = user.name + ' (Admin)';
        }
        
        const headers = {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer ' + token
        };
        
        // Load data on page load
        window.addEventListener('load', function() {
            loadStatistics();
            loadUsers();
            loadPolicies();
            loadClaims();
            loadPayments();
        });
        
        async function loadStatistics() {
            try {
                const response = await fetch('/api/admin/dashboard/statistics', { headers });
                if (response.ok) {
                    const stats = await response.json();
                    document.getElementById('totalUsers').textContent = stats.totalUsers;
                    document.getElementById('totalPolicies').textContent = stats.totalPolicies;
                    document.getElementById('pendingClaims').textContent = stats.pendingClaims;
                    document.getElementById('approvedClaims').textContent = stats.approvedClaims;
                    document.getElementById('rejectedClaims').textContent = stats.rejectedClaims;
                    document.getElementById('totalPayments').textContent = stats.totalPayments;
                }
            } catch (error) {
                console.error('Error loading statistics:', error);
            }
        }
        
        async function loadUsers() {
            try {
                const response = await fetch('/api/users', { headers });
                if (response.ok) {
                    const users = await response.json();
                    displayUsers(users);
                }
            } catch (error) {
                console.error('Error loading users:', error);
            }
        }
        
        function displayUsers(users) {
            const tbody = document.getElementById('usersTable');
            tbody.innerHTML = '';
            
            users.forEach(u => {
                tbody.innerHTML += `
                    <tr>
                        <td>#${u.id}</td>
                        <td>${u.name}</td>
                        <td>${u.email}</td>
                        <td><span class="badge">${u.role}</span></td>
                        <td>${u.contact}</td>
                        <td>${u.active ? 'Active' : 'Inactive'}</td>
                        <td><button class="btn btn-primary" onclick="editUser(${u.id})">Edit</button></td>
                    </tr>
                `;
            });
        }
        
        async function loadPolicies() {
            try {
                const response = await fetch('/api/policies', { headers });
                if (response.ok) {
                    const policies = await response.json();
                    displayPolicies(policies);
                }
            } catch (error) {
                console.error('Error loading policies:', error);
            }
        }
        
        function displayPolicies(policies) {
            const tbody = document.getElementById('policiesTable');
            tbody.innerHTML = '';
            
            policies.forEach(p => {
                tbody.innerHTML += `
                    <tr>
                        <td>#${p.policyId}</td>
                        <td>${p.policyName}</td>
                        <td>${p.policyType}</td>
                        <td>₹${p.coverageAmount}</td>
                        <td>₹${p.premiumAmount}</td>
                        <td>${p.active ? 'Active' : 'Inactive'}</td>
                        <td><button class="btn btn-primary" onclick="editPolicy(${p.policyId})">Edit</button></td>
                    </tr>
                `;
            });
        }
        
        async function loadClaims() {
            try {
                const response = await fetch('/api/claims', { headers });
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
            
            claims.forEach(c => {
                const statusBadge = `<span class="badge badge-${c.status.toLowerCase()}">${c.status}</span>`;
                tbody.innerHTML += `
                    <tr>
                        <td>#${c.claimId}</td>
                        <td>${c.userId}</td>
                        <td>₹${c.claimAmount}</td>
                        <td>#${c.policyId}</td>
                        <td>${statusBadge}</td>
                        <td>${new Date(c.claimDate).toLocaleDateString()}</td>
                        <td>
                            ${c.status === 'PENDING' ? `
                                <button class="btn btn-success" onclick="approveClaim(${c.claimId})">Approve</button>
                                <button class="btn btn-danger" onclick="rejectClaim(${c.claimId})">Reject</button>
                            ` : ''}
                        </td>
                    </tr>
                `;
            });
        }
        
        async function loadPayments() {
            try {
                const response = await fetch('/api/payments', { headers });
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
            
            payments.forEach(p => {
                const statusBadge = `<span class="badge badge-${p.status.toLowerCase()}">${p.status}</span>`;
                tbody.innerHTML += `
                    <tr>
                        <td>${p.transactionId}</td>
                        <td>#${p.userId}</td>
                        <td>#${p.policyId}</td>
                        <td>₹${p.amount}</td>
                        <td>${p.paymentMethod}</td>
                        <td>${statusBadge}</td>
                        <td>${new Date(p.paymentDate).toLocaleDateString()}</td>
                    </tr>
                `;
            });
        }
        
        function switchTab(tabName) {
            document.querySelectorAll('.tab-content').forEach(tab => tab.classList.remove('active'));
            document.querySelectorAll('.tab-btn').forEach(btn => btn.classList.remove('active'));
            document.getElementById(tabName).classList.add('active');
            event.target.classList.add('active');
        }
        
        function openPolicyModal() {
            document.getElementById('policyModal').style.display = 'block';
        }
        
        function closePolicyModal() {
            document.getElementById('policyModal').style.display = 'none';
        }
        
        async function submitPolicy(event) {
            event.preventDefault();
            const formData = new FormData(event.target);
            const policy = {
                policyName: formData.get('policyName'),
                policyType: formData.get('policyType'),
                coverageAmount: parseFloat(formData.get('coverageAmount')),
                premiumAmount: parseFloat(formData.get('premiumAmount')),
                duration: parseInt(formData.get('duration')),
                description: formData.get('description')
            };
            
            try {
                const response = await fetch('/api/policies', {
                    method: 'POST',
                    headers,
                    body: JSON.stringify(policy)
                });
                
                if (response.ok) {
                    closePolicyModal();
                    loadPolicies();
                    loadStatistics();
                }
            } catch (error) {
                console.error('Error:', error);
            }
        }
        
        async function approveClaim(claimId) {
            if (confirm('Are you sure you want to approve this claim?')) {
                try {
                    const response = await fetch(`/api/claims/${claimId}/approve`, {
                        method: 'PUT',
                        headers
                    });
                    
                    if (response.ok) {
                        loadClaims();
                        loadStatistics();
                    }
                } catch (error) {
                    console.error('Error:', error);
                }
            }
        }
        
        async function rejectClaim(claimId) {
            const reason = prompt('Enter rejection reason:');
            if (reason) {
                try {
                    const response = await fetch(`/api/claims/${claimId}/reject?rejectionReason=${encodeURIComponent(reason)}`, {
                        method: 'PUT',
                        headers
                    });
                    
                    if (response.ok) {
                        loadClaims();
                        loadStatistics();
                    }
                } catch (error) {
                    console.error('Error:', error);
                }
            }
        }
        
        function logout() {
            localStorage.removeItem('token');
            localStorage.removeItem('user');
            window.location.href = '/login.jsp';
        }
        
        window.onclick = function(event) {
            const modal = document.getElementById('policyModal');
            if (event.target === modal) {
                modal.style.display = 'none';
            }
        }
    </script>
</body>
</html>
