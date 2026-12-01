
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Confirmation | Amazon Clone</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <header class="confirmation-header">
        <h1>Amazon Clone</h1>

        <nav>
            <a href="${pageContext.request.contextPath}/home">Home</a>
            <a href="${pageContext.request.contextPath}/products">Products</a>
            <a href="${pageContext.request.contextPath}/logout">Logout</a>
        </nav>
    </header>

    <main class="confirmation-container">

        <section class="confirmation-success">

            <div class="success-icon">&#10004;</div>

            <h2>Order Placed Successfully!</h2>

            <p>
                Thank you for shopping with Amazon Clone.
                Your order has been received successfully.
            </p>

            <h3>Order ID: #${order.id}</h3>

            <p class="order-status">
                Status: ${order.orderStatus}
            </p>

        </section>

        <section class="confirmation-details">

            <h3>Delivery Details</h3>

            <p><strong>Name:</strong> ${order.fullName}</p>

            <p><strong>Mobile:</strong> ${order.mobile}</p>

            <p><strong>Address:</strong> ${order.address}</p>

            <p><strong>City:</strong> ${order.city}</p>

            <p><strong>State:</strong> ${order.state}</p>

            <p><strong>PIN Code:</strong> ${order.pincode}</p>

        </section>

        <section class="confirmation-products">

            <h3>Ordered Products</h3>

            <c:forEach var="item" items="${orderItems}">

                <div class="confirmation-product">

                    <div class="confirmation-product-image">

                        <img
                            src="${pageContext.request.contextPath}/${item.product.imagePath}"
                            alt="${item.product.productName}">

                    </div>

                    <div class="confirmation-product-info">

                        <h4>${item.product.productName}</h4>

                        <p>Quantity: ${item.quantity}</p>

                        <p>Price: ₹${item.price}</p>

                        <p>
                            Subtotal: ₹${item.subtotal}
                        </p>

                    </div>

                </div>

            </c:forEach>

        </section>

        <section class="confirmation-payment">

            <h3>Payment Information</h3>

            <p>
                <strong>Payment Method:</strong>
                ${order.paymentMethod}
            </p>

            <p>
                <strong>Order Date:</strong>
                ${order.orderDate}
            </p>

            <div class="confirmation-total">

                <span>Total Amount</span>

                <strong>₹${order.totalAmount}</strong>

            </div>

        </section>

        <div class="confirmation-actions">

            <a href="${pageContext.request.contextPath}/products"
               class="continue-shopping-btn">
                Continue Shopping
            </a>

        </div>

    </main>

    <footer class="confirmation-footer">
        <p>© 2026 Amazon Clone. All Rights Reserved.</p>
    </footer>

</body>
</html>
