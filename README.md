# 🍔 Food Delivery App (Foodie)

A full-featured **food delivery web application** built with Java Servlets, JSP, and MySQL.
Users can browse restaurants, view menus, add items to cart, place orders, and track them — while restaurant owners can manage their menus via a dedicated dashboard.

---

## 🚀 Tech Stack

| Layer | Technology |
|---|---|
| Frontend | JSP, HTML5, CSS3, JavaScript |
| Backend | Java Servlets (Jakarta EE) |
| Database | MySQL 8+ |
| Driver | MySQL Connector/J 9.2 |
| Password Hashing | jBCrypt 0.4 |
| Server | Apache Tomcat 9+ |

---

## ✨ Features

- 🔐 User registration & login (BCrypt password hashing)
- 🍽️ Browse restaurants and menus
- 🛒 Cart management — add, update, remove items
- 📦 Place orders & view order history
- 👤 User profile management
- 🧾 Order confirmation & checkout
- 🏪 Owner dashboard — manage restaurant & menu
- 🔑 Forgot password flow

---

## 🛠️ Local Setup

### Prerequisites
- Java 11+
- Apache Tomcat 9+
- MySQL 8+
- Eclipse IDE (or any IDE with Tomcat integration)

### Steps

1. **Clone the repository**
   ```bash
   git clone https://github.com/Adhithya017/Food-Delivery-App.git
   cd Food-Delivery-App
   ```

2. **Set up the database**
   - Create a MySQL database named `tap_foods`
   - Import the SQL schema (if provided) or let the app create tables on first run

3. **Configure credentials**
   ```bash
   cp db.properties.example src/main/resources/db.properties
   ```
   Then open `src/main/resources/db.properties` and update:
   ```properties
   DB_URL=jdbc:mysql://localhost:3306/tap_foods
   DB_USERNAME=your_mysql_username
   DB_PASSWORD=your_mysql_password
   ```

4. **Deploy to Tomcat**
   - Import the project into Eclipse as a **Dynamic Web Project**
   - Add Apache Tomcat server
   - Run on Server (`Ctrl+F11`)

5. **Open in browser**
   ```
   http://localhost:8080/Foodie/
   ```

---

## 📁 Project Structure

```
Foodie/
├── src/
│   └── main/
│       ├── java/com/tap/
│       │   ├── DAO/          # Data Access Object interfaces
│       │   ├── DAOImpl/      # DAO implementations (JDBC)
│       │   ├── model/        # Java model/entity classes
│       │   └── utility/      # DBConnection & helpers
│       ├── resources/
│       │   └── db.properties # ⚠️ NOT in git — create from db.properties.example
│       └── webapp/
│           ├── *.jsp         # All JSP pages
│           ├── *.html        # Static HTML pages
│           ├── images/       # Image assets
│           └── WEB-INF/
│               ├── web.xml   # Servlet configuration
│               └── lib/      # Required JARs (MySQL, jBCrypt)
├── db.properties.example     # Copy this → src/main/resources/db.properties
└── README.md
```

---

## 🔒 Security Notes

- MySQL passwords are stored in `db.properties` which is **git-ignored**
- User passwords are hashed with **BCrypt** before storing in the database
- Never commit `db.properties` — use `db.properties.example` as a template

---

## 📌 Pages

| Page | Description |
|---|---|
| `login.jsp` | User login |
| `register.jsp` | New user registration |
| `restaurent.jsp` | Browse restaurants |
| `menu.jsp` | View restaurant menu |
| `cart.jsp` | Shopping cart |
| `checkout.jsp` | Checkout & payment |
| `order-confirmation.jsp` | Order placed confirmation |
| `my-orders.jsp` | View past orders |
| `profile.jsp` | User profile |
| `owner-dashboard.jsp` | Restaurant owner panel |
| `forgot-password.jsp` | Password reset |

---

## 👨‍💻 Author

**Adhithya017** — [GitHub](https://github.com/Adhithya017)

---

## 📜 License

This project is for educational purposes.
