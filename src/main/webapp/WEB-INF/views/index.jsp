
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Amazon Clone | Online Shopping</title>

    <!-- External CSS -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <!-- HEADER -->
    <header class="main-header">

        <div class="header-top">

            <!-- AMAZON LOGO -->
            <a href="index.jsp" class="logo">
                amazon<span>.in</span>
            </a>

            <!-- DELIVERY LOCATION -->
            <div class="delivery-location">
                <span class="small-text">Delivering to</span>
                <strong>India</strong>
            </div>

            <!-- SEARCH BAR -->
            <form class="search-bar" action="search" method="get">

                <select name="category">
                    <option value="all">All</option>
                    <option value="electronics">Electronics</option>
                    <option value="fashion">Fashion</option>
                    <option value="books">Books</option>
                    <option value="home">Home</option>
                </select>

                <input type="search"
                       name="keyword"
                       placeholder="Search Amazon.in">

                <button type="submit" aria-label="Search">🔍</button>

            </form>

            <!-- LOGIN, REGISTER AND PRODUCTS BUTTONS -->
            <div class="top-buttons">

                <a href="/login" class="nav-btn">
                    Login
                </a>

                <a href="/register" class="nav-btn">
                    Register
                </a>

                <a href="/products" class="nav-btn">
                    Products
                </a>
				
				<a href="/profile" class="nav-btn">
				    Profile
				</a>

            </div>

        </div>


        <!-- NAVIGATION BAR -->
        <nav class="navbar">

            <a href="#products">☰ All</a>

            <a href="#products">Today's Deals</a>

            <a href="#products">Customer Service</a>

            <a href="#products">Registry</a>

            <a href="#products">Gift Cards</a>

            <a href="#products">Sell</a>

        </nav>

    </header>


    <!-- HERO BANNER -->
    <section class="hero-banner">

        <div class="hero-content">

            <p class="hero-label">AMAZON SHOPPING</p>

            <h1>Everything you need, all in one place.</h1>

            <p>
                Discover amazing products, great deals and
                exciting offers.
            </p>

            <a href="/login" class="shop-btn">
                Shop Now
            </a>

        </div>

    </section>


    <!-- MAIN CONTAINER -->
    <main class="container">


        <!-- CATEGORY SECTION -->
        <section class="category-section">

            <h2>Shop by Category</h2>

            <div class="category-grid">

                <!-- ELECTRONICS -->
                <a href="#products" class="category-card">

                    <img src="https://images.unsplash.com/photo-1498049794561-7780e7231661?w=500"
                         alt="Electronics">

                    <h3>Electronics</h3>

                </a>


                <!-- FASHION -->
                <a href="#products" class="category-card">

                    <img src="https://images.unsplash.com/photo-1445205170230-053b83016050?w=500"
                         alt="Fashion">

                    <h3>Fashion</h3>

                </a>


                <!-- BOOKS -->
                <a href="#products" class="category-card">

                    <img src="https://images.unsplash.com/photo-1507842217343-583bb7270b66?w=500"
                         alt="Books">

                    <h3>Books</h3>

                </a>


                <!-- HOME AND KITCHEN -->
                <a href="#products" class="category-card">

                    <img src="https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?w=500"
                         alt="Home and Kitchen">

                    <h3>Home & Kitchen</h3>

                </a>

            </div>

        </section>



        <!-- PRODUCTS SECTION -->
        <section class="product-section" id="products">

            <div class="section-heading">

                <h2>Today's Best Deals</h2>

                <span>Explore our latest products</span>

            </div>


            <div class="product-grid">


                <!-- PRODUCT 1 -->
                <div class="product-card">

                    <img src="https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500"
                         alt="Wireless Headphones">

                    <div class="product-info">

                        <span class="product-category">
                            Electronics
                        </span>

                        <h3>Wireless Headphones</h3>

                        <div class="rating">
                            ★★★★★ <span>4.5</span>
                        </div>

                        <p class="price">₹1,499</p>

                        <p class="delivery">FREE delivery</p>

                        <form action="addToCart" method="post">

                            <input type="hidden"
                                   name="productId"
                                   value="1">

                            <button type="submit" class="add-cart">
                                Add to Cart
                            </button>

                        </form>

                    </div>

                </div>



                <!-- PRODUCT 2 -->
                <div class="product-card">

                    <img src="https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500"
                         alt="Smart Watch">

                    <div class="product-info">

                        <span class="product-category">
                            Electronics
                        </span>

                        <h3>Smart Watch</h3>

                        <div class="rating">
                            ★★★★★ <span>4.3</span>
                        </div>

                        <p class="price">₹2,999</p>

                        <p class="delivery">FREE delivery</p>

                        <form action="addToCart" method="post">

                            <input type="hidden"
                                   name="productId"
                                   value="2">

                            <button type="submit" class="add-cart">
                                Add to Cart
                            </button>

                        </form>

                    </div>

                </div>



                <!-- PRODUCT 3 -->
                <div class="product-card">

                    <img src="https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500"
                         alt="Casual Shoes">

                    <div class="product-info">

                        <span class="product-category">
                            Fashion
                        </span>

                        <h3>Casual Shoes</h3>

                        <div class="rating">
                            ★★★★★ <span>4.2</span>
                        </div>

                        <p class="price">₹1,899</p>

                        <p class="delivery">FREE delivery</p>

                        <form action="addToCart" method="post">

                            <input type="hidden"
                                   name="productId"
                                   value="3">

                            <button type="submit" class="add-cart">
                                Add to Cart
                            </button>

                        </form>

                    </div>

                </div>



                <!-- PRODUCT 4 -->
                <div class="product-card">

                    <img src="https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500"
                         alt="Programming Book">

                    <div class="product-info">

                        <span class="product-category">
                            Books
                        </span>

                        <h3>Programming Book</h3>

                        <div class="rating">
                            ★★★★★ <span>4.6</span>
                        </div>

                        <p class="price">₹599</p>

                        <p class="delivery">FREE delivery</p>

                        <form action="addToCart" method="post">

                            <input type="hidden"
                                   name="productId"
                                   value="4">

                            <button type="submit" class="add-cart">
                                Add to Cart
                            </button>

                        </form>

                    </div>

                </div>



                <!-- PRODUCT 5 -->
                <div class="product-card">

                    <img src="https://images.unsplash.com/photo-1507473885765-e6ed057f782c?w=500"
                         alt="Modern Table Lamp">

                    <div class="product-info">

                        <span class="product-category">
                            Home
                        </span>

                        <h3>Modern Table Lamp</h3>

                        <div class="rating">
                            ★★★★☆ <span>4.1</span>
                        </div>

                        <p class="price">₹899</p>

                        <p class="delivery">FREE delivery</p>

                        <form action="addToCart" method="post">

                            <input type="hidden"
                                   name="productId"
                                   value="5">

                            <button type="submit" class="add-cart">
                                Add to Cart
                            </button>

                        </form>

                    </div>

                </div>



                <!-- PRODUCT 6 -->
                <div class="product-card">

                    <img src="https://images.unsplash.com/photo-1516035069371-29a1b244cc32?w=500"
                         alt="Digital Camera">

                    <div class="product-info">

                        <span class="product-category">
                            Electronics
                        </span>

                        <h3>Digital Camera</h3>

                        <div class="rating">
                            ★★★★★ <span>4.7</span>
                        </div>

                        <p class="price">₹24,999</p>

                        <p class="delivery">FREE delivery</p>

                        <form action="addToCart" method="post">

                            <input type="hidden"
                                   name="productId"
                                   value="6">

                            <button type="submit" class="add-cart">
                                Add to Cart
                            </button>

                        </form>

                    </div>

                </div>

            </div>

        </section>

    </main>



    <!-- FOOTER -->
    <footer class="footer">

        <a href="#" class="back-top">
            Back to top ↑
        </a>


        <div class="footer-content">

            <div>

                <h3>Get to Know Us</h3>

                <a href="#">About Us</a>

                <a href="#">Careers</a>

                <a href="#">Press Releases</a>

            </div>


            <div>

                <h3>Connect with Us</h3>

                <a href="#">Facebook</a>

                <a href="#">Instagram</a>

                <a href="#">Twitter</a>

            </div>


            <div>

                <h3>Make Money with Us</h3>

                <a href="#">Sell on Amazon</a>

                <a href="#">Become an Affiliate</a>

                <a href="#">Advertise Your Products</a>

            </div>


            <div>

                <h3>Let Us Help You</h3>

                <a href="#">Your Account</a>

                <a href="#">Your Orders</a>

                <a href="#">Help</a>

            </div>

        </div>


        <div class="footer-bottom">

            <h2>amazon.in</h2>

            <p>
                © 2026 Amazon Clone. Educational Project.
            </p>

        </div>

    </footer>

</body>

</html>

student-management-rest-api
