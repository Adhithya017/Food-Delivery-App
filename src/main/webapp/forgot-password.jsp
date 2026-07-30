<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chatpata - Reset Password</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Fraunces:opsz,wght@9..144,400..800&family=Inter:wght@300..700&display=swap" rel="stylesheet">
    <style>
        :root {
            --cream: #FFF6EA; --charcoal: #241C1A; --chili-red: #D6402F;
            --curry-green: #4B6C4B; --white: #FFFFFF; --border: #EAEAEA;
            --shadow-soft: 0 4px 24px rgba(36,28,26,0.08); --radius: 22px; --pill: 9999px;
        }
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Inter', sans-serif; background: var(--cream); color: var(--charcoal);
            min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 40px 20px;
        }
        h1,.brand-font { font-family: 'Fraunces', serif; }
        a { text-decoration: none; }
        .card {
            background: var(--white); border-radius: var(--radius); box-shadow: var(--shadow-soft);
            padding: 44px 40px; width: 100%; max-width: 420px;
        }
        .logo { font-size: 26px; font-weight: 700; color: var(--chili-red); text-align: center; display: block; margin-bottom: 16px; }
        .card h1 { font-size: 24px; text-align: center; margin-bottom: 6px; }
        .card p.sub { text-align: center; color: #706764; font-size: 14px; margin-bottom: 26px; }
        .form-group { margin-bottom: 16px; }
        .form-group label { display: block; font-size: 13px; font-weight: 600; margin-bottom: 6px; }
        .form-group input {
            width: 100%; padding: 12px 16px; border: 1px solid var(--border); border-radius: 12px;
            font-size: 14.5px; background: #FAF7F3;
        }
        .form-group input:focus { outline: none; border-color: var(--chili-red); background: var(--white); }
        .submit-btn {
            width: 100%; background: var(--chili-red); color: var(--white); border: none;
            border-radius: var(--pill); padding: 14px; font-size: 15px; font-weight: 700; cursor: pointer; margin-top: 4px;
        }
        .submit-btn:hover { background: #be3526; }
        .alert { border-radius: 12px; padding: 10px 16px; font-size: 13.5px; font-weight: 500; margin-bottom: 18px; }
        .alert.error { background: #FDEDEB; color: var(--chili-red); }
        .back-link { display: block; text-align: center; margin-top: 20px; font-size: 13.5px; color: #706764; }
        .back-link a { color: var(--chili-red); font-weight: 600; }
    </style>
</head>
<body>

    <%
        String resetEmail = (String) session.getAttribute("resetEmail");
        String errorMessage = (String) request.getAttribute("errorMessage");
    %>

    <div class="card">
        <a href="restaurent" class="logo">🌶️ Chatpata</a>

        <% if (errorMessage != null) { %>
            <div class="alert error"><%= errorMessage %></div>
        <% } %>

        <% if (resetEmail == null) { %>
            <!-- STEP 1: verify email -->
            <h1 class="brand-font">Forgot your password?</h1>
            <p class="sub">Enter your account email to continue.</p>

            <form method="POST" action="forgotPassword">
                <input type="hidden" name="action" value="verifyEmail">
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" placeholder="you@example.com" required>
                </div>
                <button type="submit" class="submit-btn">Continue</button>
            </form>

        <% } else { %>
            <!-- STEP 2: set new password -->
            <h1 class="brand-font">Set a new password</h1>
            <p class="sub">Resetting password for <b><%= resetEmail %></b></p>

            <form method="POST" action="forgotPassword">
                <input type="hidden" name="action" value="resetPassword">
                <div class="form-group">
                    <label for="newPassword">New Password</label>
                    <input type="password" id="newPassword" name="newPassword" minlength="6" placeholder="At least 6 characters" required>
                </div>
                <div class="form-group">
                    <label for="confirmPassword">Confirm New Password</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" minlength="6" placeholder="Re-enter password" required>
                </div>
                <button type="submit" class="submit-btn">Reset Password</button>
            </form>

            <form method="POST" action="forgotPassword" style="margin-top:8px;">
                <input type="hidden" name="action" value="startOver">
                <button type="submit" style="background:none; border:none; color:#706764; font-size:13px; cursor:pointer; text-decoration:underline;">Use a different email</button>
            </form>
        <% } %>

        <p class="back-link">Remembered it? <a href="login.jsp">Back to sign in</a></p>
    </div>

</body>
</html>
