<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib prefix="c" uri="jakarta.tags.core" %>

		<!DOCTYPE html>
		<html>

		<head>

			<meta charset="UTF-8">
			<title>Shopping Cart | Amazon Clone</title>

			<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

		</head>

		<body>

			<header class="cart-header">

				<h1>Amazon Clone</h1>

				<nav>

					<a href="${pageContext.request.contextPath}/home">Home</a>

					<a href="${pageContext.request.contextPath}/products">Products</a>

					<a href="${pageContext.request.contextPath}/profile">My Profile</a>

					<a href="${pageContext.request.contextPath}/logout">Logout</a>

				</nav>

			</header>

			<div class="cart-container">

				<h2>My Shopping Cart</h2>

				<c:if test="${not empty msg}">

					<div class="cart-message">
						${msg}
					</div>

				</c:if>

				<c:choose>

					<c:when test="${empty cartItems}">

						<div class="empty-cart">

							<h2>Your Cart is Empty!</h2>

							<p>You haven't added any products to your cart yet.</p>

							<a href="${pageContext.request.contextPath}/products" class="continue-shopping-btn">
								Continue Shopping
							</a>

						</div>

					</c:when>

					<c:otherwise>

						<div class="cart-content">

							<div class="cart-products">

								<c:forEach var="item" items="${cartItems}">

									<div class="cart-item">

										<div class="cart-product-image">

											<img src="${pageContext.request.contextPath}/${item.product.imagePath}"
												alt="${item.product.productName}">

										</div>

										<div class="cart-product-details">

											<h3>${item.product.productName}</h3>

											<p>
												Category: ${item.product.category}
											</p>

											<p class="cart-product-price">
												Price: ₹${item.product.price}
											</p>

											<p>
												Quantity: ${item.quantity}
											</p>

											<p class="cart-subtotal">
												Subtotal:
												₹${item.product.price * item.quantity}
											</p>

											<form action="${pageContext.request.contextPath}/remove-cart-item"
												method="post">

												<input type="hidden" name="cartItemId" value="${item.id}">

												<button type="submit" class="remove-cart-btn">
													Remove
												</button>

											</form>

										</div>

									</div>

								</c:forEach>

							</div>

							<div class="cart-summary">

								<h3>Order Summary</h3>

								<hr>

								<p>
									Total Products: ${cartItems.size()}
								</p>

								<h2>
									Total Amount: ₹${cartTotal}
								</h2>

								<a href="${pageContext.request.contextPath}/checkout" class="checkout-btn">
									Proceed to Checkout
								</a>

								<a href="${pageContext.request.contextPath}/products" class="continue-shopping-btn">
									Continue Shopping
								</a>

							</div>

						</div>

					</c:otherwise>

				</c:choose>

			</div>

			<footer class="cart-footer">

				<p>© 2026 Amazon Clone. All Rights Reserved.</p>

			</footer>

		</body>

		</html>