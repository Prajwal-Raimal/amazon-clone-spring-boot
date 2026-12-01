
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - Amazon Clone</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <div class="register-container">

        <div class="register-box">

            <h2>Create Account</h2>

            <p class="register-subtitle">
                Register to start shopping with us.
            </p>

            <form action="${pageContext.request.contextPath}/register-customer"
                  method="post">

                <!-- Full Name -->
                <div class="register-input-group">

                    <label for="fullName">Full Name</label>

                    <input type="text"
                           id="fullName"
                           name="fullName"
                           placeholder="Enter your full name"
                           required>

                </div>

                <!-- Email -->
                <div class="register-input-group">

                    <label for="email">Email</label>

                    <input type="email"
                           id="email"
                           name="email"
                           placeholder="Enter your email"
                           required>

                </div>

                <!-- Mobile Number -->
                <div class="register-input-group">

                    <label for="mobile">Mobile Number</label>

                    <input type="tel"
                           id="mobile"
                           name="mobile"
                           placeholder="Enter your mobile number"
                           pattern="[0-9]{10}"
                           maxlength="10"
                           required>

                </div>

                <!-- Username -->
                <div class="register-input-group">

                    <label for="username">Username</label>

                    <input type="text"
                           id="username"
                           name="username"
                           placeholder="Choose a username"
                           required>

                </div>

                <!-- Address -->
                <div class="register-input-group">

                    <label for="address">Address</label>

                    <textarea id="address"
                              name="address"
                              placeholder="Enter your full address"
                              rows="3"
                              required></textarea>

                </div>

                <!-- Password -->
                <div class="register-input-group">

                    <label for="password">Password</label>

                    <input type="password"
                           id="password"
                           name="password"
                           placeholder="Create your password"
                           required>

                </div>

                <!-- Submit Button -->
                <button type="submit" class="register-submit-btn">
                    Create Account
                </button>

            </form>

            <p class="login-link">
                Already have an account?
                <a href="${pageContext.request.contextPath}/login">Login</a>
            </p>

            <a href="${pageContext.request.contextPath}/" class="back-home-link">
                Back to Home
            </a>

        </div>

    </div>

</body>
</html>
