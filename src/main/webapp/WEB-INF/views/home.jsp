<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

	<!DOCTYPE html>
	<html>

	<head>
		<meta charset="UTF-8">
		<title>Amazon Clone - Home</title>

		<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
	</head>

	<body>

		<!-- Navigation Bar -->
		<header class="home-header">

			<div class="home-logo">
				<a href="home.jsp">amazon<span>.in</span></a>
			</div>

			

			<form action="search" method="get" class="home-search">
				<select name="category">
					<option value="all">All</option>
					<option value="electronics">Electronics</option>
					<option value="fashion">Fashion</option>
					<option value="books">Books</option>
					<option value="home">Home</option>
				</select>

				<input type="text" name="keyword" placeholder="Search Amazon">

				<button type="submit">Search</button>
			</form>

			<div class="home-nav-buttons">
				<a href="/home">Home</a>
				<a href="/products">Products</a>
				<a href="/orders">My Orders</a>
				<a href="/profile">Profile</a>
				<a href="/cart">View Cart</a>
				<a href="/logout" class="logout-btn">Logout</a>
			</div>

		</header>

		<!-- Secondary Navigation -->
		<nav class="home-subnav">
			<a href="products">All Products</a>
			<a href="products?category=electronics">Electronics</a>
			<a href="products?category=fashion">Fashion</a>
			<a href="products?category=books">Books</a>
			<a href="products?category=home">Home & Kitchen</a>
		</nav>

		<!-- Welcome Section -->
		<section class="welcome-section">

			<h2>
				Welcome to Amazon Clone!
			</h2>

			<p>
				Discover amazing products at great prices.
			</p>

		</section>

		<!-- Hero Banner -->
		<section class="home-hero">

			<div class="home-hero-content">
				<h1>Everything You Need, All in One Place</h1>

				<p>
					Shop electronics, fashion, books and much more.
				</p>

				<a href="products" class="shop-now-btn">
					Shop Now
				</a>
			</div>

		</section>

		<!-- Categories -->
		<section class="home-category-section">

			<h2>Shop by Category</h2>

			<div class="home-category-grid">

				<a href="products?category=electronics" class="home-category-card">
					<div class="category-icon">📱</div>
					<h3>Electronics</h3>
					<p>Explore gadgets and devices</p>
				</a>

				<a href="products?category=fashion" class="home-category-card">
					<div class="category-icon">👕</div>
					<h3>Fashion</h3>
					<p>Discover the latest styles</p>
				</a>

				<a href="products?category=books" class="home-category-card">
					<div class="category-icon">📚</div>
					<h3>Books</h3>
					<p>Find your favourite books</p>
				</a>

				<a href="products?category=home" class="home-category-card">
					<div class="category-icon">🏠</div>
					<h3>Home & Kitchen</h3>
					<p>Make your home beautiful</p>
				</a>

			</div>

		</section>

		<!-- Featured Products -->
		<section class="home-products-section" id="products">

			<h2>Featured Products</h2>

			<div class="home-product-grid">

				<div class="home-product-card">
					<div class="home-product-image">🎧</div>
					<h3>Wireless Headphones</h3>
					<p class="home-product-price">₹1,499</p>

					<form action="addToCart" method="post">
						<input type="hidden" name="productId" value="1">
						<button type="submit">Add to Cart</button>
					</form>
				</div>

				<div class="home-product-card">
					<div class="home-product-image">⌚</div>
					<h3>Smart Watch</h3>
					<p class="home-product-price">₹2,999</p>

					<form action="addToCart" method="post">
						<input type="hidden" name="productId" value="2">
						<button type="submit">Add to Cart</button>
					</form>
				</div>

				<div class="home-product-card">
					<div class="home-product-image">👟</div>
					<h3>Casual Shoes</h3>
					<p class="home-product-price">₹1,899</p>

					<form action="addToCart" method="post">
						<input type="hidden" name="productId" value="3">
						<button type="submit">Add to Cart</button>
					</form>
				</div>

				<div class="home-product-card">
					<div class="home-product-image">📖</div>
					<h3>Programming Book</h3>
					<p class="home-product-price">₹599</p>

					<form action="addToCart" method="post">
						<input type="hidden" name="productId" value="4">
						<button type="submit">Add to Cart</button>
					</form>
				</div>

				<div class="home-product-card">
					<div class="home-product-image">💡</div>
					<h3>Modern Table Lamp</h3>
					<p class="home-product-price">₹899</p>

					<form action="addToCart" method="post">
						<input type="hidden" name="productId" value="5">
						<button type="submit">Add to Cart</button>
					</form>
				</div>

				<div class="home-product-card">
					<div class="home-product-image">📷</div>
					<h3>Digital Camera</h3>
					<p class="home-product-price">₹24,999</p>

					<form action="addToCart" method="post">
						<input type="hidden" name="productId" value="6">
						<button type="submit">Add to Cart</button>
					</form>
				</div>

			</div>

		</section>

		<!-- Footer -->
		<footer class="home-footer">

			<div class="home-footer-column">
				<h3>Get to Know Us</h3>
				<a href="#">About Us</a>
				<a href="#">Careers</a>
				<a href="#">Contact Us</a>
			</div>

			<div class="home-footer-column">
				<h3>Make Money with Us</h3>
				<a href="#">Sell on Amazon Clone</a>
				<a href="#">Become a Seller</a>
			</div>

			<div class="home-footer-column">
				<h3>Customer Service</h3>
				<a href="#">Help Center</a>
				<a href="#">Returns</a>
				<a href="#">Your Account</a>
			</div>

		</footer>

		<div class="home-copyright">
			© 2026 Amazon Clone. All Rights Reserved.
		</div>

	</body>

	</html>