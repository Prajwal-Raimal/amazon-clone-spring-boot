<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

	<!DOCTYPE html>
	<html>

	<head>
		<meta charset="UTF-8">
		<title>Login - Amazon Clone</title>

		<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
	</head>

	<body>

		<div class="login-container">

			<div class="login-box">

				<h2>Login</h2>
				<p class="login-subtitle">Welcome back! Please login to your account.</p>

				<form action="/verify-login" method="post">

					<div class="login-input-group">
						<label for="username">Username</label>
						<input type="text" id="username" name="username" placeholder="Enter your username" required>
					</div>

					<div class="login-input-group">
						<label for="password">Password</label>
						<input type="password" id="password" name="password" placeholder="Enter your password" required>
					</div>

					<button type="submit" class="login-submit-btn">
						Login
					</button>

				</form>

				<p class="register-link">
					Don't have an account?
					<a href="/register">Register</a>
				</p>

				<a href="/" class="back-home-link">Back to Home</a>

			</div>

		</div>

	</body>

	</html>