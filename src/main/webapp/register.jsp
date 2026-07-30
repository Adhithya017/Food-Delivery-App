<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Join Chatpata - Register</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Fraunces:opsz,wght@9..144,400..800&family=Inter:wght@300..700&display=swap" rel="stylesheet">
    <style>
        :root {
            --cream: #FFF6EA;
            --charcoal: #241C1A;
            --chili-red: #D6402F;
            --turmeric: #F2A93B;
            --curry-green: #4B6C4B;
            --white: #FFFFFF;
            --shadow-soft: 0 4px 24px rgba(36,28,26,0.08);
            --border-radius: 22px;
            --transition: all 0.3s ease;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--cream);
            color: var(--charcoal);
            line-height: 1.5;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
        }

        h1, h2, h3, h4, .brand-font {
            font-family: 'Fraunces', serif;
        }

        .auth-container {
            display: flex;
            background-color: var(--white);
            border-radius: 32px;
            box-shadow: 0 12px 48px rgba(0,0,0,0.1);
            overflow: hidden;
            width: 100%;
            max-width: 1100px;
            min-height: 700px;
        }

        .auth-banner {
            flex: 1;
            background: linear-gradient(to bottom, rgba(214, 64, 47, 0.8), rgba(214, 64, 47, 0.95)), url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=800&h=1000&fit=crop') center/cover;
            padding: 60px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            color: var(--white);
            position: relative;
        }

        .auth-banner h1 {
            font-size: 48px;
            margin-bottom: 16px;
            line-height: 1.1;
        }

        .auth-banner p {
            font-size: 18px;
            opacity: 0.9;
            margin-bottom: 40px;
        }
        
        .floating-badge {
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(8px);
            padding: 12px 24px;
            border-radius: 50px;
            display: inline-flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 16px;
            width: fit-content;
            font-weight: 500;
        }

        .auth-form-wrapper {
            flex: 1;
            padding: 60px 80px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            background-color: var(--white);
        }

        .logo {
            font-size: 28px;
            color: var(--chili-red);
            font-weight: 700;
            margin-bottom: 40px;
            display: block;
            text-decoration: none;
        }

        .auth-header h2 {
            font-size: 32px;
            margin-bottom: 8px;
        }

        .auth-header p {
            color: #666;
            margin-bottom: 32px;
        }

        .error-banner {
            background: #FDEDEB;
            color: var(--chili-red);
            border: 1px solid #F5C6C0;
            border-radius: 12px;
            padding: 12px 16px;
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 20px;
            text-align: center;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-row {
            display: flex;
            gap: 20px;
        }
        
        .form-row .form-group {
            flex: 1;
        }

        label {
            display: block;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 8px;
            color: var(--charcoal);
        }

        input[type="text"],
        input[type="email"],
        input[type="password"],
        input[type="tel"],
        textarea {
            width: 100%;
            padding: 14px 20px;
            border: 2px solid #EAEAEA;
            border-radius: 12px;
            font-family: 'Inter', sans-serif;
            font-size: 15px;
            transition: var(--transition);
            background-color: #FAFAFA;
        }
        
        textarea {
            resize: vertical;
            min-height: 80px;
        }

        input:focus, textarea:focus {
            outline: none;
            border-color: var(--chili-red);
            background-color: var(--white);
            box-shadow: 0 0 0 4px rgba(214, 64, 47, 0.1);
        }

        .password-hint {
            font-size: 12px;
            margin-top: 6px;
        }

        /* Custom Radio Buttons for Role Selection */
        .role-selector {
            display: flex;
            gap: 16px;
            margin-bottom: 24px;
        }

        .role-option {
            flex: 1;
            position: relative;
        }

        .role-option input {
            position: absolute;
            opacity: 0;
            cursor: pointer;
        }

        .role-card {
            padding: 16px;
            border: 2px solid #EAEAEA;
            border-radius: 16px;
            cursor: pointer;
            transition: var(--transition);
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
            gap: 8px;
            background-color: #FAFAFA;
        }
        
        .role-card .icon {
            font-size: 24px;
        }
        
        .role-card .role-title {
            font-weight: 600;
            font-size: 14px;
            color: var(--charcoal);
        }

        .role-option input:checked ~ .role-card {
            border-color: var(--chili-red);
            background-color: rgba(214, 64, 47, 0.05);
        }
        
        .role-option input:checked ~ .role-card .role-title {
            color: var(--chili-red);
        }

        .submit-btn {
            width: 100%;
            padding: 16px;
            background-color: var(--chili-red);
            color: var(--white);
            border: none;
            border-radius: 50px;
            font-size: 16px;
            font-weight: 600;
            font-family: 'Inter', sans-serif;
            cursor: pointer;
            transition: var(--transition);
            margin-top: 10px;
        }

        .submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 24px rgba(214, 64, 47, 0.3);
        }

        .auth-footer {
            margin-top: 32px;
            text-align: center;
            font-size: 14px;
            color: #666;
        }

        .auth-footer a {
            color: var(--chili-red);
            font-weight: 600;
            text-decoration: none;
        }

        .auth-footer a:hover {
            text-decoration: underline;
        }

        /* Responsive */
        @media (max-width: 900px) {
            .auth-container {
                flex-direction: column;
            }
            .auth-banner {
                padding: 40px;
                min-height: 300px;
            }
            .auth-form-wrapper {
                padding: 40px;
            }
        }
        
        @media (max-width: 600px) {
            .form-row {
                flex-direction: column;
                gap: 0;
            }
            .role-selector {
                flex-direction: column;
                gap: 12px;
            }
            .auth-form-wrapper {
                padding: 32px 24px;
            }
            .auth-banner h1 {
                font-size: 36px;
            }
        }
    </style>
</head>
<body>

    <div class="auth-container">
        <!-- Left Side: Banner -->
        <div class="auth-banner">
            <div class="floating-badge">🍔 2,000+ Restaurants</div>
            <div class="floating-badge">🚀 Lightning Fast Delivery</div>
            <div class="floating-badge">🔥 Hot & Fresh Deals</div>
            
            <h1 class="brand-font">Craving something Chatpata?</h1>
            <p>Join the fastest growing food community. Register today and get free delivery on your first 3 orders!</p>
        </div>

        <!-- Right Side: Form -->
        <div class="auth-form-wrapper">
            <a href="restaurent" class="logo brand-font">🌶️ Chatpata</a>
            
            <div class="auth-header">
                <h2 class="brand-font">Create an Account</h2>
                <p>Please fill in the details to sign up.</p>
            </div>

            <%
                String errorMessage = (String) request.getAttribute("errorMessage");
                if (errorMessage != null) {
            %>
                <div class="error-banner"><%= errorMessage %></div>
            <%
                }
            %>

            <form action="register" method="POST" id="registerForm">
                
                <!-- Role Selection -->
                <label>I want to register as a:</label>
                <div class="role-selector">
                    <label class="role-option">
                        <input type="radio" name="role" value="customer" checked>
                        <div class="role-card">
                            <span class="icon">😋</span>
                            <span class="role-title">Customer</span>
                        </div>
                    </label>
                    
                    <label class="role-option">
                        <input type="radio" name="role" value="restaurantAdmin">
                        <div class="role-card">
                            <span class="icon">🏪</span>
                            <span class="role-title">Restaurant Owner</span>
                        </div>
                    </label>
                </div>

                <div class="form-group">
                    <label for="userName">Full Name</label>
                    <input type="text" id="userName" name="userName" placeholder="Enter your full name" required>
                </div>

                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" placeholder="you@example.com" required>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="password">Password</label>
                        <input type="password" id="password" name="password" placeholder="At least 6 characters" minlength="6" required>
                    </div>
                    <div class="form-group">
                        <label for="confirmPassword">Confirm Password</label>
                        <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Re-enter password" minlength="6" required>
                        <div class="password-hint" id="matchHint"></div>
                    </div>
                </div>

                <div class="form-group">
                    <label for="address">Delivery / Restaurant Address</label>
                    <textarea id="address" name="address" placeholder="Enter your complete address..." required></textarea>
                </div>

                <button type="submit" class="submit-btn">Create Account</button>
            </form>

            <div class="auth-footer">
                Already have an account? <a href="login.jsp">Sign in here</a>
            </div>
        </div>
    </div>

    <script>
        const pw = document.getElementById('password');
        const cpw = document.getElementById('confirmPassword');
        const hint = document.getElementById('matchHint');
        const form = document.getElementById('registerForm');

        function checkMatch() {
            if (cpw.value.length === 0) {
                hint.textContent = '';
                return true;
            }
            if (pw.value !== cpw.value) {
                hint.textContent = "Passwords don't match";
                hint.style.color = '#D6402F';
                return false;
            } else {
                hint.textContent = 'Passwords match';
                hint.style.color = '#4B6C4B';
                return true;
            }
        }

        pw.addEventListener('input', checkMatch);
        cpw.addEventListener('input', checkMatch);

        form.addEventListener('submit', (e) => {
            if (!checkMatch()) {
                e.preventDefault();
            }
        });
    </script>

</body>
</html>
