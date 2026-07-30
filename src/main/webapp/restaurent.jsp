<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tap.model.Restaurant"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Chatpata - Craving something chatpata?</title>
<!-- Google Fonts -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link
	href="https://fonts.googleapis.com/css2?family=Fraunces:opsz,wght@9..144,400;9..144,600;9..144,700;9..144,800&family=Inter:wght@300;400;500;600;700&display=swap"
	rel="stylesheet">
<style>
/* CSS Variables for Design System */
:root {
	--cream: #FFF6EA;
	--charcoal: #241C1A;
	--red: #D6402F;
	--yellow: #F2A93B;
	--green: #4B6C4B;
	--white: #FFFFFF;
	--font-heading: 'Fraunces', serif;
	--font-body: 'Inter', sans-serif;
	--radius-card: 22px;
	--radius-pill: 999px;
	--shadow-soft: 0 4px 24px rgba(36, 28, 26, 0.08);
	--shadow-hover: 0 12px 32px rgba(36, 28, 26, 0.12);
	--transition: all 0.3s ease;
}

/* Reset & Base Styles */
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: var(--font-body);
	color: var(--charcoal);
	background-color: var(--white);
	/* Main background is white, sections might be cream */
	line-height: 1.5;
	overflow-x: hidden;
}

h1, h2, h3, h4, h5, h6 {
	font-family: var(--font-heading);
	font-weight: 700;
}

a {
	text-decoration: none;
	color: inherit;
	transition: var(--transition);
}

button {
	font-family: var(--font-body);
	border: none;
	cursor: pointer;
	transition: var(--transition);
}

button:focus-visible, a:focus-visible, input:focus-visible {
	outline: 2px solid var(--red);
	outline-offset: 2px;
}

img {
	max-width: 100%;
	display: block;
	object-fit: cover;
}

/* Utility Classes */
.container {
	max-width: 1280px;
	margin: 0 auto;
	padding: 0 24px;
}

.pill-btn {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	padding: 10px 24px;
	border-radius: var(--radius-pill);
	font-weight: 600;
	font-size: 1rem;
}

.pill-btn.primary {
	background-color: var(--red);
	color: var(--white);
}

.pill-btn.primary:hover {
	background-color: #be3526;
	transform: translateY(-2px);
}

.pill-btn.outline {
	border: 2px solid var(--red);
	color: var(--red);
	background: transparent;
}

.pill-btn.outline:hover {
	background-color: var(--red);
	color: var(--white);
}

/* 1. NAVBAR */
.navbar {
	position: sticky;
	top: 0;
	background-color: rgba(255, 255, 255, 0.95);
	backdrop-filter: blur(8px);
	z-index: 1000;
	padding: 16px 0;
	box-shadow: 0 2px 12px rgba(36, 28, 26, 0.04);
}

.navbar .container {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 24px;
}

.nav-left {
	display: flex;
	align-items: center;
	gap: 24px;
}

.nav-logo {
	font-family: var(--font-heading);
	font-weight: 800;
	font-size: 1.75rem;
	color: var(--red);
	display: flex;
	align-items: center;
	gap: 8px;
}

.nav-location {
	display: flex;
	align-items: center;
	gap: 6px;
	font-size: 0.95rem;
	font-weight: 500;
	color: var(--charcoal);
	cursor: pointer;
}

.nav-location:hover {
	color: var(--red);
}

.nav-search {
	flex-grow: 1;
	max-width: 400px;
	position: relative;
}

.nav-search input {
	width: 100%;
	padding: 12px 24px 12px 48px;
	border-radius: var(--radius-pill);
	border: 1px solid #E5E0DA;
	background-color: #F8F6F3;
	font-family: var(--font-body);
	font-size: 0.95rem;
	transition: var(--transition);
}

.nav-search input:focus {
	background-color: var(--white);
	border-color: var(--red);
	box-shadow: 0 0 0 4px rgba(214, 64, 47, 0.1);
}

.nav-search svg {
	position: absolute;
	left: 18px;
	top: 50%;
	transform: translateY(-50%);
	width: 18px;
	height: 18px;
	fill: #8A817C;
}

.nav-right {
	display: flex;
	align-items: center;
	gap: 24px;
}

.nav-links {
	display: flex;
	gap: 24px;
	font-weight: 500;
}

.nav-links a.active {
	color: var(--red);
	font-weight: 600;
}

.nav-links a:hover:not(.active) {
	color: var(--red);
}

.cart-btn {
	position: relative;
	background: none;
	display: flex;
	align-items: center;
	justify-content: center;
	width: 44px;
	height: 44px;
	border-radius: 50%;
}

.cart-btn:hover {
	background-color: var(--cream);
}

.cart-btn svg {
	width: 24px;
	height: 24px;
	stroke: var(--charcoal);
	stroke-width: 2;
	fill: none;
}

.cart-badge {
	position: absolute;
	top: 4px;
	right: 2px;
	background-color: var(--red);
	color: var(--white);
	font-size: 0.75rem;
	font-weight: 700;
	width: 18px;
	height: 18px;
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
}

/* Responsive Navbar */
@media ( max-width : 1024px) {
	.nav-location {
		display: none;
	}
}

@media ( max-width : 768px) {
	.nav-search, .nav-links, .nav-signin {
		display: none;
	}
	.navbar .container {
		justify-content: space-between;
	}
}

/* 2. HERO SECTION */
.hero {
	background: linear-gradient(135deg, var(--cream) 0%, #FFF0D9 100%);
	padding: 80px 0;
	position: relative;
	overflow: hidden;
}

.hero-content {
	position: relative;
	z-index: 2;
	max-width: 700px;
	margin: 0 auto;
	text-align: center;
}

.hero-title {
	font-size: 4rem;
	line-height: 1.1;
	margin-bottom: 24px;
	color: var(--charcoal);
}

.hero-title span {
	color: var(--red);
}

.hero-subtitle {
	font-size: 1.25rem;
	color: #554A47;
	margin-bottom: 40px;
	font-weight: 400;
}

.hero-search-wrapper {
	position: relative;
	max-width: 600px;
	margin: 0 auto;
	display: flex;
	background: var(--white);
	padding: 8px;
	border-radius: var(--radius-pill);
	box-shadow: var(--shadow-soft);
	transition: var(--transition);
}

.hero-search-wrapper:focus-within {
	box-shadow: var(--shadow-hover);
}

.hero-search-wrapper input {
	flex-grow: 1;
	border: none;
	padding: 16px 24px;
	font-size: 1.1rem;
	font-family: var(--font-body);
	border-radius: var(--radius-pill);
	outline: none;
}

.hero-search-wrapper .pill-btn {
	padding: 12px 32px;
	font-size: 1.1rem;
	background-color: var(--yellow);
	color: var(--charcoal);
}

.hero-search-wrapper .pill-btn:hover {
	background-color: #e59d30;
}

.hero-image {
	position: absolute;
	right: 5%;
	top: 50%;
	transform: translateY(-50%);
	width: 350px;
	height: 350px;
	border-radius: 50%;
	box-shadow: 0 24px 48px rgba(36, 28, 26, 0.15);
	border: 12px solid rgba(255, 255, 255, 0.5);
	z-index: 1;
	animation: float 6s ease-in-out infinite;
}

@
keyframes float { 0% {
	transform: translateY(-50%) translateY(0);
}

50
%
{
transform
:
translateY(
-50%
)
translateY(
-20px
);
}
100
%
{
transform
:
translateY(
-50%
)
translateY(
0
);
}
}
@media ( max-width : 1200px) {
	.hero-image {
		opacity: 0.3;
		right: -100px;
	}
	.hero-content {
		max-width: 800px;
	}
}

@media ( max-width : 768px) {
	.hero {
		padding: 60px 0;
	}
	.hero-title {
		font-size: 2.75rem;
	}
	.hero-search-wrapper {
		flex-direction: column;
		padding: 16px;
		border-radius: var(--radius-card);
	}
	.hero-search-wrapper input {
		padding: 12px 16px;
		border-radius: 12px;
		background: #F8F6F3;
		margin-bottom: 12px;
	}
	.hero-search-wrapper .pill-btn {
		width: 100%;
		border-radius: 12px;
	}
}

/* SECTION COMMON */
.section {
	padding: 80px 0;
}

.section-header {
	margin-bottom: 32px;
	display: flex;
	justify-content: space-between;
	align-items: flex-end;
}

.section-title {
	font-size: 2.25rem;
}

/* 3. CUISINE CATEGORY SELECTOR */
.categories-scroll {
	display: flex;
	gap: 32px;
	overflow-x: auto;
	padding-bottom: 24px;
	scrollbar-width: none; /* Firefox */
}

.categories-scroll::-webkit-scrollbar {
	display: none; /* Chrome */
}

.category-item {
	display: flex;
	flex-direction: column;
	align-items: center;
	gap: 12px;
	min-width: 100px;
	cursor: pointer;
}

.category-img {
	width: 100px;
	height: 100px;
	border-radius: 50%;
	overflow: hidden;
	box-shadow: 0 8px 16px rgba(36, 28, 26, 0.06);
	transition: var(--transition);
}

.category-img img {
	width: 100%;
	height: 100%;
	transition: var(--transition);
}

.category-item:hover .category-img {
	box-shadow: 0 12px 24px rgba(36, 28, 26, 0.12);
	transform: translateY(-4px);
}

.category-item:hover .category-img img {
	transform: scale(1.1);
}

.category-label {
	font-weight: 600;
	font-size: 1rem;
	color: var(--charcoal);
}

/* 4. OFFERS BANNER */
.offers-scroll {
	display: flex;
	gap: 24px;
	overflow-x: auto;
	padding: 10px 0 24px 0;
	scrollbar-width: none;
}

.offers-scroll::-webkit-scrollbar {
	display: none;
}

.offer-card {
	flex: 0 0 350px;
	padding: 32px 24px;
	border-radius: var(--radius-card);
	color: var(--white);
	box-shadow: var(--shadow-soft);
	position: relative;
	overflow: hidden;
	display: flex;
	flex-direction: column;
	justify-content: center;
}

.offer-card::after {
	content: '';
	position: absolute;
	right: -20px;
	bottom: -20px;
	width: 120px;
	height: 120px;
	background: rgba(255, 255, 255, 0.15);
	border-radius: 50%;
}

.offer-card.red {
	background: linear-gradient(135deg, var(--red) 0%, #B83021 100%);
}

.offer-card.yellow {
	background: linear-gradient(135deg, var(--yellow) 0%, #D99026 100%);
	color: var(--charcoal);
}

.offer-card.green {
	background: linear-gradient(135deg, var(--green) 0%, #355035 100%);
}

.offer-text {
	font-family: var(--font-heading);
	font-size: 1.5rem;
	font-weight: 700;
	margin-bottom: 8px;
	line-height: 1.2;
	position: relative;
	z-index: 2;
}

.offer-terms {
	font-size: 0.85rem;
	opacity: 0.9;
	font-weight: 500;
	position: relative;
	z-index: 2;
}

/* 5. RESTAURANT GRID */
.restaurant-grid {
	display: grid;
	grid-template-columns: repeat(4, 1fr);
	gap: 24px;
}

@media ( max-width : 1024px) {
	.restaurant-grid {
		grid-template-columns: repeat(3, 1fr);
	}
}

@media ( max-width : 768px) {
	.restaurant-grid {
		grid-template-columns: repeat(2, 1fr);
	}
}

@media ( max-width : 480px) {
	.restaurant-grid {
		grid-template-columns: 1fr;
	}
}

.restaurant-card {
	background: var(--white);
	border-radius: var(--radius-card);
	box-shadow: var(--shadow-soft);
	overflow: hidden;
	transition: var(--transition);
	display: flex;
	flex-direction: column;
	border: 1px solid rgba(0, 0, 0, 0.04);
}

.restaurant-card:hover {
	transform: translateY(-8px);
	box-shadow: var(--shadow-hover);
}

.rest-img-wrapper {
	position: relative;
	width: 100%;
	aspect-ratio: 16/10;
	overflow: hidden;
}

.rest-img {
	width: 100%;
	height: 100%;
	object-fit: cover;
	transition: var(--transition);
}

.restaurant-card:hover .rest-img {
	transform: scale(1.05);
}

.rest-img-overlay {
	position: absolute;
	bottom: 0;
	left: 0;
	width: 100%;
	height: 60%;
	background: linear-gradient(to top, rgba(0, 0, 0, 0.8) 0%, transparent
		100%);
	z-index: 1;
}

.rest-badges {
	position: absolute;
	top: 12px;
	left: 12px;
	right: 12px;
	display: flex;
	justify-content: space-between;
	z-index: 2;
}

.badge {
	background: var(--white);
	color: var(--charcoal);
	padding: 4px 10px;
	border-radius: var(--radius-pill);
	font-size: 0.75rem;
	font-weight: 700;
	box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.badge.discount {
	background: var(--red);
	color: var(--white);
}

.rest-info {
	padding: 16px;
	display: flex;
	flex-direction: column;
	flex-grow: 1;
}

.rest-header {
	display: flex;
	justify-content: space-between;
	align-items: flex-start;
	margin-bottom: 6px;
}

.rest-name {
	font-size: 1.25rem;
	font-weight: 600;
	margin: 0;
	line-height: 1.2;
	color: var(--charcoal);
}

.rest-rating {
	background: var(--green);
	color: var(--white);
	display: flex;
	align-items: center;
	gap: 4px;
	padding: 4px 8px;
	border-radius: 8px;
	font-size: 0.85rem;
	font-weight: 700;
}

.rest-rating svg {
	width: 12px;
	height: 12px;
	fill: var(--white);
}

.rest-tags {
	font-size: 0.9rem;
	color: #706764;
	margin-bottom: 12px;
	font-weight: 400;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
}

.rest-footer {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-top: auto;
	font-size: 0.85rem;
	font-weight: 600;
	color: #554A47;
	padding-top: 12px;
	border-top: 1px dashed #E5E0DA;
}

/* 6. DOWNLOAD APP SECTION */
.app-section {
	background-color: var(--cream);
	padding: 80px 0;
	position: relative;
	overflow: hidden;
}

.app-container {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 60px;
}

.app-content {
	max-width: 500px;
}

.app-title {
	font-size: 3rem;
	margin-bottom: 16px;
}

.app-desc {
	font-size: 1.1rem;
	color: #554A47;
	margin-bottom: 32px;
}

.app-buttons {
	display: flex;
	gap: 16px;
}

.store-btn {
	background: var(--charcoal);
	color: var(--white);
	display: flex;
	align-items: center;
	gap: 10px;
	padding: 12px 24px;
	border-radius: var(--radius-pill);
	font-weight: 600;
	font-size: 1.1rem;
}

.store-btn:hover {
	background: #000;
	transform: translateY(-2px);
}

.app-mockup {
	width: 320px;
	height: 600px;
	background: var(--white);
	border-radius: 40px;
	border: 12px solid var(--charcoal);
	box-shadow: 0 24px 64px rgba(36, 28, 26, 0.15);
	position: relative;
	overflow: hidden;
	display: flex;
	flex-direction: column;
}

.app-mockup-notch {
	position: absolute;
	top: 0;
	left: 50%;
	transform: translateX(-50%);
	width: 120px;
	height: 24px;
	background: var(--charcoal);
	border-bottom-left-radius: 16px;
	border-bottom-right-radius: 16px;
	z-index: 10;
}

.app-mockup-img {
	width: 100%;
	height: 100%;
	object-fit: cover;
}

@media ( max-width : 900px) {
	.app-container {
		flex-direction: column;
		text-align: center;
	}
	.app-content {
		margin: 0 auto;
	}
	.app-buttons {
		justify-content: center;
	}
	.app-mockup {
		width: 280px;
		height: 520px;
	}
}

@media ( max-width : 480px) {
	.app-buttons {
		flex-direction: column;
	}
}

/* 7. FOOTER */
.footer {
	background-color: var(--charcoal);
	color: var(--white);
	padding: 80px 0 40px;
}

.footer-top {
	display: flex;
	flex-direction: column;
	margin-bottom: 64px;
}

.footer-logo {
	font-family: var(--font-heading);
	font-size: 2rem;
	font-weight: 800;
	color: var(--red);
	margin-bottom: 16px;
}

.footer-tagline {
	font-size: 1.1rem;
	color: #A69E9B;
	max-width: 400px;
}

.footer-grid {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 40px;
	margin-bottom: 64px;
}

.footer-col h4 {
	font-family: var(--font-body);
	font-size: 1.1rem;
	margin-bottom: 24px;
	color: var(--white);
	letter-spacing: 0.5px;
}

.footer-col ul {
	list-style: none;
	display: flex;
	flex-direction: column;
	gap: 16px;
}

.footer-col a {
	color: #A69E9B;
	font-size: 0.95rem;
}

.footer-col a:hover {
	color: var(--yellow);
}

.footer-bottom {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding-top: 32px;
	border-top: 1px solid rgba(255, 255, 255, 0.1);
}

.footer-copy {
	color: #A69E9B;
	font-size: 0.9rem;
}

.social-icons {
	display: flex;
	gap: 16px;
}

.social-icons a {
	display: flex;
	align-items: center;
	justify-content: center;
	width: 40px;
	height: 40px;
	border-radius: 50%;
	background: rgba(255, 255, 255, 0.05);
	color: var(--white);
}

.social-icons a:hover {
	background: var(--red);
}

.social-icons svg {
	width: 20px;
	height: 20px;
	fill: currentColor;
}

@media ( max-width : 768px) {
	.footer-grid {
		grid-template-columns: 1fr;
		gap: 32px;
	}
	.footer-bottom {
		flex-direction: column;
		gap: 24px;
		text-align: center;
	}
}
</style>
</head>
<body>

	<%
    String activeSearch = (String) request.getAttribute("searchQuery");
    boolean isSearchActive = activeSearch != null && !activeSearch.trim().isEmpty();

    String selectedLocation = (String) session.getAttribute("selectedLocation");
    if (selectedLocation == null || selectedLocation.trim().isEmpty()) {
        selectedLocation = "Koramangala, Bangalore";
    }
%>

	<!-- 1. NAVBAR -->
	<nav class="navbar">
		<div class="container">
			<div class="nav-left">
				<a href="restaurent" class="nav-logo"> 🌶️ Chatpata </a>
				<div class="nav-location" tabindex="0" id="locationSelector"
					style="position: relative;">
					📍 <span id="locationText"><%= selectedLocation %></span> ▾
					<div id="locationDropdown"
						style="display: none; position: absolute; top: calc(100% + 8px); left: 0; background: var(--white); border: 1px solid #E5E0DA; border-radius: 12px; box-shadow: 0 8px 24px rgba(36, 28, 26, 0.12); min-width: 220px; z-index: 200; overflow: hidden;">
						<div class="location-option"
							style="padding: 12px 16px; font-weight: 500; cursor: pointer;">Koramangala,
							Bangalore</div>
						<div class="location-option"
							style="padding: 12px 16px; font-weight: 500; cursor: pointer;">Indiranagar,
							Bangalore</div>
						<div class="location-option"
							style="padding: 12px 16px; font-weight: 500; cursor: pointer;">Whitefield,
							Bangalore</div>
						<div class="location-option"
							style="padding: 12px 16px; font-weight: 500; cursor: pointer;">HSR
							Layout, Bangalore</div>
						<div class="location-option"
							style="padding: 12px 16px; font-weight: 500; cursor: pointer;">Electronic
							City, Bangalore</div>
						<div class="location-option"
							style="padding: 12px 16px; font-weight: 500; cursor: pointer;">MG
							Road, Bangalore</div>
					</div>
				</div>
			</div>

			<form class="nav-search" action="search" method="get">
				<button type="submit"
					style="background: none; border: none; padding: 0; cursor: pointer; display: flex;">
					<svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                        <path
							d="M21.71 20.29L18 16.61A9 9 0 1 0 16.61 18l3.68 3.68a1 1 0 0 0 1.42 0 1 1 0 0 0 0-1.39zM11 18a7 7 0 1 1 7-7 7 7 0 0 1-7 7z" />
                    </svg>
				</button>
				<input type="text" name="query"
					placeholder="Search for restaurants and food"
					value="<%= request.getAttribute("searchQuery") != null ? request.getAttribute("searchQuery") : "" %>">
			</form>

			<div class="nav-right">
				<div class="nav-links">
					<a href="restaurent" class="active">Home</a> <a href="#offers">Offers</a>
					<a href="help.jsp">Help</a>
				</div>
			<%
    String loggedInName = (String) session.getAttribute("userName");
%>
<% if (loggedInName != null) { %>
    <div style="position:relative;" id="accountSelector">
        <button type="button" onclick="document.getElementById('accountDropdown').style.display = document.getElementById('accountDropdown').style.display === 'block' ? 'none' : 'block';"
            class="pill-btn outline nav-signin" style="cursor:pointer;">
            👤 <%= loggedInName %> ▾
        </button>
        <div id="accountDropdown" style="display:none; position:absolute; top:calc(100% + 8px); right:0; background:var(--white); border:1px solid #E5E0DA; border-radius:12px; box-shadow:0 8px 24px rgba(36,28,26,0.12); min-width:160px; z-index:200; overflow:hidden;">
    <a href="profile" style="display:block; padding:12px 16px; font-weight:500; font-size:14px; color:var(--charcoal);">My Profile</a>
    <a href="myOrders" style="display:block; padding:12px 16px; font-weight:500; font-size:14px; color:var(--charcoal);">My Orders</a>
    <a href="logout" style="display:block; padding:12px 16px; font-weight:500; font-size:14px; color:var(--red);">Logout</a>
</div>
    </div>
<% } else { %>
    <a href="login.jsp" class="pill-btn outline nav-signin">Sign In</a>
<% } %>
				<a href="cart.jsp" class="cart-btn" aria-label="Cart">
					<svg viewBox="0 0 24 24" stroke-linecap="round"
						stroke-linejoin="round">
                        <circle cx="9" cy="21" r="1"></circle>
                        <circle cx="20" cy="21" r="1"></circle>
                        <path
							d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                    </svg>
					<%
    java.util.Map<Integer, Integer> navCartQty = (java.util.Map<Integer, Integer>) session.getAttribute("cartQuantities");
    int navCartTotal = 0;
    if (navCartQty != null) {
        for (int q : navCartQty.values()) navCartTotal += q;
    }
%>
<span class="cart-badge"><%= navCartTotal %></span>
				</a>
			</div>
		</div>
	</nav>

	<% if (!isSearchActive) { %>

	<!-- 2. HERO SECTION -->
	<section class="hero">
		<div class="container">
			<div class="hero-content">
				<h1 class="hero-title">
					Craving something <span>chatpata?</span>
				</h1>
				<p class="hero-subtitle">Order from 2,000+ restaurants near you
					&mdash; delivered in 30 minutes</p>

				<form class="hero-search-wrapper" action="search" method="get">
					<input type="text" name="query"
						placeholder="Search for restaurants, cuisines, or dishes...">
					<button type="submit" class="pill-btn primary">Find Food</button>
				</form>
			</div>

			<img
				src="https://images.unsplash.com/photo-1631515243349-e0cb75fb8d3a?w=800&h=800&fit=crop"
				alt="Delicious Biryani" class="hero-image">
		</div>
	</section>

	<!-- 3. CUISINE CATEGORY SELECTOR -->
	<section class="section">
		<div class="container">
			<div class="section-header">
				<h2 class="section-title">What's on your mind?</h2>
			</div>

			<div class="categories-scroll">
				<a href="search?query=Biryani" class="category-item">
					<div class="category-img">
						<img
							src="https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=300&h=300&fit=crop"
							alt="Biryani">
					</div> <span class="category-label">Biryani</span>
				</a> <a href="search?query=Pizza" class="category-item">
					<div class="category-img">
						<img
							src="https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=300&h=300&fit=crop"
							alt="Pizza">
					</div> <span class="category-label">Pizza</span>
				</a> <a href="search?query=Burger" class="category-item">
					<div class="category-img">
						<img
							src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=300&h=300&fit=crop"
							alt="Burger">
					</div> <span class="category-label">Burger</span>
				</a> <a href="search?query=Dosa" class="category-item">
					<div class="category-img">
						<img
							src="https://images.unsplash.com/photo-1630383249896-424e482df921?w=300&h=300&fit=crop"
							alt="Dosa">
					</div> <span class="category-label">Dosa</span>
				</a> <a href="search?query=Pasta" class="category-item">
					<div class="category-img">
						<img
							src="https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?w=300&h=300&fit=crop"
							alt="Pasta">
					</div> <span class="category-label">Pasta</span>
				</a> <a href="search?query=Dessert" class="category-item">
					<div class="category-img">
						<img
							src="https://images.unsplash.com/photo-1551024506-0bccd828d307?w=300&h=300&fit=crop"
							alt="Desserts">
					</div> <span class="category-label">Desserts</span>
				</a> <a href="search?query=Samosa" class="category-item">
					<div class="category-img">
						<img
							src="https://images.unsplash.com/photo-1601050690117-94f5f6fa8bd7?w=300&h=300&fit=crop"
							alt="Samosa">
					</div> <span class="category-label">Samosa</span>
				</a> <a href="search?query=Idli" class="category-item">
					<div class="category-img">
						<img
							src="https://images.unsplash.com/photo-1589301760014-d929f3979dbc?w=300&h=300&fit=crop"
							alt="Idli">
					</div> <span class="category-label">Idli</span>
				</a>
			</div>
		</div>
	</section>

	<!-- 4. OFFERS BANNER -->
	<section class="section" id="offers"
		style="padding-top: 0; scroll-margin-top: 90px;">
		<div class="container">
			<div class="offers-scroll">
				<div class="offer-card red">
					<div class="offer-text">
						60% OFF up to ₹120<br>Use CHATPATA60
					</div>
					<div class="offer-terms">Valid on orders above ₹199</div>
				</div>
				<div class="offer-card yellow">
					<div class="offer-text">
						Free delivery on<br>first 3 orders
					</div>
					<div class="offer-terms">Use WELCOME | New users only</div>
				</div>
				<div class="offer-card green">
					<div class="offer-text">
						₹150 cashback on<br>orders above ₹499
					</div>
					<div class="offer-terms">Use PAYDAY | Valid via wallets</div>
				</div>
			</div>
		</div>
	</section>

	<% } %>

	<!-- 5. RESTAURANT GRID -->
	<section class="section"
		style="background-color: #FAFAFA; padding-bottom: 120px;">
		<div class="container">
			<div class="section-header">
				<h2 class="section-title">
					<% if (isSearchActive) { %>
					Results for "<%= activeSearch %>"
					<% } else { %>
					Popular restaurants near you
					<% } %>
				</h2>
				<% if (isSearchActive) { %>
				<a href="restaurent"
					style="color: var(--red); font-weight: 600; font-size: 14px;">Clear
					search &times;</a>
				<% } %>
			</div>

			<div class="restaurant-grid">
				<% 
                    List<Restaurant> restaurantList = (List<Restaurant>) request.getAttribute("allRestaurant");
                    if (restaurantList != null && !restaurantList.isEmpty()) {
                        for (Restaurant r : restaurantList) {
                        	String imgPath = r.getImagePath();
                        	if (imgPath == null || imgPath.trim().isEmpty()) {
                        	    imgPath = "https://images.unsplash.com/photo-1642821373181-696a54913e93?w=600&h=400&fit=crop";
                        	} else if (!imgPath.startsWith("http")) {
                        	    imgPath = "images/" + imgPath;
                        	}
                %>
				<!-- Dynamic Card -->
				<a href="menu?id=<%= r.getRestaurantId() %>" class="restaurant-card">
					<div class="rest-img-wrapper">
						<img src="<%= imgPath %>" alt="<%= r.getName() %>"
							class="rest-img">
						<div class="rest-img-overlay"></div>
						<div class="rest-badges">
							<span class="badge" style="visibility: hidden;"></span>
							<!-- Spacer -->
							<span class="badge"><%= r.getDeliveryTime() %> min</span>
						</div>
					</div>
					<div class="rest-info">
						<div class="rest-header">
							<h3 class="rest-name"><%= r.getName() %></h3>
							<div class="rest-rating">
								<%= r.getRating() %>
								<svg viewBox="0 0 24 24">
									<path
										d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z" /></svg>
							</div>
						</div>
						<div class="rest-tags"><%= r.getCuisineType() %></div>
						<div class="rest-footer">
							<span><%= r.getAddress() %></span>
						</div>
					</div>
				</a>
				<%
                        }
                    } else {
                %>
				<div
					style="grid-column: 1/-1; text-align: center; padding: 60px 20px; font-size: 1.15rem; color: #554A47;">
					<% if (isSearchActive) { %>
					<p>
						No restaurants matched "<%= activeSearch %>". Try a different
						search term.
					</p>
					<p style="margin-top: 12px;">
						<a href="restaurent" style="color: var(--red); font-weight: 600;">&larr;
							Back to all restaurants</a>
					</p>
					<% } else { %>
					<p>No restaurants found in the database right now. Please check
						back later!</p>
					<% } %>
				</div>
				<%
                    }
                %>
			</div>
		</div>
	</section>

	<!-- 6. DOWNLOAD THE APP SECTION -->
	<section class="app-section">
		<div class="container app-container">
			<div class="app-content">
				<h2 class="app-title">Get the Chatpata App</h2>
				<p class="app-desc">Order faster with our app. Track your
					delivery in real-time and unlock exclusive app-only rewards.
					Available on iOS & Android.</p>

				<div class="app-buttons">
					<button class="store-btn">📱 App Store</button>
					<button class="store-btn">▶️ Google Play</button>
				</div>
			</div>

			<div class="app-mockup">
				<div class="app-mockup-notch"></div>
				<img
					src="https://images.unsplash.com/photo-1604382355076-af4b0eb60143?w=400&h=700&fit=crop"
					alt="App Preview" class="app-mockup-img">
			</div>
		</div>
	</section>

	<!-- 7. FOOTER -->
	<footer class="footer">
		<div class="container">
			<div class="footer-top">
				<div class="footer-logo">🌶️ Chatpata</div>
				<p class="footer-tagline">India's favorite food delivery app
					&mdash; from biryani to burgers, delivered hot and fresh right to
					your door.</p>
			</div>

			<div class="footer-grid">
				<div class="footer-col">
					<h4>Company</h4>
					<ul>
						<li><a href="coming-soon.jsp?page=About+Us">About Us</a></li>
						<li><a href="coming-soon.jsp?page=Careers">Careers</a></li>
						<li><a href="coming-soon.jsp?page=Our+Team">Team</a></li>
						<li><a href="coming-soon.jsp?page=Blog">Blog</a></li>
					</ul>
				</div>

				<div class="footer-col">
					<h4>For Partners</h4>
					<ul>
						<li><a href="coming-soon.jsp?page=Partner+Program">Partner with us</a></li>
						<li><a href="coming-soon.jsp?page=Corporate+Orders">For Corporates</a></li>
						<li><a href="coming-soon.jsp?page=Chatpata+for+Work">Chatpata for Work</a></li>
					</ul>
				</div>

				<div class="footer-col">
					<h4>Legal</h4>
					<ul>
						<li><a href="coming-soon.jsp?page=Privacy+Policy">Privacy Policy</a></li>
						<li><a href="coming-soon.jsp?page=Terms+of+Service">Terms of Service</a></li>
						<li><a href="coming-soon.jsp?page=Cookie+Policy">Cookie Policy</a></li>
						<li><a href="coming-soon.jsp?page=Security">Security</a></li>
					</ul>
				</div>
			</div>

			<div class="footer-bottom">
				<div class="footer-copy">&copy; 2026 Chatpata Technologies
					Ltd. All rights reserved.</div>
				<div class="social-icons">
					<a href="#" aria-label="Twitter"> <svg viewBox="0 0 24 24">
							<path
								d="M22.46 6c-.77.35-1.6.58-2.46.69.88-.53 1.56-1.37 1.88-2.38-.83.5-1.75.85-2.72 1.05C18.37 4.5 17.26 4 16 4c-2.35 0-4.27 1.92-4.27 4.29 0 .34.04.67.11.98C8.28 9.09 5.11 7.38 3 4.79c-.37.63-.58 1.37-.58 2.15 0 1.49.75 2.81 1.91 3.56-.71 0-1.37-.2-1.95-.5v.05c0 2.08 1.48 3.82 3.44 4.21a4.22 4.22 0 0 1-1.93.07 4.28 4.28 0 0 0 4 2.98 8.521 8.521 0 0 1-5.33 1.84c-.34 0-.68-.02-1.02-.06C3.44 20.29 5.7 21 8.12 21 16 21 20.33 14.46 20.33 8.79c0-.19 0-.37-.01-.56.84-.6 1.56-1.36 2.14-2.23z" /></svg>
					</a> <a href="#" aria-label="Instagram"> <svg viewBox="0 0 24 24">
							<path
								d="M12 2.163c3.204 0 3.584.012 4.85.07 3.252.148 4.771 1.691 4.919 4.919.058 1.265.069 1.645.069 4.849 0 3.205-.012 3.584-.069 4.849-.149 3.225-1.664 4.771-4.919 4.919-1.266.058-1.644.07-4.85.07-3.204 0-3.584-.012-4.849-.07-3.26-.149-4.771-1.699-4.919-4.92-.058-1.265-.07-1.644-.07-4.849 0-3.204.013-3.583.07-4.849.149-3.227 1.664-4.771 4.919-4.919 1.266-.057 1.645-.069 4.849-.069zM12 0C8.741 0 8.333.014 7.053.072 2.695.272.273 2.69.073 7.052.014 8.333 0 8.741 0 12c0 3.259.014 3.668.072 4.948.2 4.358 2.618 6.78 6.98 6.98C8.333 23.986 8.741 24 12 24c3.259 0 3.668-.014 4.948-.072 4.354-.2 6.782-2.618 6.979-6.98.059-1.28.073-1.689.073-4.948 0-3.259-.014-3.667-.072-4.947-.196-4.354-2.617-6.78-6.979-6.98C15.668.014 15.259 0 12 0zm0 5.838a6.162 6.162 0 1 0 0 12.324 6.162 6.162 0 0 0 0-12.324zM12 16a4 4 0 1 1 0-8 4 4 0 0 1 0 8zm6.406-11.845a1.44 1.44 0 1 0 0 2.881 1.44 1.44 0 0 0 0-2.881z" /></svg>
					</a> <a href="#" aria-label="LinkedIn"> <svg viewBox="0 0 24 24">
							<path
								d="M19 0h-14c-2.761 0-5 2.239-5 5v14c0 2.761 2.239 5 5 5h14c2.762 0 5-2.239 5-5v-14c0-2.761-2.238-5-5-5zm-11 19h-3v-11h3v11zm-1.5-12.268c-.966 0-1.75-.79-1.75-1.764s.784-1.764 1.75-1.764 1.75.79 1.75 1.764-.783 1.764-1.75 1.764zm13.5 12.268h-3v-5.604c0-3.368-4-3.113-4 0v5.604h-3v-11h3v1.765c1.396-2.586 7-2.777 7 2.476v6.759z" /></svg>
					</a> <a href="#" aria-label="YouTube"> <svg viewBox="0 0 24 24">
							<path
								d="M23.498 6.186a3.016 3.016 0 0 0-2.122-2.136C19.505 3.547 12 3.547 12 3.547s-7.505 0-9.377.503A3.014 3.014 0 0 0 .502 6.186C0 8.07 0 12 0 12s0 3.93.502 5.814a3.016 3.016 0 0 0 2.122 2.136c1.871.503 9.376.503 9.376.503s7.505 0 9.377-.503a3.015 3.015 0 0 0 2.122-2.136C24 15.93 24 12 24 12s0-3.93-.502-5.814zM9.545 15.568V8.432L15.818 12l-6.273 3.568z" /></svg>
					</a>
				</div>
			</div>
		</div>
	</footer>

	<script>
        // Simple search bar focus interaction (visual enhancement)
        const searchInput = document.querySelector('.nav-search input');
        
        // Add basic keyboard accessibility
        document.querySelectorAll('.category-item').forEach(item => {
            item.setAttribute('tabindex', '0');
            item.addEventListener('keydown', (e) => {
                if(e.key === 'Enter') {
                    // simulate click
                    item.style.transform = 'scale(0.95)';
                    setTimeout(() => item.style.transform = '', 150);
                }
            });
        });

        // Add smooth scrolling for categories and offers on mouse wheel for desktop
        const scrolls = document.querySelectorAll('.categories-scroll, .offers-scroll');
        scrolls.forEach(scroll => {
            scroll.addEventListener('wheel', (evt) => {
                if (evt.deltaY != 0) {
                    evt.preventDefault();
                    scroll.scrollLeft += evt.deltaY;
                }
            });
        });

        // Location dropdown toggle
        const locationSelector = document.getElementById('locationSelector');
        const locationDropdown = document.getElementById('locationDropdown');
        const locationText = document.getElementById('locationText');

        locationSelector.addEventListener('click', (e) => {
            locationDropdown.style.display = locationDropdown.style.display === 'block' ? 'none' : 'block';
            e.stopPropagation();
        });

        document.querySelectorAll('.location-option').forEach(opt => {
            opt.addEventListener('mouseenter', () => opt.style.backgroundColor = '#FFF6EA');
            opt.addEventListener('mouseleave', () => opt.style.backgroundColor = 'transparent');
            opt.addEventListener('click', () => {
                locationText.textContent = opt.textContent;
                locationDropdown.style.display = 'none';

                fetch('LocationServlet', {
                    method: 'POST',
                    body: new URLSearchParams({ location: opt.textContent.trim() })
                });
            });
        });
        document.addEventListener('click', () => {
            locationDropdown.style.display = 'none';
        });
        
        document.addEventListener('click', (e) => {
            const accountSelector = document.getElementById('accountSelector');
            const accountDropdown = document.getElementById('accountDropdown');
            if (accountSelector && !accountSelector.contains(e.target)) {
                accountDropdown.style.display = 'none';
            }
        });
    </script>
</body>
</html>
