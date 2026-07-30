<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.Restaurant, com.tap.model.Menu, com.tap.model.OrderTable, com.tap.model.OrderItem, com.tap.model.User" %>
<%@ page import="com.tap.DAOImpl.OrderItemDAOImpl, com.tap.DAOImpl.MenuDAOImpl, com.tap.DAOImpl.UserDAOImpl" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chatpata - Restaurant Dashboard</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Fraunces:opsz,wght@9..144,400..800&family=Inter:wght@300..700&display=swap" rel="stylesheet">
    <style>
        :root {
            --cream: #FFF6EA; --charcoal: #241C1A; --muted: #666666;
            --chili-red: #D6402F; --chili-hover: #b83425; --turmeric: #F2A93B;
            --curry-green: #4B6C4B; --white: #FFFFFF; --border: #EAEAEA;
            --shadow-soft: 0 4px 24px rgba(36,28,26,0.08); --radius: 22px; --pill: 9999px; --transition: all .2s ease;
        }
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: var(--cream); color: var(--charcoal); line-height: 1.5; }
        h1,h2,h3,.brand-font { font-family: 'Fraunces', serif; }
        a { text-decoration: none; color: inherit; }
        button, input, select, textarea { font-family: 'Inter', sans-serif; }

        .navbar {
            position: sticky; top: 0; z-index: 100; background: var(--white); box-shadow: var(--shadow-soft);
            padding: 16px 5%; display: flex; justify-content: space-between; align-items: center;
        }
        .logo { font-size: 22px; font-weight: 700; color: var(--chili-red); }
        .nav-right { display: flex; align-items: center; gap: 16px; font-size: 14px; font-weight: 600; }
        .nav-right a.logout { color: var(--chili-red); }

        .container { max-width: 1100px; margin: 0 auto; padding: 32px 5% 80px; }

        .rest-header {
            background: var(--white); border-radius: var(--radius); box-shadow: var(--shadow-soft);
            padding: 28px; margin-bottom: 28px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 16px;
        }
        .rest-header h1 { font-size: 26px; margin-bottom: 4px; }
        .rest-header .meta { color: var(--muted); font-size: 14px; }
        .badge { background: var(--curry-green); color: var(--white); padding: 4px 12px; border-radius: var(--pill); font-size: 12.5px; font-weight: 700; }

        .tabs { display: flex; gap: 8px; margin-bottom: 24px; }
        .tab-btn {
            padding: 10px 22px; border-radius: var(--pill); font-weight: 600; font-size: 14px;
            background: var(--white); border: 1px solid var(--border); cursor: pointer; transition: var(--transition);
        }
        .tab-btn.active { background: var(--chili-red); color: var(--white); border-color: var(--chili-red); }
        .tab-panel { display: none; }
        .tab-panel.active { display: block; }

        .card { background: var(--white); border-radius: var(--radius); box-shadow: var(--shadow-soft); padding: 24px; margin-bottom: 20px; }
        .card h3 { font-size: 17px; margin-bottom: 16px; }

        /* Menu management */
        .dish-row {
            display: flex; align-items: center; justify-content: space-between; gap: 12px;
            padding: 14px 0; border-bottom: 1px solid var(--border);
        }
        .dish-row:last-child { border-bottom: none; }
        .dish-name { font-weight: 600; font-size: 15px; }
        .dish-meta { font-size: 13px; color: var(--muted); }
        .dish-actions { display: flex; gap: 8px; align-items: center; }
        .small-btn {
            padding: 7px 14px; border-radius: var(--pill); font-size: 12.5px; font-weight: 700;
            cursor: pointer; border: 1px solid var(--border); background: var(--white); transition: var(--transition);
        }
        .small-btn.danger { color: var(--chili-red); border-color: var(--chili-red); }
        .small-btn.danger:hover { background: var(--chili-red); color: var(--white); }
        .small-btn.toggle-on { background: var(--curry-green); color: var(--white); border-color: var(--curry-green); }
        .small-btn.toggle-off { background: #f2f2f2; color: var(--muted); }

        .add-dish-form { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; margin-top: 16px; }
        .add-dish-form .full { grid-column: 1 / -1; }
        .add-dish-form input, .add-dish-form textarea {
            width: 100%; padding: 10px 14px; border: 1px solid var(--border); border-radius: 10px; font-size: 14px;
        }
        .add-dish-form button {
            grid-column: 1 / -1; background: var(--chili-red); color: var(--white); border: none;
            padding: 12px; border-radius: var(--pill); font-weight: 700; cursor: pointer;
        }

        /* Orders */
        .order-card { border: 1px solid var(--border); border-radius: 16px; padding: 18px; margin-bottom: 14px; }
        .order-top { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 10px; flex-wrap: wrap; gap: 8px; }
        .order-id { font-weight: 700; }
        .order-customer { font-size: 13px; color: var(--muted); }
        .status-pill {
            padding: 5px 14px; border-radius: var(--pill); font-size: 12px; font-weight: 700;
        }
        .status-Placed { background: #FDEDEB; color: var(--chili-red); }
        .status-Preparing { background: #FCE6BD; color: #8a5a00; }
        .status-Out-for-Delivery { background: #DDEBFF; color: #1a4f8a; }
        .status-Delivered { background: #ECFDF5; color: var(--curry-green); }

        .order-items { font-size: 13.5px; color: var(--charcoal); margin-bottom: 10px; }
        .order-items div { padding: 2px 0; }
        .order-total { font-weight: 700; font-size: 14.5px; margin-bottom: 10px; }
        .status-form { display: flex; gap: 8px; align-items: center; }
        .status-form select {
            padding: 8px 12px; border-radius: 10px; border: 1px solid var(--border); font-size: 13.5px;
        }
        .status-form button {
            background: var(--charcoal); color: var(--white); border: none; padding: 8px 18px;
            border-radius: var(--pill); font-size: 13px; font-weight: 700; cursor: pointer;
        }

        .empty-msg { color: var(--muted); font-size: 14px; padding: 20px 0; text-align: center; }
    </style>
</head>
<body>

    <%
        Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
        List<Menu> menuList = (List<Menu>) request.getAttribute("menuList");
        List<OrderTable> orderList = (List<OrderTable>) request.getAttribute("orderList");

        String ownerName = (String) session.getAttribute("userName");
    %>

    <nav class="navbar">
        <a href="restaurent" class="logo brand-font">🌶️ Chatpata</a>
        <div class="nav-right">
            <span>Hi, <%= ownerName %></span>
            <a href="logout" class="logout">Logout</a>
        </div>
    </nav>

    <div class="container">

        <div class="rest-header">
            <div>
                <h1 class="brand-font"><%= restaurant.getName() %></h1>
                <div class="meta"><%= restaurant.getCuisineType() %> &middot; <%= restaurant.getAddress() %> &middot; <%= restaurant.getDeliveryTime() %> min delivery</div>
            </div>
            <span class="badge"><%= restaurant.isActive() ? "Active" : "Inactive" %></span>
        </div>

        <div class="tabs">
            <button class="tab-btn active" data-tab="menuTab">Menu</button>
            <button class="tab-btn" data-tab="ordersTab">Orders (<%= orderList != null ? orderList.size() : 0 %>)</button>
            <button class="tab-btn" data-tab="infoTab">Restaurant Info</button>
        </div>

        <!-- MENU TAB -->
        <div class="tab-panel active" id="menuTab">
            <div class="card">
                <h3 class="brand-font">Your Dishes</h3>
                <% if (menuList != null && !menuList.isEmpty()) {
                    for (Menu m : menuList) {
                %>
                <div class="dish-row">
                    <div>
                        <div class="dish-name"><%= m.getItemName() %></div>
                        <div class="dish-meta">₹<%= m.getPrice() %> &middot; <%= m.getDescription() %></div>
                    </div>
                    <div class="dish-actions">
                        <form method="POST" action="ownerMenu" style="display:inline;">
                            <input type="hidden" name="action" value="toggleAvailability">
                            <input type="hidden" name="menuId" value="<%= m.getMenuId() %>">
                            <button type="submit" class="small-btn <%= m.isAvailable() ? "toggle-on" : "toggle-off" %>">
                                <%= m.isAvailable() ? "Available" : "Unavailable" %>
                            </button>
                        </form>
                        <form method="POST" action="ownerMenu" style="display:inline;" onsubmit="return confirm('Delete this dish?');">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="menuId" value="<%= m.getMenuId() %>">
                            <button type="submit" class="small-btn danger">Delete</button>
                        </form>
                    </div>
                </div>
                <% } } else { %>
                    <div class="empty-msg">No dishes yet. Add your first one below.</div>
                <% } %>

                <form class="add-dish-form" method="POST" action="ownerMenu">
                    <input type="hidden" name="action" value="add">
                    <input type="text" name="itemName" placeholder="Dish name" required>
                    <input type="number" name="price" step="0.01" placeholder="Price (₹)" required>
                    <input type="text" name="imagePath" placeholder="Image filename (e.g. dish.jpg)">
                    <textarea name="description" placeholder="Short description" class="full" rows="2"></textarea>
                    <button type="submit">+ Add Dish</button>
                </form>
            </div>
        </div>

        <!-- ORDERS TAB -->
        <div class="tab-panel" id="ordersTab">
            <div class="card">
                <h3 class="brand-font">Incoming Orders</h3>
                <%
                    if (orderList != null && !orderList.isEmpty()) {
                        OrderItemDAOImpl orderItemDAOImpl = new OrderItemDAOImpl();
                        MenuDAOImpl menuDAOImpl = new MenuDAOImpl();
                        UserDAOImpl userDAOImpl = new UserDAOImpl();
                        List<OrderItem> allItems = orderItemDAOImpl.getAllOrderItem();

                        for (OrderTable o : orderList) {
                            User customer = userDAOImpl.getUser(o.getUserId());
                            String statusClass = "status-" + o.getStatus().replace(" ", "-");
                %>
                <div class="order-card">
                    <div class="order-top">
                        <div>
                            <div class="order-id">Order #<%= o.getOrderId() %></div>
                            <div class="order-customer"><%= customer != null ? customer.getUserName() : "Customer" %> &middot; <%= o.getOrderDate() %></div>
                        </div>
                        <span class="status-pill <%= statusClass %>"><%= o.getStatus() %></span>
                    </div>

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

                    <div class="order-total">Total: ₹<%= String.format("%.2f", o.getTotalAmount()) %> &middot; <%= o.getPaymentMethod() %></div>

                    <form class="status-form" method="POST" action="orderStatus">
                        <input type="hidden" name="orderId" value="<%= o.getOrderId() %>">
                        <select name="newStatus">
                            <option value="Placed" <%= "Placed".equals(o.getStatus()) ? "selected" : "" %>>Placed</option>
                            <option value="Preparing" <%= "Preparing".equals(o.getStatus()) ? "selected" : "" %>>Preparing</option>
                            <option value="Out for Delivery" <%= "Out for Delivery".equals(o.getStatus()) ? "selected" : "" %>>Out for Delivery</option>
                            <option value="Delivered" <%= "Delivered".equals(o.getStatus()) ? "selected" : "" %>>Delivered</option>
                        </select>
                        <button type="submit">Update Status</button>
                    </form>
                </div>
                <% } } else { %>
                    <div class="empty-msg">No orders yet.</div>
                <% } %>
            </div>
        </div>

        <!-- RESTAURANT INFO TAB -->
        <div class="tab-panel" id="infoTab">
            <div class="card">
                <h3 class="brand-font">Edit Restaurant Info</h3>
                <form class="add-dish-form" method="POST" action="restaurantSetup">
                    <input type="text" name="name" value="<%= restaurant.getName() %>" placeholder="Restaurant name" required>
                    <input type="text" name="cuisineType" value="<%= restaurant.getCuisineType() %>" placeholder="Cuisine type" required>
                    <input type="number" name="deliveryTime" value="<%= restaurant.getDeliveryTime() %>" placeholder="Delivery time (min)" required>
                    <input type="text" name="address" value="<%= restaurant.getAddress() %>" placeholder="Address" required>
                    <input type="text" name="imagePath" value="<%= restaurant.getImagePath() %>" placeholder="Cover image filename" class="full">
                    <button type="submit">Save Changes</button>
                </form>
            </div>
        </div>

    </div>

    <script>
        document.querySelectorAll('.tab-btn').forEach(btn => {
            btn.addEventListener('click', () => {
                document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
                document.querySelectorAll('.tab-panel').forEach(p => p.classList.remove('active'));
                btn.classList.add('active');
                document.getElementById(btn.dataset.tab).classList.add('active');
            });
        });
    </script>

</body>
</html>
