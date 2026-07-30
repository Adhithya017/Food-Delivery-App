<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.tap.DAOImpl.OrderTableDAOImpl, com.tap.DAOImpl.OrderItemDAOImpl, com.tap.DAOImpl.MenuDAOImpl" %>
<%@ page import="com.tap.model.OrderTable, com.tap.model.OrderItem, com.tap.model.Menu" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chatpata - Order Confirmed</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Fraunces:opsz,wght@9..144,400..800&family=Inter:wght@300..700&display=swap" rel="stylesheet">
    <style>
        :root {
            --cream: #FFF6EA; --charcoal: #241C1A; --muted: #666666;
            --chili-red: #D6402F; --curry-green: #4B6C4B; --white: #FFFFFF;
            --border: #EAEAEA; --shadow-soft: 0 4px 24px rgba(36,28,26,0.08);
            --radius: 22px; --pill: 9999px;
        }
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: var(--cream); color: var(--charcoal); }
        h1,h2,h3,.brand-font { font-family: 'Fraunces', serif; }
        a { text-decoration: none; }

        .navbar {
            padding: 16px 5%; background: var(--white); box-shadow: var(--shadow-soft);
            display: flex; justify-content: space-between; align-items: center;
        }
        .logo { font-size: 24px; font-weight: 700; color: var(--chili-red); }

        .container { max-width: 640px; margin: 48px auto; padding: 0 24px 60px; }

        .success-card {
            background: var(--white); border-radius: var(--radius); box-shadow: var(--shadow-soft);
            padding: 48px 36px; text-align: center; margin-bottom: 24px;
        }
        .success-icon {
            width: 80px; height: 80px; border-radius: 50%; background: #ECFDF5;
            display: flex; align-items: center; justify-content: center; font-size: 40px;
            margin: 0 auto 20px;
        }
        .success-card h1 { font-size: 28px; margin-bottom: 8px; }
        .success-card p { color: var(--muted); font-size: 15px; margin-bottom: 4px; }
        .order-id { font-weight: 700; color: var(--chili-red); }

        .card { background: var(--white); border-radius: var(--radius); box-shadow: var(--shadow-soft); padding: 24px; margin-bottom: 20px; }
        .card h3 { font-size: 17px; margin-bottom: 16px; }

        .order-item-row {
            display: flex; justify-content: space-between; padding: 10px 0;
            border-bottom: 1px solid var(--border); font-size: 14.5px;
        }
        .order-item-row:last-child { border-bottom: none; }

        .status-badge {
            display: inline-block; background: var(--curry-green); color: var(--white);
            padding: 6px 16px; border-radius: var(--pill); font-weight: 700; font-size: 13px;
        }

        .total-row { display: flex; justify-content: space-between; font-weight: 800; font-size: 20px; margin-top: 12px; padding-top: 12px; border-top: 1px solid var(--border); }

        .home-btn {
            display: block; text-align: center; background: var(--chili-red); color: var(--white);
            padding: 14px; border-radius: var(--pill); font-weight: 700; margin-top: 8px;
        }
    </style>
</head>
<body>

    <nav class="navbar">
        <a href="restaurent" class="logo brand-font">🌶️ Chatpata</a>
    </nav>

    <div class="container">
        <%
            int orderId = -1;
            try {
                orderId = Integer.parseInt(request.getParameter("orderId"));
            } catch (Exception e) {
                orderId = -1;
            }

            OrderTable order = null;
            List<OrderItem> allItems = null;

            if (orderId != -1) {
                OrderTableDAOImpl orderTableDAOImpl = new OrderTableDAOImpl();
                order = orderTableDAOImpl.getOrder(orderId);

                OrderItemDAOImpl orderItemDAOImpl = new OrderItemDAOImpl();
                allItems = orderItemDAOImpl.getAllOrderItem();
            }
        %>

        <% if (order != null) { %>
        <div class="success-card">
            <div class="success-icon">✅</div>
            <h1 class="brand-font">Order Placed!</h1>
            <p>Your order <span class="order-id">#<%= order.getOrderId() %></span> has been confirmed.</p>
            <p>Expect delivery in 30-40 minutes.</p>
            <div style="margin-top:16px;"><span class="status-badge"><%= order.getStatus() %></span></div>
        </div>

        <div class="card">
            <h3 class="brand-font">Order Details</h3>
            <%
                MenuDAOImpl menuDAOImpl = new MenuDAOImpl();
                if (allItems != null) {
                    for (OrderItem oi : allItems) {
                        if (oi.getOrderId() == orderId) {
                            Menu m = menuDAOImpl.getMenu(oi.getMenuId());
                            String itemName = (m != null) ? m.getItemName() : "Item #" + oi.getMenuId();
            %>
            <div class="order-item-row">
                <span><%= oi.getQuantity() %>x <%= itemName %></span>
                <span>₹<%= String.format("%.0f", oi.getItemTotal()) %></span>
            </div>
            <%
                        }
                    }
                }
            %>
            <div class="total-row">
                <span>Total Paid</span>
                <span>₹<%= String.format("%.2f", order.getTotalAmount()) %></span>
            </div>
        </div>

        <div class="card">
            <h3 class="brand-font">Payment</h3>
            <p style="font-size:14.5px; color: var(--muted);"><%= order.getPaymentMethod() %></p>
        </div>

        <a href="restaurent" class="home-btn">Back to Home</a>

        <% } else { %>
        <div class="success-card">
            <h1 class="brand-font">Order not found</h1>
            <p>We couldn't find that order. If you just placed one, check your order history from your profile.</p>
            <a href="restaurent" class="home-btn">Back to Home</a>
        </div>
        <% } %>
    </div>

</body>
</html>
