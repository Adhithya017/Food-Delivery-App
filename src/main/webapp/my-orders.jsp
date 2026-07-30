<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.OrderTable, com.tap.model.OrderItem, com.tap.model.Menu, com.tap.model.Restaurant" %>
<%@ page import="com.tap.DAOImpl.OrderItemDAOImpl, com.tap.DAOImpl.MenuDAOImpl, com.tap.DAOImpl.RestaurantDAOImpl" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chatpata - My Orders</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Fraunces:opsz,wght@9..144,400..800&family=Inter:wght@300..700&display=swap" rel="stylesheet">
    <style>
        :root {
            --cream: #FFF6EA; --charcoal: #241C1A; --muted: #666666;
            --chili-red: #D6402F; --curry-green: #4B6C4B; --white: #FFFFFF;
            --border: #EAEAEA; --shadow-soft: 0 4px 24px rgba(36,28,26,0.08);
            --radius: 22px; --pill: 9999px; --transition: all .2s ease;
        }
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: var(--cream); color: var(--charcoal); line-height: 1.5; }
        h1,h2,h3,.brand-font { font-family: 'Fraunces', serif; }
        a { text-decoration: none; color: inherit; }

        .navbar {
            position: sticky; top: 0; z-index: 100; background: var(--white); box-shadow: var(--shadow-soft);
            padding: 16px 5%; display: flex; justify-content: space-between; align-items: center;
        }
        .logo { font-size: 22px; font-weight: 700; color: var(--chili-red); }
        .nav-right { display: flex; align-items: center; gap: 18px; font-size: 14px; font-weight: 600; }
        .nav-right a:hover { color: var(--chili-red); }

        .container { max-width: 800px; margin: 0 auto; padding: 32px 5% 60px; }
        .page-header h1 { font-size: 30px; margin-bottom: 4px; }
        .page-header p { color: var(--muted); font-size: 15px; margin-bottom: 28px; }

        .order-card {
            background: var(--white); border-radius: var(--radius); box-shadow: var(--shadow-soft);
            padding: 22px 24px; margin-bottom: 18px;
        }
        .order-top { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 6px; flex-wrap: wrap; gap: 8px; }
        .order-rest-name { font-size: 18px; font-weight: 700; }
        .order-meta { font-size: 13px; color: var(--muted); margin-bottom: 12px; }

        .status-pill { padding: 5px 14px; border-radius: var(--pill); font-size: 12px; font-weight: 700; white-space: nowrap; }
        .status-Placed { background: #FDEDEB; color: var(--chili-red); }
        .status-Preparing { background: #FCE6BD; color: #8a5a00; }
        .status-Out-for-Delivery { background: #DDEBFF; color: #1a4f8a; }
        .status-Delivered { background: #ECFDF5; color: var(--curry-green); }

        .order-items { font-size: 13.5px; padding: 10px 0; border-top: 1px dashed var(--border); border-bottom: 1px dashed var(--border); margin-bottom: 10px; }
        .order-items div { padding: 3px 0; }

        .order-bottom { display: flex; justify-content: space-between; align-items: center; }
        .order-total { font-weight: 800; font-size: 16px; }
        .order-payment { font-size: 13px; color: var(--muted); }

        .empty-state {
            background: var(--white); border-radius: var(--radius); box-shadow: var(--shadow-soft);
            padding: 60px 32px; text-align: center;
        }
        .empty-state .icon { font-size: 56px; margin-bottom: 12px; }
        .empty-state h2 { font-size: 22px; margin-bottom: 6px; }
        .empty-state p { color: var(--muted); margin-bottom: 20px; }
        .browse-btn {
            display: inline-block; background: var(--chili-red); color: var(--white);
            padding: 12px 28px; border-radius: var(--pill); font-weight: 700;
        }
    </style>
</head>
<body>

    <nav class="navbar">
        <a href="restaurent" class="logo brand-font">🌶️ Chatpata</a>
        <div class="nav-right">
            <a href="restaurent">Home</a>
            <a href="cart.jsp">Cart</a>
            <a href="logout" style="color: var(--chili-red);">Logout</a>
        </div>
    </nav>

    <div class="container">
        <div class="page-header">
            <h1 class="brand-font">My Orders</h1>
            <p>Your past orders, all in one place.</p>
        </div>

        <%
            List<OrderTable> orderList = (List<OrderTable>) request.getAttribute("orderList");

            if (orderList != null && !orderList.isEmpty()) {
                OrderItemDAOImpl orderItemDAOImpl = new OrderItemDAOImpl();
                MenuDAOImpl menuDAOImpl = new MenuDAOImpl();
                RestaurantDAOImpl restaurantDAOImpl = new RestaurantDAOImpl();
                List<OrderItem> allItems = orderItemDAOImpl.getAllOrderItem();

                for (OrderTable o : orderList) {
                    Restaurant restaurant = restaurantDAOImpl.getRestaurant(o.getRestaurantId());
                    String restaurantName = (restaurant != null) ? restaurant.getName() : "Restaurant";
                    String statusClass = "status-" + o.getStatus().replace(" ", "-");
        %>
        <div class="order-card">
            <div class="order-top">
                <div class="order-rest-name"><%= restaurantName %></div>
                <span class="status-pill <%= statusClass %>"><%= o.getStatus() %></span>
            </div>
            <div class="order-meta">Order #<%= o.getOrderId() %> &middot; <%= o.getOrderDate() %></div>

            <div class="order-items">
                <%
                    if (allItems != null) {
                        for (OrderItem oi : allItems) {
                            if (oi.getOrderId() == o.getOrderId()) {
                                Menu m = menuDAOImpl.getMenu(oi.getMenuId());
                                String itemName = (m != null) ? m.getItemName() : "Item #" + oi.getMenuId();
                %>
                <div><%= oi.getQuantity() %>x <%= itemName %></div>
                <% } } } %>
            </div>

            <div class="order-bottom">
                <span class="order-total">₹<%= String.format("%.2f", o.getTotalAmount()) %></span>
                <span class="order-payment"><%= o.getPaymentMethod() %></span>
            </div>
        </div>
        <% } } else { %>
        <div class="empty-state">
            <div class="icon">📦</div>
            <h2 class="brand-font">No orders yet</h2>
            <p>Once you place an order, it'll show up here.</p>
            <a href="restaurent" class="browse-btn">Browse Restaurants</a>
        </div>
        <% } %>
    </div>

</body>
</html>
