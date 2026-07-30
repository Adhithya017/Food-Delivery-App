<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Chatpata</title>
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
            overflow-x: hidden;
        }

        h1, h2, h3, h4, .brand-font {
            font-family: 'Fraunces', serif;
        }

        /* ── Main Container ── */
        .auth-container {
            display: flex;
            background-color: var(--white);
            border-radius: 32px;
            box-shadow: 0 16px 56px rgba(0,0,0,0.12);
            overflow: hidden;
            width: 100%;
            max-width: 1060px;
            min-height: 640px;
        }

        /* ── Left Banner ── */
        .auth-banner {
            flex: 1.1;
            background: linear-gradient(135deg, #D6402F 0%, #a83225 60%, #7a2018 100%);
            padding: 60px 48px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            color: var(--white);
            position: relative;
            overflow: hidden;
        }

        /* decorative circles */
        .auth-banner::before {
            content: '';
            position: absolute;
            width: 320px;
            height: 320px;
            border-radius: 50%;
            background: rgba(255,255,255,0.06);
            top: -80px;
            right: -60px;
        }
        .auth-banner::after {
            content: '';
            position: absolute;
            width: 200px;
            height: 200px;
            border-radius: 50%;
            background: rgba(255,255,255,0.04);
            bottom: 40px;
            left: -40px;
        }

        .banner-top {
            position: relative;
            z-index: 1;
        }

        .banner-logo {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 60px;
            display: block;
            text-decoration: none;
            color: var(--white);
        }

        .banner-top h1 {
            font-size: 44px;
            line-height: 1.15;
            margin-bottom: 16px;
        }

        .banner-top p {
            font-size: 17px;
            opacity: 0.85;
            max-width: 340px;
        }

        .banner-bottom {
            position: relative;
            z-index: 1;
            display: flex;
            gap: 20px;
        }

        .stat-chip {
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(6px);
            padding: 14px 22px;
            border-radius: 16px;
            display: flex;
            flex-direction: column;
            gap: 2px;
        }

        .stat-chip .num {
            font-family: 'Fraunces', serif;
            font-size: 22px;
            font-weight: 700;
        }

        .stat-chip .label {
            font-size: 12px;
            opacity: 0.8;
        }

        /* ── Right Form Panel ── */
        .auth-form-wrapper {
            flex: 1;
            padding: 60px 72px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            background-color: var(--white);
        }

        .auth-header {
            margin-bottom: 28px;
        }

        .auth-header h2 {
            font-size: 30px;
            margin-bottom: 6px;
        }

        .auth-header p {
            color: #777;
            font-size: 15px;
        }

        /* ── Form Fields ── */
        .form-group {
            margin-bottom: 22px;
            position: relative;
        }

        label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 8px;
            color: var(--charcoal);
        }

        .input-wrapper {
            position: relative;
        }

        .input-wrapper .icon {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: #aaa;
            pointer-events: none;
            transition: var(--transition);
        }

        .input-wrapper input {
            width: 100%;
            padding: 14px 18px 14px 46px;
            border: 2px solid #EAEAEA;
            border-radius: 12px;
            font-family: 'Inter', sans-serif;
            font-size: 15px;
            transition: var(--transition);
            background-color: #FAFAFA;
        }

        .input-wrapper input:focus {
            outline: none;
            border-color: var(--chili-red);
            background-color: var(--white);
            box-shadow: 0 0 0 4px rgba(214, 64, 47, 0.1);
        }

        .input-wrapper input:focus ~ .icon {
            color: var(--chili-red);
        }

        .toggle-password {
            position: absolute;
            right: 16px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: #aaa;
            background: none;
            border: none;
            padding: 0;
            transition: var(--transition);
        }

        .toggle-password:hover {
            color: var(--chili-red);
        }

        /* ── Extras Row ── */
        .extras-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 28px;
        }

        .remember-me {
            display: flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
            font-size: 14px;
            color: #555;
        }

        .remember-me input[type="checkbox"] {
            accent-color: var(--chili-red);
            width: 16px;
            height: 16px;
            cursor: pointer;
        }

        .forgot-link {
            font-size: 14px;
            color: var(--chili-red);
            font-weight: 600;
            text-decoration: none;
        }

        .forgot-link:hover {
            text-decoration: underline;
        }

        /* ── Submit Button ── */
        .submit-btn {
            width: 100%;
            padding: 16px;
            background: linear-gradient(135deg, #D6402F, #c03828);
            color: var(--white);
            border: none;
            border-radius: 50px;
            font-size: 16px;
            font-weight: 700;
            font-family: 'Inter', sans-serif;
            cursor: pointer;
            transition: var(--transition);
            letter-spacing: 0.3px;
        }

        .submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 28px rgba(214, 64, 47, 0.35);
        }

        .submit-btn:active {
            transform: translateY(0);
        }

        /* ── Divider ── */
        .divider {
            display: flex;
            align-items: center;
            margin: 28px 0;
            gap: 16px;
        }

        .divider::before,
        .divider::after {
            content: '';
            flex: 1;
            height: 1px;
            background-color: #E5E5E5;
        }

        .divider span {
            font-size: 13px;
            color: #aaa;
            font-weight: 500;
        }

        /* ── Social Login ── */
        .social-btn {
            width: 100%;
            padding: 13px;
            border: 2px solid #EAEAEA;
            border-radius: 50px;
            background: var(--white);
            font-size: 14px;
            font-weight: 600;
            font-family: 'Inter', sans-serif;
            cursor: pointer;
            transition: var(--transition);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            color: var(--charcoal);
        }

        .social-btn:hover {
            border-color: var(--charcoal);
            background-color: #FAFAFA;
        }

        /* ── Footer ── */
        .auth-footer {
            margin-top: 28px;
            text-align: center;
            font-size: 14px;
            color: #777;
        }

        .auth-footer a {
            color: var(--chili-red);
            font-weight: 700;
            text-decoration: none;
        }

        .auth-footer a:hover {
            text-decoration: underline;
        }

        /* ── Error / Success Messages ── */
        .error-msg, .success-msg {
            border-radius: 12px;
            padding: 12px 18px;
            margin-bottom: 24px;
            font-size: 14px;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 8px;
            animation: slideDown 0.3s ease;
        }

        .error-msg {
            background: #FFF0EE;
            border: 1px solid #FECACA;
            color: #B91C1C;
        }

        .success-msg {
            background: #EFF6EE;
            border: 1px solid #C6E4C2;
            color: #2F5D2A;
        }

        @keyframes slideDown {
            from { opacity: 0; transform: translateY(-8px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* ── Responsive ── */
        @media (max-width: 900px) {
            .auth-container {
                flex-direction: column;
                max-width: 520px;
            }
            .auth-banner {
                padding: 40px 32px;
                min-height: auto;
            }
            .banner-top h1 {
                font-size: 32px;
            }
            .auth-form-wrapper {
                padding: 40px 32px;
            }
        }

        @media (max-width: 500px) {
            body {
                padding: 16px;
            }
            .auth-container {
                border-radius: 24px;
            }
            .auth-form-wrapper {
                padding: 32px 24px;
            }
            .banner-bottom {
                flex-wrap: wrap;
            }
        }
    </style>
</head>
<body>

    <div class="auth-container">

        <!-- ── Left Banner ── -->
        <div class="auth-banner">
            <div class="banner-top">
                <a href="restaurent" class="banner-logo brand-font">🌶️ Chatpata</a>
                <h1 class="brand-font">Welcome<br>back, foodie!</h1>
                <p>Sign in to track orders, save favourites, and unlock exclusive deals tailored just for you.</p>
            </div>
            <div class="banner-bottom">
                <div class="stat-chip">
                    <span class="num">2K+</span>
                    <span class="label">Restaurants</span>
                </div>
                <div class="stat-chip">
                    <span class="num">30 min</span>
                    <span class="label">Avg. Delivery</span>
                </div>
                <div class="stat-chip">
                    <span class="num">4.8★</span>
                    <span class="label">User Rating</span>
                </div>
            </div>
        </div>

        <!-- ── Right Form ── -->
        <div class="auth-form-wrapper">

            <div class="auth-header">
                <h2 class="brand-font">Sign In</h2>
                <p>Enter your credentials to continue.</p>
            </div>

            <%
                String errorMessage = (String) request.getAttribute("errorMessage");
                if (errorMessage != null) {
            %>
                <div class="error-msg">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
                    <span><%= errorMessage %></span>
                </div>
            <%
                }

                if ("true".equals(request.getParameter("registered"))) {
            %>
                <div class="success-msg">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><path d="M8 12l3 3 5-6"/></svg>
                    <span>Account created! Please sign in.</span>
                </div>
            <%
                }
            %>
            
            <%
if ("true".equals(request.getParameter("passwordReset"))) {
%>
    <div class="success-msg">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><path d="M8 12l3 3 5-6"/></svg>
        <span>Password reset successfully! Please sign in with your new password.</span>
    </div>
<%
}
%>

            <form action="login" method="POST" id="loginForm">
    <input type="hidden" name="redirectTo" value="<%= request.getParameter("redirectTo") != null ? request.getParameter("redirectTo") : "" %>">

                <!-- Email -->
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <div class="input-wrapper">
                        <input type="email" id="email" name="email" placeholder="you@example.com" required>
                        <svg class="icon" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="2" y="4" width="20" height="16" rx="2"/><path d="M22 7l-10 7L2 7"/></svg>
                    </div>
                </div>

                <!-- Password -->
                <div class="form-group">
                    <label for="password">Password</label>
                    <div class="input-wrapper">
                        <input type="password" id="password" name="password" placeholder="Enter your password" required>
                        <svg class="icon" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="11" width="18" height="11" rx="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>
                        <button type="button" class="toggle-password" onclick="togglePassword()">
                            <svg id="eye-icon" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/></svg>
                        </button>
                    </div>
                </div>

                <!-- Remember / Forgot -->
                <div class="extras-row">
                    <label class="remember-me">
                        <input type="checkbox" name="remember"> Remember me
                    </label>
                    <a href="forgotPassword" class="forgot-link">Forgot password?</a>
                </div>

                <!-- Submit -->
                <button type="submit" class="submit-btn">Sign In →</button>
            </form>

            <!-- Footer -->
            <div class="auth-footer">
                Don't have an account? <a href="register.jsp">Create one now</a>
            </div>
        </div>
    </div>

    <script>
        // ── Password Visibility Toggle ──
        function togglePassword() {
            const pwd = document.getElementById('password');
            const eyeIcon = document.getElementById('eye-icon');
            if (pwd.type === 'password') {
                pwd.type = 'text';
                eyeIcon.innerHTML = '<path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24"/><line x1="1" y1="1" x2="23" y2="23"/>';
            } else {
                pwd.type = 'password';
                eyeIcon.innerHTML = '<path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/>';
            }
        }
    </script>

</body>
</html>
