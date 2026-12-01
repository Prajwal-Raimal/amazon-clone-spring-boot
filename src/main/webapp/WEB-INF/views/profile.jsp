<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Profile - Amazon Clone</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <!-- Header -->
    <header class="profile-header">

        <div class="profile-logo">
            <a href="${pageContext.request.contextPath}/home">
                amazon<span>.in</span>
            </a>
        </div>

        <h2>My Profile</h2>

        <a href="/home"
           class="profile-home-btn">
            Back to Home
        </a>

    </header>


    <!-- Profile Section -->
    <section class="profile-container">

        <div class="profile-card">

            <div class="profile-icon">
                <span>👤</span>
            </div>

            <h2>Personal Information</h2>

            <p class="profile-subtitle">
                Manage your Amazon account details
            </p>


            <!-- Customer Details -->
            <div class="profile-details">

                <div class="profile-detail-item">
                    <label>Full Name</label>
                    <p>${customer.fullName}</p>
                </div>

                <div class="profile-detail-item">
                    <label>Email Address</label>
                    <p>${customer.email}</p>
                </div>

                <div class="profile-detail-item">
                    <label>Mobile Number</label>
                    <p>${customer.mobile}</p>
                </div>

                <div class="profile-detail-item">
                    <label>Username</label>
                    <p>${customer.username}</p>
                </div>

                <div class="profile-detail-item profile-address">
                    <label>Address</label>
                    <p>${customer.address}</p>
                </div>

            </div>


            <!-- Profile Buttons -->
            <div class="profile-actions">

                <a href="/editProfile"
                   class="profile-edit-btn">
                    Edit Profile
                </a>

                <a href="${pageContext.request.contextPath}/home"
                   class="profile-back-btn">
                    Continue Shopping
                </a>

            </div>

        </div>

    </section>


    <!-- Footer -->
    <footer class="profile-footer">
        © 2026 Amazon Clone. All Rights Reserved.
    </footer>

</body>
</html>