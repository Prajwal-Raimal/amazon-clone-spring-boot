
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Checkout | Amazon Clone</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

</head>

<body>

    <!-- Header -->

    <header class="checkout-header">

        <h1>Amazon Clone</h1>

        <nav>

            <a href="${pageContext.request.contextPath}/home">Home</a>

            <a href="${pageContext.request.contextPath}/products">Products</a>

            <a href="${pageContext.request.contextPath}/cart">My Cart</a>

            <a href="${pageContext.request.contextPath}/logout">Logout</a>

        </nav>

    </header>


    <!-- Main Checkout Container -->

    <div class="checkout-container">

        <h2>Checkout</h2>

        <div class="checkout-content">


            <!-- Checkout Form -->

            <form action="${pageContext.request.contextPath}/place-order"
                  method="post"
                  class="checkout-form">


                <!-- Shipping Address -->

                <section class="shipping-section">

                    <h3>1. Shipping Address</h3>

                    <div class="form-group">

                        <label for="fullName">Full Name</label>

                        <input type="text"
                               id="fullName"
                               name="fullName"
                               value="${customer.username}"
                               required>

                    </div>


                    <div class="form-group">

                        <label for="mobile">Mobile Number</label>

                        <input type="tel"
                               id="mobile"
                               name="mobile"
                               pattern="[0-9]{10}"
                               maxlength="10"
                               placeholder="Enter mobile number"
                               required>

                    </div>


                    <div class="form-group">

                        <label for="address">
                            House / Building / Street Address
                        </label>

                        <textarea id="address"
                                  name="address"
                                  rows="3"
                                  placeholder="Enter complete address"
                                  required></textarea>

                    </div>


                    <div class="form-group">

                        <label for="city">City</label>

                        <input type="text"
                               id="city"
                               name="city"
                               placeholder="Enter city"
                               required>

                    </div>


                    <div class="form-group">

                        <label for="state">State</label>

                        <input type="text"
                               id="state"
                               name="state"
                               placeholder="Enter state"
                               required>

                    </div>


                    <div class="form-group">

                        <label for="pincode">PIN Code</label>

                        <input type="text"
                               id="pincode"
                               name="pincode"
                               pattern="[0-9]{6}"
                               maxlength="6"
                               placeholder="Enter 6-digit PIN code"
                               required>

                    </div>

                </section>


                <!-- Payment Method -->

                <section class="payment-section">

                    <h3>2. Select Payment Method</h3>

                    <div class="payment-option">

                        <input type="radio"
                               id="cod"
                               name="paymentMethod"
                               value="COD"
                               checked
                               required>

                        <label for="cod">
                            Cash on Delivery
                        </label>

                    </div>

                    <p class="payment-note">
                        Pay when your order is delivered.
                    </p>


                    <div class="payment-option">

                        <input type="radio"
                               id="upi"
                               name="paymentMethod"
                               value="UPI">

                        <label for="upi">
                            UPI Payment
                        </label>

                    </div>

                    <p class="payment-note">
                        UPI gateway integration will be added later.
                    </p>

                </section>


                <!-- Place Order Button -->

                <section class="place-order-section">

                    <button type="submit"
                            class="place-order-btn">

                        Place Order

                    </button>

                    <p class="order-note">
                        Please verify your delivery details before placing your order.
                    </p>

                </section>


            </form>


            <!-- Order Summary -->

            <section class="checkout-products-section">

                <h3>3. Order Summary</h3>

                <c:forEach var="item" items="${cartItems}">

                    <div class="checkout-product">

                        <div class="checkout-product-image">

                            <img
                                src="${pageContext.request.contextPath}/${item.product.imagePath}"
                                alt="${item.product.productName}">

                        </div>


                        <div class="checkout-product-details">

                            <h4>${item.product.productName}</h4>

                            <p>
                                Category: ${item.product.category}
                            </p>

                            <p>
                                Price: ₹${item.product.price}
                            </p>

                            <p>
                                Quantity: ${item.quantity}
                            </p>

                            <p class="checkout-subtotal">

                                Subtotal:

                                ₹${item.product.price * item.quantity}

                            </p>

                        </div>

                    </div>

                </c:forEach>


                <!-- Final Order Summary -->

                <div class="final-summary">

                    <h3>Order Total</h3>

                    <div class="summary-row">

                        <span>Total Products</span>

                        <span>${cartItems.size()}</span>

                    </div>


                    <div class="summary-row">

                        <span>Subtotal</span>

                        <span>₹${cartTotal}</span>

                    </div>


                    <hr>


                    <div class="summary-total">

                        <span>Total Amount</span>

                        <span>₹${cartTotal}</span>

                    </div>

                </div>

            </section>


        </div>

    </div>


    <!-- Footer -->

    <footer class="checkout-footer">

        <p>© 2026 Amazon Clone. All Rights Reserved.</p>

    </footer>


</body>

</html>
