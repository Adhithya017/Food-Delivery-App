<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.User" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chatpata - My Profile</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Fraunces:opsz,wght@9..144,400..800&family=Inter:wght@300..700&display=swap" rel="stylesheet">
    <style>
        :root {
            --cream: #FFF6EA; --charcoal: #241C1A; --muted: #666666;
            --chili-red: #D6402F; --chili-hover: #b83425; --curry-green: #4B6C4B;
            --white: #FFFFFF; --border: #EAEAEA; --shadow-soft: 0 4px 24px rgba(36,28,26,0.08);
            --radius: 22px; --pill: 9999px; --transition: all .2s ease;
        }
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: var(--cream); color: var(--charcoal); line-height: 1.5; }
        h1,h2,h3,.brand-font { font-family: 'Fraunces', serif; }
        a { text-decoration: none; color: inherit; }
        button, input { font-family: 'Inter', sans-serif; }

        .navbar {
            position: sticky; top: 0; z-index: 100; background: var(--white); box-shadow: var(--shadow-soft);
            padding: 16px 5%; display: flex; justify-content: space-between; align-items: center;
        }
        .logo { font-size: 22px; font-weight: 700; color: var(--chili-red); }
        .nav-right a { font-size: 14px; font-weight: 600; }
        .nav-right a:hover { color: var(--chili-red); }

        .container { max-width: 640px; margin: 0 auto; padding: 32px 5% 60px; }
        .page-header h1 { font-size: 30px; margin-bottom: 4px; }
        .page-header p { color: var(--muted); font-size: 15px; margin-bottom: 28px; }

        .card { background: var(--white); border-radius: var(--radius); box-shadow: var(--shadow-soft); padding: 24px; margin-bottom: 20px; }
        .card-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 18px; }
        .card-header h3 { font-size: 17px; }
        .edit-toggle { color: var(--chili-red); font-weight: 700; font-size: 13.5px; background: none; border: none; cursor: pointer; }

        .info-row { display: flex; justify-content: space-between; padding: 10px 0; border-bottom: 1px solid var(--border); font-size: 14.5px; }
        .info-row:last-child { border-bottom: none; }
        .info-row .label { color: var(--muted); }
        .info-row .value { font-weight: 600; }

        .form-group { margin-bottom: 16px; }
        .form-group label { display: block; font-size: 13px; font-weight: 600; margin-bottom: 6px; }
        .form-group input {
            width: 100%; padding: 11px 15px; border: 1px solid var(--border); border-radius: 12px;
            font-size: 14px; background: #FAF7F3;
        }
        .form-group input:focus { outline: none; border-color: var(--chili-red); background: var(--white); }

        .btn-row { display: flex; gap: 10px; margin-top: 6px; }
        .pill-btn { border-radius: var(--pill); padding: 10px 22px; font-weight: 700; font-size: 14px; cursor: pointer; border: none; }
        .pill-btn.filled { background: var(--chili-red); color: var(--white); }
        .pill-btn.filled:hover { background: var(--chili-hover); }
        .pill-btn.outline { background: var(--white); border: 2px solid var(--border); color: var(--charcoal); }

        .alert { border-radius: 12px; padding: 12px 16px; font-size: 14px; font-weight: 500; margin-bottom: 20px; }
        .alert.success { background: #ECFDF5; color: var(--curry-green); }
        .alert.error { background: #FDEDEB; color: var(--chili-red); }

        .role-badge { display: inline-block; background: var(--cream); color: var(--charcoal); padding: 4px 12px; border-radius: var(--pill); font-size: 12px; font-weight: 700; text-transform: capitalize; }
    </style>
</head>
<body>

    <nav class="navbar">
        <a href="restaurent" class="logo brand-font">🌶️ Chatpata</a>
        <div class="nav-right">
            <a href="restaurent">&larr; Back to Home</a>
        </div>
    </nav>

    <%
        User user = (User) request.getAttribute("user");
        String successMessage = (String) request.getAttribute("successMessage");
        String errorMessage = (String) request.getAttribute("errorMessage");
    %>

    <div class="container">
        <div class="page-header">
            <h1 class="brand-font">My Profile</h1>
            <p>View and update your account details.</p>
        </div>

        <% if (successMessage != null) { %>
            <div class="alert success"><%= successMessage %></div>
        <% } %>
        <% if (errorMessage != null) { %>
            <div class="alert error"><%= errorMessage %></div>
        <% } %>

        <!-- Account Info -->
        <div class="card">
            <div class="card-header">
                <h3 class="brand-font">Account Info</h3>
                <button class="edit-toggle" onclick="document.getElementById('infoView').style.display='none'; document.getElementById('infoEdit').style.display='block';">Edit</button>
            </div>

            <div id="infoView">
                <div class="info-row"><span class="label">Name</span><span class="value"><%= user.getUserName() %></span></div>
                <div class="info-row"><span class="label">Email</span><span class="value"><%= user.getEmail() %></span></div>
                <div class="info-row"><span class="label">Address</span><span class="value"><%= user.getAddress() != null ? user.getAddress() : "-" %></span></div>
                <div class="info-row"><span class="label">Account type</span><span class="role-badge"><%= user.getRole() %></span></div>
            </div>

            <div id="infoEdit" style="display:none;">
                <form method="POST" action="profile">
                    <input type="hidden" name="action" value="updateInfo">
                    <div class="form-group">
                        <label for="userName">Name</label>
                        <input type="text" id="userName" name="userName" value="<%= user.getUserName() %>" required>
                    </div>
                    <div class="form-group">
                        <label for="email">Email</label>
                        <input type="email" id="email" name="email" value="<%= user.getEmail() %>" required>
                    </div>
                    <div class="form-group">
                        <label for="address">Address</label>
                        <input type="text" id="address" name="address" value="<%= user.getAddress() != null ? user.getAddress() : "" %>">
                    </div>
                    <div class="btn-row">
                        <button type="submit" class="pill-btn filled">Save Changes</button>
                        <button type="button" class="pill-btn outline" onclick="document.getElementById('infoEdit').style.display='none'; document.getElementById('infoView').style.display='block';">Cancel</button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Change Password -->
        <div class="card">
            <div class="card-header">
                <h3 class="brand-font">Change Password</h3>
            </div>
            <form method="POST" action="profile">
                <input type="hidden" name="action" value="changePassword">
                <div class="form-group">
                    <label for="currentPassword">Current Password</label>
                    <input type="password" id="currentPassword" name="currentPassword" required>
                </div>
                <div class="form-group">
                    <label for="newPassword">New Password</label>
                    <input type="password" id="newPassword" name="newPassword" minlength="6" required>
                </div>
                <div class="form-group">
                    <label for="confirmPassword">Confirm New Password</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" minlength="6" required>
                </div>
                <button type="submit" class="pill-btn filled">Update Password</button>
            </form>
        </div>
    </div>

</body>
</html>
