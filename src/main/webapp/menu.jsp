<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="com.tap.model.Menu" %>
<%@ page import="com.tap.model.Restaurant" %>

<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
%>





<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Spice Garden - Chatpata</title>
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
            padding-bottom: 80px; /* Space for floating cart */
        }

        h1, h2, h3, h4, h5, h6, .brand-font {
            font-family: 'Fraunces', serif;
        }

        a {
            text-decoration: none;
            color: inherit;
        }

        ul {
            list-style: none;
        }

        button, input {
            font-family: 'Inter', sans-serif;
            outline: none;
            border: none;
            background: none;
        }

        button:focus-visible, input:focus-visible, a:focus-visible {
            outline: 2px solid var(--chili-red);
            outline-offset: 2px;
            border-radius: 4px;
        }

        .pill-btn {
            border-radius: 50px;
            padding: 10px 24px;
            font-weight: 600;
            cursor: pointer;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .pill-btn.outline {
            border: 2px solid var(--chili-red);
            color: var(--chili-red);
        }

        .pill-btn.outline:hover {
            background-color: var(--chili-red);
            color: var(--white);
        }
        
        .pill-btn.primary {
            background-color: var(--chili-red);
            color: var(--white);
        }

        /* Navbar */
        .navbar {
            position: sticky;
            top: 0;
            left: 0;
            width: 100%;
            background-color: var(--white);
            box-shadow: var(--shadow-soft);
            z-index: 1000;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 16px 5%;
        }

        .nav-left {
            display: flex;
            align-items: center;
            gap: 24px;
        }

        .logo {
            font-size: 24px;
            font-weight: 700;
            color: var(--chili-red);
        }

        .location-selector {
            display: flex;
            align-items: center;
            gap: 4px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            color: var(--charcoal);
        }

        .nav-center {
            flex: 1;
            max-width: 400px;
            margin: 0 24px;
        }

        .search-bar {
            width: 100%;
            display: flex;
            align-items: center;
            background-color: var(--cream);
            border-radius: 50px;
            padding: 10px 20px;
            gap: 12px;
        }

        .search-bar input {
            width: 100%;
            font-size: 14px;
        }

        .nav-right {
            display: flex;
            align-items: center;
            gap: 24px;
        }

        .nav-links {
            display: flex;
            gap: 20px;
            font-weight: 500;
            font-size: 15px;
        }
        
        .nav-links a:hover {
            color: var(--chili-red);
        }

        .cart-btn {
            position: relative;
            background: none;
            border: none;
            cursor: pointer;
            font-size: 24px;
        }

        .cart-badge {
            position: absolute;
            top: -5px;
            right: -8px;
            background-color: var(--chili-red);
            color: var(--white);
            font-size: 12px;
            font-weight: 700;
            border-radius: 50%;
            width: 20px;
            height: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        /* Banner */
        .banner {
            position: relative;
            height: 350px;
            width: 100%;
            background: url('https://images.unsplash.com/photo-1642821373181-696a54913e93?w=600&h=400&fit=crop') center/cover no-repeat;
        }
        
        .banner-overlay {
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(to top, rgba(36,28,26,0.9) 0%, rgba(36,28,26,0.4) 50%, rgba(36,28,26,0) 100%);
            display: flex;
            align-items: flex-end;
            padding: 40px 5%;
        }

        .banner-content {
            color: var(--white);
            display: flex;
            align-items: flex-end;
            gap: 24px;
            width: 100%;
        }

        .rest-logo {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background-color: var(--white);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            color: var(--chili-red);
            box-shadow: var(--shadow-soft);
        }

        .rest-info h1 {
            font-size: 42px;
            margin-bottom: 8px;
        }

        .rest-tags {
            display: flex;
            gap: 12px;
            margin-bottom: 12px;
            flex-wrap: wrap;
        }

        .tag {
            background-color: rgba(255,255,255,0.2);
            backdrop-filter: blur(4px);
            padding: 4px 12px;
            border-radius: 50px;
            font-size: 13px;
            font-weight: 500;
        }

        .rest-meta {
            display: flex;
            gap: 16px;
            align-items: center;
            font-size: 14px;
        }

        .rating-badge {
            background-color: var(--curry-green);
            color: var(--white);
            padding: 4px 8px;
            border-radius: 6px;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            gap: 4px;
        }

        /* Menu Content */
        .menu-container {
            max-width: 900px;
            margin: 40px auto;
            padding: 0 5%;
        }

        .menu-section {
            margin-bottom: 48px;
            scroll-margin-top: 140px;
        }

        .menu-section h2 {
            font-size: 28px;
            margin-bottom: 24px;
            color: var(--charcoal);
        }

        .dish-card {
            background-color: var(--white);
            border-radius: var(--border-radius);
            padding: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 16px;
            box-shadow: var(--shadow-soft);
            transition: var(--transition);
        }

        .dish-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 30px rgba(36,28,26,0.12);
        }

        .dish-info {
            flex: 1;
            padding-right: 20px;
        }

        .dish-name {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 4px;
        }

        .dish-price {
            font-weight: 600;
            margin-bottom: 8px;
        }

        .dish-desc {
            font-size: 14px;
            color: #666;
            margin-bottom: 16px;
            line-height: 1.4;
        }

        .add-action {
            display: inline-block;
            min-width: 100px;
        }

        .add-btn {
            padding: 6px 24px;
            border: 1px solid var(--chili-red);
            color: var(--chili-red);
            border-radius: 50px;
            font-weight: 600;
            background: var(--cream);
            cursor: pointer;
            transition: var(--transition);
            width: 100%;
        }
        
        .add-btn:hover {
            background-color: var(--chili-red);
            color: var(--white);
        }

        .stepper {
            display: flex;
            align-items: center;
            justify-content: space-between;
            background-color: var(--chili-red);
            color: var(--white);
            border-radius: 50px;
            padding: 6px 12px;
            width: 100%;
        }

        .step-btn {
            color: var(--white);
            font-size: 18px;
            font-weight: 700;
            cursor: pointer;
            width: 24px;
            height: 24px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .step-count {
            font-weight: 600;
            font-size: 14px;
        }

        .dish-image {
            width: 120px;
            height: 120px;
            border-radius: 16px;
            object-fit: cover;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        /* Floating Cart */
        .floating-cart {
            position: fixed;
            bottom: 0;
            left: 0;
            width: 100%;
            background-color: var(--chili-red);
            color: var(--white);
            padding: 16px 5%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            z-index: 1000;
            transform: translateY(100%);
            transition: transform 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            box-shadow: 0 -4px 20px rgba(214, 64, 47, 0.3);
        }

        .floating-cart.visible {
            transform: translateY(0);
        }

        .cart-info {
            font-weight: 600;
            font-size: 16px;
        }

        .cart-action {
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 700;
            font-size: 16px;
        }

        /* Footer */
        .footer {
            background-color: var(--white);
            padding: 60px 5% 40px;
            margin-top: 60px;
        }

        .footer-content {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr 1fr;
            gap: 40px;
            margin-bottom: 40px;
        }

        .footer-brand .logo {
            margin-bottom: 16px;
            display: block;
        }

        .footer-brand p {
            color: #666;
            font-size: 14px;
        }

        .footer-col h4 {
            font-size: 16px;
            margin-bottom: 20px;
            color: var(--charcoal);
        }

        .footer-col ul {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .footer-col a {
            color: #666;
            font-size: 14px;
            transition: var(--transition);
        }

        .footer-col a:hover {
            color: var(--chili-red);
        }

        .footer-bottom {
            padding-top: 24px;
            border-top: 1px solid #EAEAEA;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: #666;
            font-size: 14px;
        }
        
        .social-icons {
            display: flex;
            gap: 16px;
        }
        
        .social-icons svg {
            width: 24px;
            height: 24px;
            fill: currentColor;
            transition: var(--transition);
            cursor: pointer;
        }
        
        .social-icons svg:hover {
            color: var(--chili-red);
        }

        /* Responsive */
        @media (max-width: 768px) {
            .nav-center, .nav-links {
                display: none;
            }
            .banner-content {
                flex-direction: column;
                align-items: flex-start;
                gap: 16px;
            }
            .rest-logo {
                width: 60px;
                height: 60px;
                font-size: 24px;
            }
            .rest-info h1 {
                font-size: 32px;
            }
            .dish-card {
                flex-direction: column-reverse;
                gap: 16px;
            }
            .dish-info {
                padding-right: 0;
                width: 100%;
            }
            .dish-image {
                width: 100%;
                height: 200px;
            }
            .footer-content {
                grid-template-columns: 1fr;
            }
            .floating-cart {
                padding-bottom: max(16px, env(safe-area-inset-bottom));
            }
        }
    </style>
</head>
<body>

    <%
        // Restaurant id for this menu page, used to redirect cart actions back here
        String restIdParam = request.getParameter("id");

        // Real cart state from session, used for badge / stepper / floating bar
        Map<Integer, Integer> cartQtyMap = (Map<Integer, Integer>) session.getAttribute("cartQuantities");
        List<Menu> cartItemsList = (List<Menu>) session.getAttribute("cartItems");

        int cartTotalQty = 0;
        double cartTotalPrice = 0;
        if (cartQtyMap != null) {
            for (int q : cartQtyMap.values()) cartTotalQty += q;
        }
        if (cartItemsList != null && cartQtyMap != null) {
            for (Menu m : cartItemsList) {
                int q = cartQtyMap.containsKey(m.getMenuId()) ? cartQtyMap.get(m.getMenuId()) : 0;
                cartTotalPrice += m.getPrice() * q;
            }
        }
    %>

    <!-- Navbar -->
    <nav class="navbar">
        <div class="nav-left">
            <a href="restaurent" class="logo brand-font">🌶️ Chatpata</a>
            <%
    String selectedLocation = (String) session.getAttribute("selectedLocation");
    if (selectedLocation == null || selectedLocation.trim().isEmpty()) {
        selectedLocation = "Koramangala, Bangalore";
    }
%>
<div class="location-selector" style="cursor:default;">
    📍 <%= selectedLocation %>
</div>
        </div>
        <div class="nav-center">
            <div class="search-bar">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>
                <input type="text" id="dishSearchInput" placeholder="Search for dishes...">
            </div>
        </div>
        <div class="nav-right">
            <ul class="nav-links">
                <li><a href="restaurent">Home</a></li>
                <li><a href="#offers">Offers</a></li>
                <li><a href="help.jsp">Help</a></li>
            </ul>
            <%
    String loggedInName = (String) session.getAttribute("userName");
%>
<% if (loggedInName != null) { %>
    <div style="position:relative;" id="accountSelector">
        <button type="button" onclick="document.getElementById('accountDropdown').style.display = document.getElementById('accountDropdown').style.display === 'block' ? 'none' : 'block';"
            class="pill-btn outline" style="cursor:pointer;">
            👤 <%= loggedInName %> ▾
        </button>
        <div id="accountDropdown" style="display:none; position:absolute; top:calc(100% + 8px); right:0; background:var(--white); border:1px solid #E5E0DA; border-radius:12px; box-shadow:0 8px 24px rgba(36,28,26,0.12); min-width:160px; z-index:200; overflow:hidden;">
            <a href="profile" style="display:block; padding:12px 16px; font-weight:500; font-size:14px; color:var(--charcoal);">My Profile</a>
            <a href="myOrders" style="display:block; padding:12px 16px; font-weight:500; font-size:14px; color:var(--charcoal);">My Orders</a>
            <a href="logout" style="display:block; padding:12px 16px; font-weight:500; font-size:14px; color:var(--red);">Logout</a>
        </div>
    </div>
<% } else { %>
    <a href="login.jsp" class="pill-btn outline">Sign In</a>
<% } %>
            <a href="cart.jsp" class="cart-btn" aria-label="Cart">
                <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="9" cy="21" r="1"></circle><circle cx="20" cy="21" r="1"></circle><path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path></svg>
                <span class="cart-badge" id="nav-cart-count"><%= cartTotalQty %></span>
            </a>
        </div>
    </nav>

    <!-- Banner -->
    <%
    Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
    String bannerImg = "https://images.unsplash.com/photo-1642821373181-696a54913e93?w=600&h=400&fit=crop";
    String initials = "R";
    if (restaurant != null) {
        String rImg = restaurant.getImagePath();
        if (rImg != null && !rImg.trim().isEmpty()) {
            bannerImg = rImg.startsWith("http") ? rImg : "images/" + rImg;
        }
        String[] words = restaurant.getName().trim().split("\\s+");
        initials = words.length > 1
                ? ("" + words[0].charAt(0) + words[1].charAt(0)).toUpperCase()
                : restaurant.getName().substring(0, Math.min(2, restaurant.getName().length())).toUpperCase();
    }
%>
<header class="banner" style="background-image: url('<%= bannerImg %>');">
    <div class="banner-overlay">
        <div class="banner-content">
            <div class="rest-logo brand-font"><%= initials %></div>
            <div class="rest-info">
                <h1 class="brand-font"><%= restaurant != null ? restaurant.getName() : "Restaurant" %></h1>
                <div class="rest-tags">
                    <span class="tag"><%= restaurant != null ? restaurant.getCuisineType() : "" %></span>
                </div>
                <div class="rest-meta">
                    <span class="rating-badge"><%= restaurant != null ? restaurant.getRating() : "" %> ★</span>
                    <span>•</span>
                    <span><%= restaurant != null ? restaurant.getDeliveryTime() : "" %> min</span>
                    <span>•</span>
                    <span><%= restaurant != null ? restaurant.getAddress() : "" %></span>
                </div>
            </div>
        </div>
    </div>
</header>

    <!-- Menu Content -->
    <main class="menu-container" style="margin-top: 40px;">
        
        <section class="menu-section">
    <h2 class="brand-font">Menu Items</h2>
    <div id="noDishMatch" style="display:none; text-align:center; padding:40px; font-size:1.1rem; color:#554A47;">
        No dishes match your search.
    </div>
            
            <% 
                List<Menu> menuList = (List<Menu>) request.getAttribute("menuList");
                
                if (menuList != null && !menuList.isEmpty()) {
                    for (Menu item : menuList) {
                        String imgPath = item.getImagePath();
                        if (imgPath == null || imgPath.trim().isEmpty()) {
                            imgPath = "https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=600&h=400&fit=crop";
                        } else if (!imgPath.startsWith("http")) {
                            imgPath = "images/" + imgPath;
                        }

                        int itemQty = (cartQtyMap != null && cartQtyMap.containsKey(item.getMenuId()))
                                ? cartQtyMap.get(item.getMenuId()) : 0;
            %>
            
            <div class="dish-card">
                <div class="dish-info">
                    <h3 class="dish-name"><%= item.getItemName() %></h3>
                    <div class="dish-price">₹<%= item.getPrice() %></div>
                    <p class="dish-desc"><%= item.getDescription() %></p>
                    
                    <div class="add-action" data-price="<%= item.getPrice() %>">
                        <% if (item.isAvailable()) { %>
                            <% if (itemQty > 0) { %>
                                <div class="stepper">
                                    <form method="POST" action="CartServlet" style="display:inline;">
                                        <input type="hidden" name="action" value="decrease">
                                        <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">
                                        <button type="submit" class="step-btn minus">−</button>
                                    </form>
                                    <span class="step-count"><%= itemQty %></span>
                                    <form method="POST" action="CartServlet" style="display:inline;">
                                        <input type="hidden" name="action" value="increase">
                                        <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">
                                        <button type="submit" class="step-btn plus">+</button>
                                    </form>
                                </div>
                            <% } else { %>
                                <form method="POST" action="CartServlet">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">
                                    <button type="submit" class="add-btn">ADD</button>
                                </form>
                            <% } %>
                        <% } else { %>
                            <button class="add-btn" disabled style="opacity: 0.5; cursor: not-allowed; border-color: #ccc; color: #666;">Out of Stock</button>
                        <% } %>
                    </div>
                </div>
                <img src="<%= imgPath %>" alt="<%= item.getItemName() %>" class="dish-image">
            </div>
            
            <%
                    }
                } else {
            %>
                <div style="text-align: center; padding: 40px; font-size: 1.2rem; color: #554A47;">
                    <p>No menu items available for this restaurant.</p>
                </div>
            <%
                }
            %>
            
        </section>
    </main>

    <!-- Floating Cart Bar -->
    <a href="cart.jsp" class="floating-cart <%= cartTotalQty > 0 ? "visible" : "" %>" id="floating-cart">
        <div class="cart-info">
            <span id="fc-count"><%= cartTotalQty %></span> items | ₹<span id="fc-total"><%= String.format("%.0f", cartTotalPrice) %></span>
        </div>
        <div class="cart-action">
            View Cart <span>→</span>
        </div>
    </a>

    <!-- Footer -->
    <footer class="footer">
        <div class="footer-content">
            <div class="footer-brand">
                <span class="logo brand-font" style="font-size: 24px; color: var(--chili-red); font-weight: 700;">🌶️ Chatpata</span>
                <p>Delivering hot, fresh, and chatpata flavors right to your doorstep. Satisfy your cravings instantly.</p>
            </div>
            <div class="footer-col">
                <h4 class="brand-font">Company</h4>
                <ul>
                   <li><a href="coming-soon.jsp?page=About+Us">About Us</a></li>
				   <li><a href="coming-soon.jsp?page=Careers">Careers</a></li>
				   <li><a href="coming-soon.jsp?page=Blog">Blog</a></li>
                </ul>
            </div>
            <div class="footer-col">
                <h4 class="brand-font">Partner</h4>
                <ul>
                    <li><a href="coming-soon.jsp?page=Partner+Program">Partner with us</a></li>
					<li><a href="coming-soon.jsp?page=Corporate+Orders">For Corporates</a></li>
                </ul>
            </div>
            <div class="footer-col">
                <h4 class="brand-font">Legal</h4>
                <ul>
                   <li><a href="coming-soon.jsp?page=Privacy+Policy">Privacy Policy</a></li>
				   <li><a href="coming-soon.jsp?page=Terms+of+Service">Terms of Service</a></li>
				   <li><a href="coming-soon.jsp?page=Security">Security</a></li>
                </ul>
            </div>
        </div>
        <div class="footer-bottom">
            <p>© 2026 Chatpata Technologies Ltd.</p>
            <div class="social-icons">
                <svg viewBox="0 0 24 24"><path d="M22 12c0-5.523-4.477-10-10-10S2 6.477 2 12c0 4.991 3.657 9.128 8.438 9.878v-6.987h-2.54V12h2.54V9.797c0-2.506 1.492-3.89 3.777-3.89 1.094 0 2.238.195 2.238.195v2.46h-1.26c-1.243 0-1.63.771-1.63 1.562V12h2.773l-.443 2.89h-2.33v6.988C18.343 21.128 22 16.991 22 12z"></path></svg>
                <svg viewBox="0 0 24 24"><path d="M22.46 6c-.77.35-1.6.58-2.46.69.88-.53 1.56-1.37 1.88-2.38-.83.5-1.75.85-2.72 1.05C18.37 4.5 17.26 4 16 4c-2.35 0-4.27 1.92-4.27 4.29 0 .34.04.67.11.98C8.28 9.09 5.11 7.38 3 4.79c-.37.63-.58 1.37-.58 2.15 0 1.49.75 2.81 1.91 3.56-.71 0-1.37-.2-1.95-.5v.05c0 2.08 1.48 3.82 3.44 4.21a4.22 4.22 0 0 1-1.93.07 4.28 4.28 0 0 0 4 2.98 8.521 8.521 0 0 1-5.33 1.84c-.34 0-.68-.02-1.02-.06C3.44 20.29 5.7 21 8.12 21 16 21 20.33 14.46 20.33 8.79c0-.19 0-.37-.01-.56.84-.6 1.56-1.36 2.14-2.23z"></path></svg>
                <svg viewBox="0 0 24 24"><path d="M12 2c2.717 0 3.056.01 4.122.06 1.065.05 1.79.217 2.428.465.66.254 1.216.598 1.772 1.153.555.556.9 1.11 1.152 1.772.249.637.416 1.363.466 2.427.049 1.066.06 1.405.06 4.123s-.01 3.056-.06 4.123c-.05 1.064-.217 1.79-.466 2.427-.252.662-.597 1.216-1.152 1.772-.556.555-1.11.9-1.772 1.152-.637.249-1.363.416-2.428.466-1.066.049-1.405.06-4.122.06s-3.056-.01-4.122-.06c-1.065-.05-1.79-.217-2.428-.466-.66-.252-1.216-.597-1.772-1.152-.555-.556-.9-1.11-1.153-1.772-.249-.637-.416-1.363-.465-2.427-.049-1.066-.06-1.405-.06-4.123s.01-3.056.06-4.123c.05-1.064.217-1.79.465-2.427.253-.66.598-1.216 1.153-1.772.556-.555 1.11-.9 1.772-1.153.637-.249 1.363-.416 2.428-.465C8.944 2.01 9.283 2 12 2zm0 1.802c-2.67 0-2.987.01-4.042.059-.975.045-1.504.207-1.857.344-.467.182-.8.398-1.15.748-.35.35-.566.683-.748 1.15-.137.353-.3.882-.344 1.857-.048 1.055-.058 1.37-.058 4.041s.01 2.986.058 4.04c.045.976.207 1.505.344 1.858.182.466.399.8.748 1.15.35.35.683.566 1.15.748.353.137.882.3 1.857.344 1.054.048 1.37.058 4.042.058s2.986-.01 4.04-.058c.976-.045 1.505-.207 1.858-.344.466-.182.8-.398 1.15-.748.35-.35.566-.683.748-1.15.137-.353.3-.882.344-1.857.048-1.055.058-1.37.058-4.041s-.01-2.987-.058-4.042c-.045-.975-.207-1.504-.344-1.857-.182-.467-.399-.8-.748-1.15-.35-.35-.683-.566-1.15-.748-.353-.137-.882-.3-1.857-.344-1.055-.048-1.37-.058-4.041-.058zm0 3.06a5.138 5.138 0 1 0 0 10.276 5.138 5.138 0 0 0 0-10.276zm0 8.473a3.335 3.335 0 1 1 0-6.67 3.335 3.335 0 0 1 0 6.67zm3.434-8.084a1.2 1.2 0 1 1-2.4 0 1.2 1.2 0 0 1 2.4 0z"></path></svg>
            </div>
        </div>
    </footer>

    <script>
        // ── AJAX cart controls: no page reload ──
        let navCartCountJS = <%= cartTotalQty %>;
        let floatingCartTotalJS = <%= cartTotalPrice %>;

        function stepperHTML(menuId, qty) {
            return '<div class="stepper">' +
                '<form method="POST" action="CartServlet" style="display:inline;">' +
                '<input type="hidden" name="action" value="decrease">' +
                '<input type="hidden" name="menuId" value="' + menuId + '">' +
                '<button type="submit" class="step-btn minus">−</button></form>' +
                '<span class="step-count">' + qty + '</span>' +
                '<form method="POST" action="CartServlet" style="display:inline;">' +
                '<input type="hidden" name="action" value="increase">' +
                '<input type="hidden" name="menuId" value="' + menuId + '">' +
                '<button type="submit" class="step-btn plus">+</button></form>' +
                '</div>';
        }

        function addButtonHTML(menuId) {
            return '<form method="POST" action="CartServlet">' +
                '<input type="hidden" name="action" value="add">' +
                '<input type="hidden" name="menuId" value="' + menuId + '">' +
                '<button type="submit" class="add-btn">ADD</button></form>';
        }

        function updateFloatingCart() {
            document.getElementById('nav-cart-count').textContent = navCartCountJS;
            document.getElementById('fc-count').textContent = navCartCountJS;
            document.getElementById('fc-total').textContent = Math.round(floatingCartTotalJS);
            const floatingCart = document.getElementById('floating-cart');
            if (navCartCountJS > 0) {
                floatingCart.classList.add('visible');
            } else {
                floatingCart.classList.remove('visible');
            }
        }

        document.addEventListener('submit', function (e) {
            const form = e.target;
            if (form.getAttribute('action') !== 'CartServlet') return;
            e.preventDefault();

            const formData = new FormData(form);
            const cartAction = formData.get('action');
            const menuId = formData.get('menuId');

            const actionDiv = form.closest('.add-action');
            const price = parseFloat(actionDiv.dataset.price);

            fetch('CartServlet', { method: 'POST', body: new URLSearchParams(formData) })
                .then(res => {
                    if (!res.ok) throw new Error('Server responded with status ' + res.status);

                    if (cartAction === 'add') {
                        actionDiv.innerHTML = stepperHTML(menuId, 1);
                        navCartCountJS += 1;
                        floatingCartTotalJS += price;
                    } else if (cartAction === 'increase') {
                        const countEl = actionDiv.querySelector('.step-count');
                        const newCount = parseInt(countEl.textContent, 10) + 1;
                        countEl.textContent = newCount;
                        navCartCountJS += 1;
                        floatingCartTotalJS += price;
                    } else if (cartAction === 'decrease') {
                        const countEl = actionDiv.querySelector('.step-count');
                        const newCount = parseInt(countEl.textContent, 10) - 1;
                        navCartCountJS -= 1;
                        floatingCartTotalJS -= price;
                        if (newCount <= 0) {
                            actionDiv.innerHTML = addButtonHTML(menuId);
                        } else {
                            countEl.textContent = newCount;
                        }
                    }

                    if (navCartCountJS < 0) navCartCountJS = 0;
                    if (floatingCartTotalJS < 0) floatingCartTotalJS = 0;
                    updateFloatingCart();
                })
                .catch(err => {
                    console.error('Cart update failed:', err);
                    alert('Could not update your cart. Please check your connection and try again.');
                });
        });

        // ── Live dish search filter ──
        const dishSearchInput = document.getElementById('dishSearchInput');
        const noDishMatch = document.getElementById('noDishMatch');

        if (dishSearchInput) {
            dishSearchInput.addEventListener('input', () => {
                const term = dishSearchInput.value.trim().toLowerCase();
                const dishCards = document.querySelectorAll('.dish-card');
                let visibleCount = 0;

                dishCards.forEach(card => {
                    const nameEl = card.querySelector('.dish-name');
                    const descEl = card.querySelector('.dish-desc');
                    const name = nameEl ? nameEl.textContent.toLowerCase() : '';
                    const desc = descEl ? descEl.textContent.toLowerCase() : '';

                    if (name.includes(term) || desc.includes(term)) {
                        card.style.display = '';
                        visibleCount++;
                    } else {
                        card.style.display = 'none';
                    }
                });

                noDishMatch.style.display = (visibleCount === 0 && term.length > 0) ? 'block' : 'none';
            });
        }
        
        document.addEventListener('click', (e) => {
            const accountSelector = document.getElementById('accountSelector');
            const accountDropdown = document.getElementById('accountDropdown');
            if (accountSelector && accountDropdown && !accountSelector.contains(e.target)) {
                accountDropdown.style.display = 'none';
            }
        });
    </script>
</body>
</html>
