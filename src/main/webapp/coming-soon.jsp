<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chatpata - Coming Soon</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Fraunces:opsz,wght@9..144,400..800&family=Inter:wght@300..700&display=swap" rel="stylesheet">
    <style>
        :root {
            --cream: #FFF6EA; --charcoal: #241C1A; --chili-red: #D6402F;
            --white: #FFFFFF; --shadow-soft: 0 4px 24px rgba(36,28,26,0.08);
            --radius: 22px; --pill: 9999px;
        }
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Inter', sans-serif; background: var(--cream); color: var(--charcoal);
            min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 40px 20px;
        }
        .brand-font { font-family: 'Fraunces', serif; }
        a { text-decoration: none; }
        .card {
            background: var(--white); border-radius: var(--radius); box-shadow: var(--shadow-soft);
            padding: 56px 40px; text-align: center; max-width: 460px; width: 100%;
        }
        .logo { font-size: 24px; font-weight: 700; color: var(--chili-red); display: block; margin-bottom: 24px; }
        .icon { font-size: 48px; margin-bottom: 16px; }
        h1 { font-size: 26px; margin-bottom: 10px; }
        p { color: #706764; font-size: 15px; margin-bottom: 28px; }
        .home-btn {
            display: inline-block; background: var(--chili-red); color: var(--white);
            padding: 12px 32px; border-radius: var(--pill); font-weight: 700;
        }
    </style>
</head>
<body>
    <div class="card">
        <a href="restaurent" class="logo">🌶️ Chatpata</a>
        <div class="icon">🚧</div>
        <%
            String pageName = request.getParameter("page");
            if (pageName == null || pageName.trim().isEmpty()) {
                pageName = "This page";
            }
        %>
        <h1 class="brand-font"><%= pageName %> is coming soon</h1>
        <p>We're still working on this one. Check back later!</p>
        <a href="restaurent" class="home-btn">Back to Home</a>
    </div>
</body>
</html>
