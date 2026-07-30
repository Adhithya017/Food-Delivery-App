<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Help & FAQ - Chatpata</title>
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

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--cream);
            color: var(--charcoal);
            line-height: 1.5;
        }

        h1, h2, h3, .brand-font { font-family: 'Fraunces', serif; }
        a { text-decoration: none; color: var(--chili-red); }

        .navbar {
            position: sticky; top: 0;
            background-color: rgba(255,255,255,0.95);
            backdrop-filter: blur(8px);
            padding: 16px 5%;
            box-shadow: var(--shadow-soft);
            display: flex; align-items: center; justify-content: space-between;
        }
        .logo { font-family: 'Fraunces', serif; font-weight: 700; font-size: 24px; color: var(--chili-red); }
        .back-link { font-weight: 600; font-size: 14.5px; color: var(--charcoal); }
        .back-link:hover { color: var(--chili-red); }

        .container { max-width: 760px; margin: 0 auto; padding: 60px 24px 100px; }

        .page-header { text-align: center; margin-bottom: 48px; }
        .page-header h1 { font-size: 2.4rem; margin-bottom: 10px; }
        .page-header p { color: #706764; font-size: 1.05rem; }

        .faq-item {
            background: var(--white);
            border-radius: var(--border-radius);
            box-shadow: var(--shadow-soft);
            margin-bottom: 16px;
            overflow: hidden;
        }

        .faq-question {
            padding: 20px 24px;
            font-weight: 600;
            font-size: 16px;
            cursor: pointer;
            display: flex;
            justify-content: space-between;
            align-items: center;
            transition: var(--transition);
        }

        .faq-question:hover { color: var(--chili-red); }

        .faq-question .chevron {
            transition: transform 0.25s ease;
            flex-shrink: 0;
            margin-left: 16px;
        }

        .faq-item.open .faq-question .chevron { transform: rotate(180deg); }

        .faq-answer {
            max-height: 0;
            overflow: hidden;
            transition: max-height 0.3s ease, padding 0.3s ease;
            padding: 0 24px;
            color: #554A47;
            font-size: 14.5px;
        }

        .faq-item.open .faq-answer {
            max-height: 300px;
            padding: 0 24px 20px;
        }

        .contact-card {
            margin-top: 48px;
            background: var(--charcoal);
            color: var(--white);
            border-radius: var(--border-radius);
            padding: 36px;
            text-align: center;
        }

        .contact-card h3 { font-size: 22px; margin-bottom: 8px; }
        .contact-card p { color: #C9BEB6; margin-bottom: 20px; font-size: 14.5px; }

        .contact-row {
            display: flex;
            justify-content: center;
            gap: 24px;
            flex-wrap: wrap;
        }

        .contact-row div {
            font-size: 14px;
        }

        .contact-row .label {
            color: #A69E9B;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            margin-bottom: 4px;
        }

        .contact-row a { color: var(--turmeric); font-weight: 600; }

        @media (max-width: 600px) {
            .navbar { padding: 14px 5%; }
            .page-header h1 { font-size: 1.9rem; }
        }
    </style>
</head>
<body>

    <nav class="navbar">
        <a href="restaurent" class="logo">🌶️ Chatpata</a>
        <a href="restaurent" class="back-link">&larr; Back to Home</a>
    </nav>

    <div class="container">
        <div class="page-header">
            <h1 class="brand-font">Help & FAQ</h1>
            <p>Answers to common questions about ordering, delivery, and your account.</p>
        </div>

        <div class="faq-item">
            <div class="faq-question">How do I place an order? <span class="chevron">▾</span></div>
            <div class="faq-answer">Browse restaurants on the home page, tap one to see its menu, add dishes to your cart, and check out when you're ready.</div>
        </div>

        <div class="faq-item">
            <div class="faq-question">How long does delivery usually take? <span class="chevron">▾</span></div>
            <div class="faq-answer">Delivery time varies by restaurant and is shown on each restaurant's card, typically between 20 and 45 minutes.</div>
        </div>

        <div class="faq-item">
            <div class="faq-question">Can I change my delivery address? <span class="chevron">▾</span></div>
            <div class="faq-answer">Yes, update the address saved on your account from your profile before placing an order.</div>
        </div>

        <div class="faq-item">
            <div class="faq-question">How do I become a restaurant partner? <span class="chevron">▾</span></div>
            <div class="faq-answer">Sign up through the registration page and select "Restaurant Owner" as your account type to get started.</div>
        </div>

        <div class="faq-item">
            <div class="faq-question">What payment methods are accepted? <span class="chevron">▾</span></div>
            <div class="faq-answer">Payment options will be shown at checkout once available for your order.</div>
        </div>

        <div class="contact-card">
            <h3 class="brand-font">Still need help?</h3>
            <p>Our support team is happy to assist with anything else.</p>
            <div class="contact-row">
                <div>
                    <div class="label">Email</div>
                    <a href="mailto:support@chatpata.example">support@chatpata.example</a>
                </div>
                <div>
                    <div class="label">Phone</div>
                    <a href="tel:+911234567890">+91 12345 67890</a>
                </div>
            </div>
        </div>
    </div>

    <script>
        document.querySelectorAll('.faq-question').forEach(question => {
            question.addEventListener('click', () => {
                const item = question.parentElement;
                const wasOpen = item.classList.contains('open');
                document.querySelectorAll('.faq-item').forEach(i => i.classList.remove('open'));
                if (!wasOpen) item.classList.add('open');
            });
        });
    </script>

</body>
</html>
