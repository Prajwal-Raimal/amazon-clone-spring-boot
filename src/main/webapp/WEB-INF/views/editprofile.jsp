<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Profile - Amazon Clone</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <!-- Header -->
    <header class="edit-profile-header">

        <div class="edit-profile-logo">
            <a href="${pageContext.request.contextPath}/home">
                amazon<span>.in</span>
            </a>
        </div>

        <h2>Edit Profile</h2>

        <a href="${pageContext.request.contextPath}/profile"
           class="edit-profile-home-btn">
            Back to Profile
        </a>

    </header>


    <!-- Edit Profile Section -->
    <section class="edit-profile-container">

        <div class="edit-profile-card">

            <div class="edit-profile-icon">
                👤
            </div>

            <h2>Edit Your Personal Information</h2>

            <p class="edit-profile-subtitle">
                Update your account details below
            </p>


            <!-- Edit Form -->
            <form action="/updateProfile"
                  method="post">

                <input type="hidden" name="id" value="${customer.id}">


                <!-- Full Name -->
                <div class="edit-profile-input-group">
                    <label for="fullName">Full Name</label>

                    <input type="text"
                           id="fullName"
                           name="fullName"
                           value="${customer.fullName}"
                           placeholder="Enter your full name"
                           required>
                </div>


                <!-- Email -->
                <div class="edit-profile-input-group">
                    <label for="email">Email Address</label>

                    <input type="email"
                           id="email"
                           name="email"
                           value="${customer.email}"
                           placeholder="Enter your email"
                           required>
                </div>


                <!-- Mobile -->
                <div class="edit-profile-input-group">
                    <label for="mobile">Mobile Number</label>

                    <input type="tel"
                           id="mobile"
                           name="mobile"
                           value="${customer.mobile}"
                           placeholder="Enter your mobile number"
                           required>
                </div>


                <!-- Username -->
                <div class="edit-profile-input-group">
                    <label for="username">Username</label>

                    <input type="text"
                           id="username"
                           name="username"
                           value="${customer.username}"
                           placeholder="Enter your username"
                           required>
                </div>


                <!-- Address -->
                <div class="edit-profile-input-group">
                    <label for="address">Address</label>

                    <textarea id="address"
                              name="address"
                              rows="4"
                              placeholder="Enter your address"
                              required>${customer.address}</textarea>
                </div>


                <!-- Buttons -->
                <div class="edit-profile-buttons">

                    <button type="submit"
                            class="save-profile-btn">
                        Save Changes
                    </button>

                    <a href="${pageContext.request.contextPath}/profile"
                       class="cancel-profile-btn">
                        Cancel
                    </a>

                </div>

            </form>

        </div>

    </section>


    <!-- Footer -->
    <footer class="edit-profile-footer">
        © 2026 Amazon Clone. All Rights Reserved.
    </footer>

</body>
</html>