
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>All Products - Amazon Clone</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <!-- Header -->
    <header class="products-header">

        <div class="products-logo">
            <a href="${pageContext.request.contextPath}/home">
                amazon<span>.in</span>
            </a>
        </div>

        <h2>All Products</h2>

        <a href="${pageContext.request.contextPath}/home"
           class="products-home-btn">
            Back to Home
        </a>

    </header>

    <!-- Products Section -->
    <section class="products-section">

        <h2>Explore Our Products</h2>

        <div class="products-grid">

            <c:forEach var="product" items="${products}">

                <div class="product-card">

                    <div class="product-image">

                        <img
                            src="${pageContext.request.contextPath}/${product.imagePath}"
                            alt="${product.productName}">

                    </div>

                    <div class="product-details">

                        <h3>${product.productName}</h3>

                        <p class="product-category">
                            ${product.category}
                        </p>

                        <p class="product-price">
                            ₹${product.price}
                        </p>

                        <!-- Add to Cart Form -->
                        <form
                            action="${pageContext.request.contextPath}/add-to-cart"
                            method="post">

                            <input
                                type="hidden"
                                name="productId"
                                value="${product.id}">

                            <button type="submit">
                                Add to Cart
                            </button>

                        </form>

                    </div>

                </div>

            </c:forEach>

        </div>

    </section>

    <!-- Footer -->
    <footer class="products-footer">

        © 2026 Amazon Clone. All Rights Reserved.

    </footer>

</body>

</html>
