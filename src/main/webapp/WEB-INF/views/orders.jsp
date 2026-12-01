
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Orders | Amazon</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <!-- Header -->
    <header class="amazon-header">
        <div class="amazon-logo">
            <a href="${pageContext.request.contextPath}/">
                amazon
            </a>
        </div>

        <nav class="amazon-nav">
            <a href="${pageContext.request.contextPath}/products">
                Home
            </a>

            <a href="${pageContext.request.contextPath}/cart">
                Cart
            </a>

            <a href="${pageContext.request.contextPath}/my-orders">
                My Orders
            </a>

            <a href="${pageContext.request.contextPath}/profile">
                Profile
            </a>
        </nav>
    </header>


    <!-- Orders Section -->
    <main class="my-orders-container">

        <div class="my-orders-header">
            <h1>Your Orders</h1>
            <p>View and manage your previous orders.</p>
        </div>


        <!-- When Orders Are Available -->
        <c:if test="${not empty orders}">

            <div class="orders-list">

                <c:forEach var="order" items="${orders}">

                    <div class="order-card">

                        <div class="order-card-header">

                            <div>
                                <span class="order-label">ORDER PLACED</span>
                                <p>
                                    <c:out value="${order.orderDate}" />
                                </p>
                            </div>

                            <div>
                                <span class="order-label">ORDER ID</span>
                                <p>#<c:out value="${order.id}" /></p>
                            </div>

                            <div>
                                <span class="order-label">ORDER TOTAL</span>
                                <p>
                                    ₹<c:out value="${order.totalAmount}" />
                                </p>
                            </div>

                        </div>


                        <div class="order-card-body">

                            <div class="order-details">

                                <h3>Order Details</h3>

                                <p>
                                    <strong>Customer Name:</strong>
                                    <c:out value="${order.fullName}" />
                                </p>

                                <p>
                                    <strong>Payment Method:</strong>
                                    <c:out value="${order.paymentMethod}" />
                                </p>

                                <p>
                                    <strong>Order Status:</strong>

                                    <span class="order-status">
                                        <c:out value="${order.orderStatus}" />
                                    </span>
                                </p>

                            </div>


                            <div class="order-action">

                                <a class="view-order-btn"
                                   href="${pageContext.request.contextPath}/order-confirmation/${order.id}">
                                    View Order
                                </a>

                            </div>

                        </div>

                    </div>

                </c:forEach>

            </div>

        </c:if>


        <!-- When No Orders Are Available -->
        <c:if test="${empty orders}">

            <div class="empty-orders">

                <div class="empty-orders-icon">📦</div>

                <h2>No Orders Yet</h2>

                <p>
                    You haven't placed any orders yet.
                    Start shopping and your orders will appear here.
                </p>

                <a href="${pageContext.request.contextPath}/products"
                   class="shop-now-btn">
                    Start Shopping
                </a>

            </div>

        </c:if>

    </main>


    <!-- Footer -->
    <footer class="amazon-footer">
        <p>© 2026 Amazon Clone. All Rights Reserved.</p>
    </footer>

</body>
</html>
