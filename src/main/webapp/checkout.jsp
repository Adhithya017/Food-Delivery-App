<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, java.util.Map" %>
<%@ page import="com.tap.model.Menu" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chatpata - Checkout</title>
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

        h1,h2,h3,.brand-font { font-family: 'Fraunces', serif; }
        a { text-decoration: none; color: inherit; }
        button, input { font-family: 'Inter', sans-serif; border: none; background: none; outline: none; }
        button { cursor: pointer; }

        .navbar {
            position: sticky; top: 0; z-index: 100;
            background: var(--white);
            box-shadow: var(--shadow-soft);
            padding: 16px 5%;
            display: flex; justify-content: space-between; align-items: center;
        }
        .logo { font-size: 24px; font-weight: 700; color: var(--chili-red); }
        .nav-right { display: flex; align-items: center; gap: 16px; font-size: 14px; font-weight: 600; }

        .page-container { max-width: 900px; margin: 0 auto; padding: 32px 5%; display: flex; flex-direction: column; gap: 24px; }
        .page-header h1 { font-size: 32px; margin-bottom: 4px; }
        .page-header .sub { color: var(--muted); font-size: 15px; }

        .card { background: var(--white); border-radius: var(--radius); padding: 24px; box-shadow: var(--shadow-soft); }
        .card h3 { font-size: 17px; margin-bottom: 16px; }

        .error-banner {
            background: #FDEDEB; color: var(--chili-red); border: 1px solid #F5C6C0;
            border-radius: 12px; padding: 12px 18px; font-size: 14px; font-weight: 500;
        }

        .order-item-row {
            display: flex; justify-content: space-between; align-items: center;
            padding: 10px 0; border-bottom: 1px solid var(--border); font-size: 14.5px;
        }
        .order-item-row:last-child { border-bottom: none; }
        .order-item-row .qty { color: var(--muted); margin-right: 8px; }

        .address-row { display: flex; align-items: flex-start; gap: 12px; font-size: 14.5px; }
        .address-row .icon { font-size: 22px; }
        .address-row .addr-label { font-weight: 600; margin-bottom: 2px; }
        .address-row .addr-text { color: var(--muted); }

        .payment-options { display: flex; flex-direction: column; gap: 12px; }
        .payment-option { position: relative; }
        .payment-option input[type="radio"] { position: absolute; opacity: 0; }
        .payment-option label {
            display: flex; align-items: center; gap: 12px;
            padding: 14px 16px; border: 2px solid var(--border); border-radius: 14px;
            cursor: pointer; font-weight: 600; font-size: 14.5px; transition: var(--transition);
        }
        .payment-option label .emoji { font-size: 20px; }
        .payment-option input[type="radio"]:checked + label {
            border-color: var(--chili-red); background: #FDEDEB; color: var(--chili-red);
        }

        .promo-row { display: flex; gap: 8px; }
        .promo-input {
            flex: 1; padding: 12px 20px; border: 2px solid var(--border); border-radius: var(--pill);
            background: var(--cream); font-size: 14px;
        }
        .promo-input:focus { border-color: var(--chili-red); background: var(--white); }
        .pill-btn { border-radius: var(--pill); padding: 10px 24px; font-weight: 600; }
        .pill-btn.filled { background: var(--chili-red); color: var(--white); }
        .pill-btn.filled:hover { background: var(--chili-hover); }
        .promo-msg {
            margin-top: 10px; font-size: 13.5px; font-weight: 500; padding: 8px 14px;
            border-radius: 10px; display: none;
        }
        .promo-msg.success { display: block; background: #ECFDF5; color: var(--curry-green); }
        .promo-msg.error { display: block; background: #FFF0EE; color: var(--chili-red); }

        .bill-row { display: flex; justify-content: space-between; margin-bottom: 10px; font-size: 15px; }
        .bill-row.discount { color: var(--curry-green); font-weight: 500; }
        .bill-divider { height: 1px; background: var(--border); margin: 16px 0; }
        .bill-total { display: flex; justify-content: space-between; font-weight: 800; font-size: 20px; }

        .sticky-bar {
            position: fixed; bottom: 0; left: 0; width: 100%;
            background: var(--white); box-shadow: 0 -6px 24px rgba(0,0,0,0.06);
            padding: 16px 5%; display: flex; justify-content: space-between; align-items: center;
            z-index: 90;
        }
        .sticky-label { font-size: 12px; color: var(--muted); }
        .sticky-amount { font-size: 24px; font-weight: 800; }
        .btn-place-order {
            padding: 14px 36px; border-radius: var(--pill);
            background: var(--chili-red); color: var(--white);
            font-weight: 700; font-size: 16px; transition: var(--transition);
        }
        .btn-place-order:hover { background: var(--chili-hover); transform: translateY(-2px); }
    </style>
</head>
<body>

    <nav class="navbar">
        <a href="restaurent" class="logo brand-font">🌶️ Chatpata</a>
        <div class="nav-right">
            <a href="cart.jsp" style="color: var(--muted);">&larr; Back to cart</a>
        </div>
    </nav>

    <%
        List<Menu> cartList = (List<Menu>) session.getAttribute("cartItems");
        Map<Integer, Integer> quantityMap = (Map<Integer, Integer>) session.getAttribute("cartQuantities");

        double itemTotal = 0;
        if (cartList != null && quantityMap != null) {
            for (Menu m : cartList) {
                int qty = quantityMap.getOrDefault(m.getMenuId(), 1);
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

        String errorMessage = (String) request.getAttribute("errorMessage");
    %>

    <div class="page-container">
        <div class="page-header">
            <h1 class="brand-font">Checkout</h1>
            <p class="sub">Review your order and confirm.</p>
        </div>

        <% if (errorMessage != null) { %>
            <div class="error-banner"><%= errorMessage %></div>
        <% } %>

        <form method="POST" action="checkout" id="checkoutForm">

            <div class="card">
                <h3 class="brand-font">Order Summary</h3>
                <% if (cartList != null) {
                    for (Menu item : cartList) {
                        int qty = quantityMap.getOrDefault(item.getMenuId(), 1);
                        double lineTotal = item.getPrice() * qty;
                %>
                <div class="order-item-row">
                    <span><span class="qty"><%= qty %>x</span><%= item.getItemName() %></span>
                    <span>₹<%= String.format("%.0f", lineTotal) %></span>
                </div>
                <% } } %>
            </div>

           <div class="card" style="margin-top:24px;">
    <h3 class="brand-font">Delivery Address</h3>
    <div class="address-row">
        <span class="icon">🏠</span>
        <div>
            <div class="addr-label">Deliver to</div>
            <div class="addr-text"><%= deliveryAddress %></div>
        </div>
    </div>
    <a href="cart.jsp" style="display:inline-block; margin-top:10px; color:var(--chili-red); font-weight:600; font-size:13.5px;">Change address in cart &rarr;</a>
</div>

            <div class="card" style="margin-top:24px;">
                <h3 class="brand-font">Payment Method</h3>
                <div class="payment-options">
                    <div class="payment-option">
                        <input type="radio" id="payCod" name="paymentMethod" value="Cash on Delivery" checked>
                        <label for="payCod"><span class="emoji">💵</span> Cash on Delivery</label>
                    </div>
                    <div class="payment-option">
                        <input type="radio" id="payUpi" name="paymentMethod" value="UPI">
                        <label for="payUpi"><span class="emoji">📱</span> UPI</label>
                    </div>
                    <div class="payment-option">
                        <input type="radio" id="payCard" name="paymentMethod" value="Card">
                        <label for="payCard"><span class="emoji">💳</span> Credit / Debit Card</label>
                    </div>
                </div>
            </div>

            <div class="card" style="margin-top:24px;">
                <h3 class="brand-font">Promo Code</h3>
                <div class="promo-row">
                    <input type="text" id="promo-input" name="promoCode" class="promo-input" placeholder="Enter promo code (optional)">
                    <button type="button" class="pill-btn filled" onclick="previewPromo()">Apply</button>
                </div>
                <div class="promo-msg" id="promo-msg"></div>
            </div>

            <div class="card" style="margin-top:24px;">
                <h3 class="brand-font">Bill Details</h3>
                <div class="bill-row"><span>Item Total</span><span id="bill-item-total">₹<%= String.format("%.0f", itemTotal) %></span></div>
                <div class="bill-row"><span>Delivery Fee</span><span id="bill-delivery">₹<%= String.format("%.0f", deliveryFee) %></span></div>
                <div class="bill-row"><span>Platform Fee</span><span>₹<%= String.format("%.0f", platformFee) %></span></div>
                <div class="bill-row"><span>GST (5%)</span><span id="bill-gst">₹<%= String.format("%.2f", gst) %></span></div>
                <div class="bill-row discount" id="bill-discount-row" style="display:none;"><span>Discount</span><span id="bill-discount">-₹0</span></div>
                <div class="bill-divider"></div>
                <div class="bill-total brand-font"><span>To Pay</span><span id="bill-grand-total">₹<%= String.format("%.2f", grandTotal) %></span></div>
            </div>

            <!-- Sticky bar -->
            <div class="sticky-bar">
                <div>
                    <div class="sticky-label">To Pay</div>
                    <div class="sticky-amount brand-font" id="sticky-grand-total">₹<%= String.format("%.2f", grandTotal) %></div>
                </div>
                <button type="submit" class="btn-place-order">Place Order →</button>
            </div>

        </form>
    </div>

    <script>
        const itemTotal = <%= itemTotal %>;
        const deliveryFee = 40;
        const platformFee = 6;

        function previewPromo() {
            const input = document.getElementById('promo-input');
            const msg = document.getElementById('promo-msg');
            const code = input.value.trim().toUpperCase();

            const discountRow = document.getElementById('bill-discount-row');
            const discountEl = document.getElementById('bill-discount');
            const grandEl = document.getElementById('bill-grand-total');
            const stickyEl = document.getElementById('sticky-grand-total');
            const deliveryEl = document.getElementById('bill-delivery');
            const gst = itemTotal * 0.05;

            let discount = 0;
            let currentDelivery = deliveryFee;

            if (code === 'CHATPATA60') {
                discount = Math.min(itemTotal * 0.6, 120);
                msg.className = 'promo-msg success';
                msg.textContent = '🎉 CHATPATA60 applied! You save ₹' + discount.toFixed(0);
            } else if (code === 'WELCOME') {
                currentDelivery = 0;
                msg.className = 'promo-msg success';
                msg.textContent = '🎉 WELCOME applied! Free delivery on this order.';
            } else if (code) {
                msg.className = 'promo-msg error';
                msg.textContent = '❌ Invalid promo code.';
                discountRow.style.display = 'none';
                deliveryEl.textContent = '₹' + deliveryFee;
                const total = itemTotal + deliveryFee + platformFee + gst;
                grandEl.textContent = '₹' + total.toFixed(2);
                stickyEl.textContent = '₹' + total.toFixed(2);
                return;
            } else {
                msg.style.display = 'none';
                discountRow.style.display = 'none';
                deliveryEl.textContent = '₹' + deliveryFee;
                const total = itemTotal + deliveryFee + platformFee + gst;
                grandEl.textContent = '₹' + total.toFixed(2);
                stickyEl.textContent = '₹' + total.toFixed(2);
                return;
            }

            deliveryEl.textContent = currentDelivery === 0 ? 'FREE' : '₹' + currentDelivery;

            if (discount > 0) {
                discountRow.style.display = 'flex';
                discountEl.textContent = '-₹' + discount.toFixed(0);
            } else {
                discountRow.style.display = 'none';
            }

            const total = itemTotal + currentDelivery + platformFee + gst - discount;
            grandEl.textContent = '₹' + total.toFixed(2);
            stickyEl.textContent = '₹' + total.toFixed(2);
        }
    </script>

</body>
</html>
