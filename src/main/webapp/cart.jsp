<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, java.util.Map, java.util.ArrayList" %>
<%@ page import="com.tap.model.Menu" %>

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
    <title>Chatpata - Your Cart</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Fraunces:opsz,wght@9..144,400..800&family=Inter:wght@300..700&display=swap" rel="stylesheet">
    <style>
        :root {
            --cream: #FFF6EA;
            --charcoal: #241C1A;
            --muted: #666666;
            --chili-red: #D6402F;
            --chili-hover: #b83425;
            --turmeric: #F2A93B;
            --curry-green: #4B6C4B;
            --white: #FFFFFF;
            --border: #EAEAEA;
            --shadow-soft: 0 4px 24px rgba(36,28,26,0.08);
            --radius: 22px;
            --pill: 9999px;
            --transition: all 0.3s ease;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--cream);
            color: var(--charcoal);
            line-height: 1.5;
            padding-bottom: 90px;
        }

        h1,h2,h3,h4,.brand-font { font-family: 'Fraunces', serif; }
        a { text-decoration: none; color: inherit; }
        button, input { font-family: 'Inter', sans-serif; border: none; background: none; outline: none; }
        button { cursor: pointer; }

        /* ── Navbar ── */
        .navbar {
            position: sticky; top: 0; z-index: 100;
            background: var(--white);
            box-shadow: var(--shadow-soft);
            padding: 16px 5%;
            display: flex; justify-content: space-between; align-items: center;
        }
        .nav-left { display: flex; align-items: center; gap: 24px; }
        .logo { font-size: 24px; font-weight: 700; color: var(--chili-red); }
        .location { font-size: 14px; font-weight: 500; cursor: pointer; }
        .nav-center { flex: 1; max-width: 400px; margin: 0 24px; }
        .search-bar {
            display: flex; align-items: center; gap: 10px;
            background: var(--cream); padding: 10px 20px; border-radius: var(--pill);
        }
        .search-bar input { width: 100%; font-size: 14px; background: none; }
        .nav-right { display: flex; align-items: center; gap: 20px; }
        .nav-links { display: flex; gap: 20px; font-weight: 500; font-size: 15px; }
        .nav-links a:hover { color: var(--chili-red); }
        .pill-btn {
            border-radius: var(--pill); padding: 10px 24px;
            font-weight: 600; transition: var(--transition);
            display: inline-flex; align-items: center; gap: 8px;
        }
        .pill-btn.outline { border: 2px solid var(--chili-red); color: var(--chili-red); }
        .pill-btn.outline:hover { background: var(--chili-red); color: var(--white); }
        .pill-btn.filled { background: var(--chili-red); color: var(--white); }
        .pill-btn.filled:hover { background: var(--chili-hover); }
        .pill-btn.dark { background: var(--charcoal); color: var(--white); }
        .pill-btn.dark:hover { background: #000; transform: translateY(-1px); }
        .cart-icon-btn { position: relative; font-size: 24px; }
        .cart-badge {
            position: absolute; top: -5px; right: -10px;
            background: var(--chili-red); color: var(--white);
            font-size: 11px; font-weight: 700; border-radius: 50%;
            width: 20px; height: 20px;
            display: flex; align-items: center; justify-content: center;
        }

        /* ── Page Layout ── */
        .page-container {
            max-width: 1200px; margin: 0 auto; padding: 32px 5%;
            display: grid; grid-template-columns: 1.5fr 1fr; gap: 32px;
        }
        .main-col { display: flex; flex-direction: column; gap: 24px; }
        .side-col { display: flex; flex-direction: column; gap: 24px; }

        /* ── Page Header ── */
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            flex-wrap: wrap;
            gap: 16px;
        }
        .page-header h1 { font-size: 36px; margin-bottom: 4px; }
        .page-header .sub { color: var(--muted); font-size: 16px; }

        /* ── Card ── */
        .card {
            background: var(--white); border-radius: var(--radius);
            padding: 24px; box-shadow: var(--shadow-soft);
        }

        /* ── Cart Items ── */
        .cart-item {
            display: flex; align-items: center; gap: 16px;
            padding: 16px 0; border-bottom: 1px solid var(--border);
            transition: var(--transition);
        }
        .cart-item:first-child { padding-top: 0; }
        .cart-item:last-child { border-bottom: none; padding-bottom: 0; }
        .cart-item:hover { background: rgba(0,0,0,0.015); border-radius: 12px; padding-left: 8px; padding-right: 8px; }

        .item-img {
            width: 64px; height: 64px; border-radius: 14px;
            object-fit: cover; box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }
        .item-details { flex: 1; }
        .item-name { font-weight: 600; font-size: 16px; margin-bottom: 2px; }
        .item-meta { font-size: 13px; color: var(--muted); }

        .item-actions { display: flex; align-items: center; gap: 20px; }

        .stepper {
            display: inline-flex; align-items: center;
            background: var(--cream); border-radius: var(--pill);
            padding: 4px; border: 1px solid var(--border);
        }
        .stepper button {
            width: 30px; height: 30px; border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            background: var(--white); font-weight: 700; font-size: 16px;
            color: var(--chili-red); box-shadow: 0 1px 3px rgba(0,0,0,0.08);
            transition: var(--transition);
        }
        .stepper button:hover { background: var(--chili-red); color: var(--white); }
        .stepper .count { width: 32px; text-align: center; font-weight: 700; font-size: 15px; }

        .item-price { font-weight: 700; min-width: 75px; text-align: right; font-size: 15px; }

        .remove-btn {
            font-size: 16px;
            opacity: 0.55;
            transition: var(--transition);
            padding: 4px;
        }
        .remove-btn:hover { opacity: 1; transform: scale(1.1); }

        /* ── Promo Section ── */
        .promo-section h3 { margin-bottom: 16px; font-size: 18px; }
        .promo-row { display: flex; gap: 8px; margin-bottom: 16px; }
        .promo-input {
            flex: 1; padding: 12px 20px;
            border: 2px solid var(--border); border-radius: var(--pill);
            background: var(--cream); font-size: 14px;
            transition: var(--transition);
        }
        .promo-input:focus { border-color: var(--chili-red); background: var(--white); box-shadow: 0 0 0 4px rgba(214,64,47,0.1); }
        .promo-offers { display: flex; flex-direction: column; gap: 10px; }
        .promo-card {
            border: 1.5px dashed var(--turmeric);
            background: rgba(242,169,59,0.08);
            padding: 12px 16px; border-radius: 14px;
            display: flex; justify-content: space-between; align-items: center;
        }
        .promo-code-label { font-weight: 700; font-size: 14px; }
        .promo-desc { font-size: 12px; color: var(--muted); }
        .apply-link { color: var(--chili-red); font-weight: 700; font-size: 13px; cursor: pointer; background: none; border: none; }
        .promo-msg {
            margin-top: 8px; font-size: 14px; font-weight: 500;
            display: none; padding: 10px 16px; border-radius: 10px;
        }
        .promo-msg.success { display: block; background: #ECFDF5; color: var(--curry-green); }
        .promo-msg.error { display: block; background: #FFF0EE; color: var(--chili-red); }

        /* ── Bill ── */
        .bill-section h3 { margin-bottom: 16px; font-size: 18px; }
        .bill-row {
            display: flex; justify-content: space-between;
            margin-bottom: 10px; font-size: 15px;
        }
        .bill-row.discount { color: var(--curry-green); font-weight: 500; }
        .bill-divider { height: 1px; background: var(--border); margin: 16px 0; }
        .bill-total {
            display: flex; justify-content: space-between;
            font-weight: 800; font-size: 20px;
        }

        /* ── Delivery Address ── */
        .address-card { display: flex; justify-content: space-between; align-items: flex-start; }
        .address-info { display: flex; gap: 12px; }
        .address-icon { font-size: 24px; }
        .address-label { font-weight: 600; margin-bottom: 2px; }
        .address-text { font-size: 13px; color: var(--muted); max-width: 260px; }
        .change-link { color: var(--chili-red); font-weight: 600; font-size: 14px; white-space: nowrap; background: none; border: none; cursor: pointer; }
        .change-link:hover { text-decoration: underline; }

        /* ── Sticky Bottom Bar ── */
        .sticky-bar {
            position: fixed; bottom: 0; left: 0; width: 100%;
            background: var(--white);
            box-shadow: 0 -6px 24px rgba(0,0,0,0.06);
            padding: 16px 5%;
            display: flex; justify-content: space-between; align-items: center;
            z-index: 90;
        }
        .sticky-label { font-size: 12px; color: var(--muted); }
        .sticky-amount { font-size: 24px; font-weight: 800; }
        .btn-checkout {
            padding: 14px 36px; border-radius: var(--pill);
            background: var(--chili-red); color: var(--white);
            font-weight: 700; font-size: 16px; transition: var(--transition);
            display: inline-flex; align-items: center; gap: 8px;
        }
        .btn-checkout:hover { background: var(--chili-hover); transform: translateY(-2px); box-shadow: 0 8px 24px rgba(214,64,47,0.3); }

        /* ── Empty State ── */
        .empty-state {
            display: none; flex-direction: column; align-items: center;
            justify-content: center; text-align: center;
            padding: 80px 32px; background: var(--white);
            border-radius: var(--radius); box-shadow: var(--shadow-soft);
            max-width: 600px; margin: 60px auto;
        }
        .empty-icon { font-size: 64px; margin-bottom: 16px; }
        .empty-state h2 { margin-bottom: 8px; font-size: 28px; }
        .empty-state p { color: var(--muted); margin-bottom: 24px; font-size: 16px; }

        /* ── Footer ── */
        .footer { background: var(--white); padding: 60px 5% 40px; margin-top: 60px; }
        .footer-content {
            max-width: 1200px; margin: 0 auto 40px;
            display: grid; grid-template-columns: 2fr 1fr 1fr 1fr; gap: 40px;
        }
        .footer-brand .logo { margin-bottom: 16px; display: block; }
        .footer-brand p { color: var(--muted); font-size: 14px; }
        .footer-col h4 { font-size: 16px; margin-bottom: 20px; }
        .footer-col ul { list-style: none; display: flex; flex-direction: column; gap: 12px; }
        .footer-col a { color: var(--muted); font-size: 14px; transition: var(--transition); }
        .footer-col a:hover { color: var(--chili-red); }
        .footer-bottom {
            max-width: 1200px; margin: 0 auto; padding-top: 24px;
            border-top: 1px solid var(--border);
            display: flex; justify-content: space-between; align-items: center;
            color: var(--muted); font-size: 14px;
        }
        .social-icons { display: flex; gap: 16px; }
        .social-icons svg { width: 22px; height: 22px; fill: currentColor; transition: var(--transition); }
        .social-icons a:hover svg { fill: var(--chili-red); }

        /* ── Responsive ── */
        @media (max-width: 900px) {
            .page-container { grid-template-columns: 1fr; }
            .footer-content { grid-template-columns: 1fr 1fr; }
        }
        @media (max-width: 768px) {
            .nav-center, .nav-links { display: none; }
            .cart-item { flex-wrap: wrap; }
            .item-actions { width: 100%; justify-content: space-between; margin-top: 8px; }
        }
        @media (max-width: 480px) {
            .footer-content { grid-template-columns: 1fr; }
            .footer-bottom { flex-direction: column; gap: 12px; text-align: center; }
        }
    </style>
</head>
<body>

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
<div class="location">📍 <%= selectedLocation %></div>
        </div>
        
        <div class="nav-right">
            <div class="nav-links">
                <a href="restaurent">Home</a>
                <a href="#offers">Offers</a>
                <a href="help.jsp">Help</a>
            </div>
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
            <a href="cart.jsp" class="cart-icon-btn">
                🛒
                <span class="cart-badge" id="nav-cart-badge">0</span>
            </a>
        </div>
    </nav>

    <%
        List<Menu> cartList = (List<Menu>) session.getAttribute("cartItems");
        Map<Integer, Integer> quantityMap = (Map<Integer, Integer>) session.getAttribute("cartQuantities");
        Integer cartRestId = (Integer) session.getAttribute("cartRestaurantId");

        boolean hasItems = (cartList != null && !cartList.isEmpty());
        double itemTotal = 0;
        int totalQty = 0;

        if (hasItems && quantityMap != null) {
            for (Menu m : cartList) {
                int qty = quantityMap.getOrDefault(m.getMenuId(), 1);
                totalQty += qty;
                itemTotal += m.getPrice() * qty;
            }
        }
		
        
        String deliveryAddress = (String) session.getAttribute("deliveryAddress");
        if (deliveryAddress == null || deliveryAddress.trim().isEmpty()) {
            deliveryAddress = "42, 5th Cross, Koramangala 4th Block, Bangalore 560034";
        }
        
        double deliveryFee = 40.0;
        double platformFee = 6.0;
        double gst = itemTotal * 0.05;
        double grandTotal = itemTotal + deliveryFee + platformFee + gst;
    %>

    <% if (hasItems) { %>
    <!-- Main Content -->
    <div class="page-container" id="main-container">

        <!-- Left Column -->
        <div class="main-col">
            <div class="page-header">
                <div>
                    <h1 class="brand-font">Your Cart</h1>
                    <p class="sub">From your selected restaurant</p>
                </div>
                <a href="menu?id=<%= cartRestId != null ? cartRestId : "" %>" class="pill-btn dark">+ Add more items</a>
            </div>

            <div class="card">
                <%
                    for (Menu item : cartList) {
                        int qty = quantityMap.getOrDefault(item.getMenuId(), 1);
                        double lineTotal = item.getPrice() * qty;
                        String imgPath = item.getImagePath();
                        if (imgPath == null || imgPath.trim().isEmpty()) {
                            imgPath = "https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=300&h=300&fit=crop";
                        } else if (!imgPath.startsWith("http")) {
                            imgPath = "images/" + imgPath;
                        }
                %>
                <div class="cart-item" data-price="<%= item.getPrice() %>">
                    <img src="<%= imgPath %>" alt="<%= item.getItemName() %>" class="item-img">
                    <div class="item-details">
                        <div class="item-name"><%= item.getItemName() %></div>
                        <div class="item-meta"><%= item.getDescription() != null ? item.getDescription() : "" %></div>
                    </div>
                    <div class="item-actions">
                        <div class="stepper">
                            <form method="POST" action="CartServlet" style="display:inline;">
                                <input type="hidden" name="action" value="decrease">
                                <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">
                                <button type="submit">−</button>
                            </form>
                            <span class="count"><%= qty %></span>
                            <form method="POST" action="CartServlet" style="display:inline;">
                                <input type="hidden" name="action" value="increase">
                                <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">
                                <button type="submit">+</button>
                            </form>
                        </div>
                        <div class="item-price">₹<%= String.format("%.0f", lineTotal) %></div>
                        <form method="POST" action="CartServlet" style="display:inline;">
                            <input type="hidden" name="action" value="remove">
                            <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">
                            <button type="submit" class="remove-btn" title="Remove item">🗑️</button>
                        </form>
                    </div>
                </div>
                <% } %>
            </div>
        </div>

        <!-- Right Column -->
        <div class="side-col">

            <!-- Promo Code -->
            <div class="card promo-section">
                <h3 class="brand-font">Offers & Benefits</h3>
                <div class="promo-row">
                    <input type="text" id="promo-input" class="promo-input" placeholder="Enter promo code">
                    <button class="pill-btn filled" id="apply-promo-btn" onclick="applyPromo()">Apply</button>
                </div>
                <div class="promo-msg" id="promo-msg"></div>
                <div class="promo-offers">
                    <div class="promo-card">
                        <div>
                            <div class="promo-code-label">CHATPATA60</div>
                            <div class="promo-desc">60% off up to ₹120</div>
                        </div>
                        <button class="apply-link" onclick="document.getElementById('promo-input').value='CHATPATA60'; applyPromo();">Apply</button>
                    </div>
                    <div class="promo-card">
                        <div>
                            <div class="promo-code-label">WELCOME</div>
                            <div class="promo-desc">Free delivery on first order</div>
                        </div>
                        <button class="apply-link" onclick="document.getElementById('promo-input').value='WELCOME'; applyPromo();">Apply</button>
                    </div>
                </div>
            </div>

            <!-- Bill Breakdown -->
            <div class="card bill-section">
                <h3 class="brand-font">Bill Details</h3>
                <div class="bill-row">
                    <span>Item Total</span>
                    <span id="bill-item-total">₹<%= String.format("%.0f", itemTotal) %></span>
                </div>
                <div class="bill-row" id="bill-delivery-row">
                    <span>Delivery Fee</span>
                    <span id="bill-delivery">₹<%= String.format("%.0f", deliveryFee) %></span>
                </div>
                <div class="bill-row">
                    <span>Platform Fee</span>
                    <span>₹<%= String.format("%.0f", platformFee) %></span>
                </div>
                <div class="bill-row">
                    <span>GST (5%)</span>
                    <span id="bill-gst">₹<%= String.format("%.2f", gst) %></span>
                </div>
                <div class="bill-row discount" id="bill-discount-row" style="display: none;">
                    <span>Discount</span>
                    <span id="bill-discount">-₹0</span>
                </div>
                <div class="bill-divider"></div>
                <div class="bill-total brand-font">
                    <span>To Pay</span>
                    <span id="bill-grand-total">₹<%= String.format("%.2f", grandTotal) %></span>
                </div>
            </div>

          <!-- Delivery Address -->
<div class="card address-card" id="addressDisplay">
    <div class="address-info">
        <div class="address-icon">🏠</div>
        <div>
            <div class="address-label">Deliver to</div>
            <div class="address-text"><%= deliveryAddress %></div>
        </div>
    </div>
    <button type="button" class="change-link" onclick="document.getElementById('addressDisplay').style.display='none'; document.getElementById('addressEditForm').style.display='block';">Change</button>
</div>

<div class="card" id="addressEditForm" style="display:none;">
    <h3 style="margin-bottom:12px; font-size:16px;">Update delivery address</h3>
    <form method="POST" action="AddressServlet">
        <textarea name="newAddress" rows="3" style="width:100%; padding:12px; border:2px solid var(--border); border-radius:14px; font-family:inherit; font-size:14px; margin-bottom:12px;" placeholder="Enter your full delivery address"><%= deliveryAddress %></textarea>
        <input type="hidden" name="redirect" value="cart.jsp">
        <div style="display:flex; gap:10px;">
            <button type="submit" class="pill-btn filled">Save Address</button>
            <button type="button" class="pill-btn outline" onclick="document.getElementById('addressEditForm').style.display='none'; document.getElementById('addressDisplay').style.display='flex';">Cancel</button>
        </div>
    </form>
</div>
        </div>
    </div>

    <!-- Sticky Bottom Bar -->
    <div class="sticky-bar" id="sticky-bar">
        <div>
            <div class="sticky-label">To Pay</div>
            <div class="sticky-amount brand-font" id="sticky-grand-total">₹<%= String.format("%.2f", grandTotal) %></div>
        </div>
        <a href="checkout" class="btn-checkout">Proceed to Checkout →</a>
    </div>

    <% } else { %>
    <!-- Empty State -->
    <div class="empty-state" style="display: flex;">
        <div class="empty-icon">🍽️</div>
        <h2 class="brand-font">Your cart is empty</h2>
        <p>Looks like you haven't added any dishes yet. Go explore some amazing restaurants!</p>
        <a href="restaurent" class="pill-btn filled" style="padding: 14px 36px; font-size: 16px;">Browse Restaurants</a>
    </div>
    <% } %>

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
            <p>&copy; 2026 Chatpata Technologies Ltd.</p>
            <div class="social-icons">
                <a href="#"><svg viewBox="0 0 24 24"><path d="M18 2h-3a5 5 0 00-5 5v3H7v4h3v8h4v-8h3l1-4h-4V7a1 1 0 011-1h3z"/></svg></a>
                <a href="#"><svg viewBox="0 0 24 24"><path d="M23 3a10.9 10.9 0 01-3.14 1.53 4.48 4.48 0 00-7.86 3v1A10.66 10.66 0 013 4s-4 9 5 13a11.64 11.64 0 01-7 2c9 5 20 0 20-11.5a4.5 4.5 0 00-.08-.83A7.72 7.72 0 0023 3z"/></svg></a>
                <a href="#"><svg viewBox="0 0 24 24"><rect x="2" y="2" width="20" height="20" rx="5" ry="5"/><path d="M16 11.37A4 4 0 1112.63 8 4 4 0 0116 11.37z"/><line x1="17.5" y1="6.5" x2="17.51" y2="6.5"/></svg></a>
            </div>
        </div>
    </footer>

    <script>
        // ── Config from server-rendered values ──
        let deliveryFee = 40;
        let platformFee = 6;
        window.activePromo = null;

        // ── AJAX quantity controls: no page reload ──
        document.addEventListener('submit', function (e) {
            const form = e.target;
            if (form.getAttribute('action') !== 'CartServlet') return;
            e.preventDefault();

            const formData = new FormData(form);
            const cartAction = formData.get('action');

            const itemRow = form.closest('.cart-item');
            if (!itemRow) return;

            fetch('CartServlet', { method: 'POST', body: new URLSearchParams(formData) })
                .then(res => {
                    if (!res.ok) throw new Error('Server responded with status ' + res.status);

                    const countEl = itemRow.querySelector('.count');
                    const price = parseFloat(itemRow.dataset.price);
                    let qty = parseInt(countEl.textContent, 10);

                    if (cartAction === 'increase') {
                        qty++;
                    } else if (cartAction === 'decrease') {
                        qty--;
                    } else if (cartAction === 'remove') {
                        qty = 0;
                    }

                    if (qty <= 0) {
                        itemRow.remove();
                        const remaining = document.querySelectorAll('.cart-item').length;
                        if (remaining === 0) {
                            location.reload(); // fall back to the proper empty-cart page
                            return;
                        }
                    } else {
                        countEl.textContent = qty;
                        itemRow.querySelector('.item-price').textContent = '₹' + Math.round(qty * price);
                    }

                    recalcBill();
                })
                .catch(err => {
                    console.error('Cart update failed:', err);
                    alert('Could not update your cart. Please check your connection and try again.');
                });
        });

        function recalcBill() {
            let itemTotal = 0;
            let totalQty = 0;

            document.querySelectorAll('.cart-item').forEach(row => {
                const price = parseFloat(row.dataset.price);
                const qty = parseInt(row.querySelector('.count').textContent, 10);
                itemTotal += price * qty;
                totalQty += qty;
            });

            window.itemTotal = itemTotal;

            const gst = itemTotal * 0.05;
            document.getElementById('bill-item-total').textContent = '₹' + Math.round(itemTotal);
            document.getElementById('bill-gst').textContent = '₹' + gst.toFixed(2);

            const badge = document.getElementById('nav-cart-badge');
            if (badge) badge.textContent = totalQty;

            if (window.activePromo) {
                applyPromo(true); // silently re-apply on top of new totals
            } else {
                const total = itemTotal + deliveryFee + platformFee + gst;
                document.getElementById('bill-grand-total').textContent = '₹' + total.toFixed(2);
                document.getElementById('sticky-grand-total').textContent = '₹' + total.toFixed(2);
            }
        }

        // ── Promo logic ──
        window.itemTotal = <%= itemTotal %>;

        function applyPromo(silent) {
            const input = document.getElementById('promo-input');
            const msg = document.getElementById('promo-msg');
            const code = silent ? window.activePromo : input.value.trim().toUpperCase();

            const discountRow = document.getElementById('bill-discount-row');
            const discountEl = document.getElementById('bill-discount');
            const grandEl = document.getElementById('bill-grand-total');
            const stickyEl = document.getElementById('sticky-grand-total');
            const deliveryEl = document.getElementById('bill-delivery');

            const gst = window.itemTotal * 0.05;
            let discount = 0;
            let currentDelivery = deliveryFee;

            if (code === 'CHATPATA60') {
                discount = Math.min(window.itemTotal * 0.6, 120);
                window.activePromo = 'CHATPATA60';
                if (!silent) { msg.className = 'promo-msg success'; msg.textContent = '🎉 CHATPATA60 applied! You save ₹' + discount.toFixed(0); }
            } else if (code === 'WELCOME') {
                currentDelivery = 0;
                window.activePromo = 'WELCOME';
                if (!silent) { msg.className = 'promo-msg success'; msg.textContent = '🎉 WELCOME applied! Free delivery on this order.'; }
            } else if (code && !silent) {
                msg.className = 'promo-msg error';
                msg.textContent = '❌ Invalid promo code. Please try again.';
                window.activePromo = null;
                discountRow.style.display = 'none';
                deliveryEl.textContent = '₹' + deliveryFee;
                deliveryEl.style.color = '';
                const total = window.itemTotal + deliveryFee + platformFee + gst;
                grandEl.textContent = '₹' + total.toFixed(2);
                if (stickyEl) stickyEl.textContent = '₹' + total.toFixed(2);
                return;
            } else if (!code) {
                window.activePromo = null;
                msg.style.display = 'none';
                return;
            }

            if (currentDelivery === 0) {
                deliveryEl.textContent = 'FREE';
                deliveryEl.style.color = 'var(--curry-green)';
                deliveryEl.style.fontWeight = '700';
            } else {
                deliveryEl.textContent = '₹' + currentDelivery;
                deliveryEl.style.color = '';
                deliveryEl.style.fontWeight = '';
            }

            if (discount > 0) {
                discountRow.style.display = 'flex';
                discountEl.textContent = '-₹' + discount.toFixed(0);
            } else {
                discountRow.style.display = 'none';
            }

            const total = window.itemTotal + currentDelivery + platformFee + gst - discount;
            grandEl.textContent = '₹' + total.toFixed(2);
            if (stickyEl) stickyEl.textContent = '₹' + total.toFixed(2);
        }
        
        document.addEventListener('click', (e) => {
            const accountSelector = document.getElementById('accountSelector');
            const accountDropdown = document.getElementById('accountDropdown');
            if (accountSelector && accountDropdown && !accountSelector.contains(e.target)) {
                accountDropdown.style.display = 'none';
            }
        });

        // Initial nav badge on page load
        const badge = document.getElementById('nav-cart-badge');
        if (badge) badge.textContent = '<%= totalQty %>';
    </script>

</body>
</html>
