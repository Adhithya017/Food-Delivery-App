<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chatpata - Set Up Your Restaurant</title>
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
        h1,h2,.brand-font { font-family: 'Fraunces', serif; }
        .setup-card {
            background: var(--white); border-radius: var(--radius); box-shadow: var(--shadow-soft);
            padding: 44px 40px; width: 100%; max-width: 520px;
        }
        .logo { font-size: 26px; font-weight: 700; color: var(--chili-red); text-align: center; display: block; margin-bottom: 16px; }
        .setup-card h1 { font-size: 26px; text-align: center; margin-bottom: 6px; }
        .setup-card p.sub { text-align: center; color: #706764; font-size: 14.5px; margin-bottom: 28px; }
        .form-group { margin-bottom: 18px; }
        .form-group label { display: block; font-size: 13.5px; font-weight: 600; margin-bottom: 6px; }
        .form-group input, .form-group select {
            width: 100%; padding: 12px 16px; border: 1px solid var(--border); border-radius: 12px;
            font-family: inherit; font-size: 14.5px; background: #FAF7F3;
        }
        .form-group input:focus, .form-group select:focus {
            outline: none; border-color: var(--chili-red); background: var(--white);
            box-shadow: 0 0 0 4px rgba(214,64,47,0.1);
        }
        .form-row { display: flex; gap: 14px; }
        .form-row .form-group { flex: 1; }
        .submit-btn {
            width: 100%; background: var(--chili-red); color: var(--white); border: none;
            border-radius: var(--pill); padding: 14px; font-size: 15.5px; font-weight: 700;
            cursor: pointer; margin-top: 6px;
        }
        .submit-btn:hover { background: #be3526; }
    </style>
</head>
<body>
    <div class="setup-card">
        <a href="restaurent" class="logo">🌶️ Chatpata</a>
        <h1 class="brand-font">Welcome! Let's set up your restaurant</h1>
        <p class="sub">This is a one-time setup. You can edit these details later from your dashboard.</p>

        <form action="restaurantSetup" method="post">
            <div class="form-group">
                <label for="name">Restaurant Name</label>
                <input type="text" id="name" name="name" placeholder="e.g. Spice Garden" required>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="cuisineType">Cuisine Type</label>
                    <input type="text" id="cuisineType" name="cuisineType" placeholder="e.g. North Indian" required>
                </div>
                <div class="form-group">
                    <label for="deliveryTime">Avg. Delivery Time (min)</label>
                    <input type="number" id="deliveryTime" name="deliveryTime" placeholder="30" min="10" max="90" required>
                </div>
            </div>

            <div class="form-group">
                <label for="address">Address</label>
                <input type="text" id="address" name="address" placeholder="Area, City" required>
            </div>

            <div class="form-group">
                <label for="imagePath">Cover Image Filename</label>
                <input type="text" id="imagePath" name="imagePath" placeholder="e.g. myrestaurant.jpg">
            </div>

            <button type="submit" class="submit-btn">Create My Restaurant</button>
        </form>
    </div>
</body>
</html>
