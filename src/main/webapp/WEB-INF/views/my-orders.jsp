
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Orders | Amazon Clone</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <header class="my-orders-header">

        <h1>Amazon Clone</h1>

        <nav>
            <a href="${pageContext.request.contextPath}/home">Home</a>
            <a href="${pageContext.request.contextPath}/products">Products</a>
            <a href="${pageContext.request.contextPath}/cart">My Cart</a>
            <a href="${pageContext.request.contextPath}/logout">Logout</a>
        </nav>

    </header>

    <main class="my-orders-container">

        <h2>My Orders</h2>

        <p class="orders-description">
            View your previous purchases and order details.
        </p>

        <c:choose>

            <c:when test="${empty orders}">

                <div class="empty-orders">

                    <h3>No Orders Found</h3>

                    <p>You haven't placed any orders yet.</p>

                    <a href="${pageContext.request.contextPath}/products"
                       class="shop-now-btn">
                        Start Shopping
                    </a>

                </div>

            </c:when>

            <c:otherwise>

                <c:forEach var="order" items="${orders}">

                    <div class="order-card">

                        <div class="order-card-header">

                            <div>
                                <span>Order ID</span>
                                <h3>#${order.id}</h3>
                            </div>

                            <div>
                                <span>Order Date</span>
                                <p>${order.orderDate}</p>
                            </div>

                            <div>
                                <span>Order Status</span>
                                <p class="order-status">
                                    ${order.orderStatus}
                                </p>
                            </div>

                        </div>

                        <div class="order-card-details">

                            <p>
                                <strong>Payment:</strong>
                                ${order.paymentMethod}
                            </p>

                            <p>
                                <strong>Delivery Name:</strong>
                                ${order.fullName}
                            </p>

                            <p>
                                <strong>Total Amount:</strong>
                                ₹${order.totalAmount}
                            </p>

                        </div>

                        <div class="order-card-footer">

                            <a href="${pageContext.request.contextPath}/order-confirmation/${order.id}"
                               class="view-order-btn">
                                View Order Details
                            </a>

                        </div>

                    </div>

                </c:forEach>

            </c:otherwise>

        </c:choose>

    </main>

    <footer class="my-orders-footer">
        <p>© 2026 Amazon Clone. All Rights Reserved.</p>
    </footer>

</body>
</html>
