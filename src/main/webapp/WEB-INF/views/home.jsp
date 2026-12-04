<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Zenthor - Order Placement &amp; Status Tracking</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav class="navbar">
    <a href="${pageContext.request.contextPath}/" class="brand">Zenthor Orders</a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/" class="active">Home</a>
        <a href="${pageContext.request.contextPath}/place-order">Place Order</a>
        <a href="${pageContext.request.contextPath}/track-order">Track Order</a>
    </div>
</nav>

<header class="hero">
    <h1>Zenthor Order Portal</h1>
    <p>Place your order in seconds and track its real-time status anytime using your unique Order ID.</p>
    <div class="hero-actions">
        <a href="${pageContext.request.contextPath}/place-order" class="btn btn-white">Place an Order</a>
        <a href="${pageContext.request.contextPath}/track-order" class="btn btn-outline">Track Order Status</a>
    </div>
</header>

<main class="cards-section">
    <section class="card">
        <div>
            <h2>Place a New Order</h2>
            <p>Enter your customer details, product name, quantity, and delivery address to receive an instant Order ID.</p>
        </div>
        <a href="${pageContext.request.contextPath}/place-order" class="btn-primary">Go to Order Form</a>
    </section>

    <section class="card">
        <div>
            <h2>Track Existing Order</h2>
            <p>Already placed an order? Enter your Order ID (for example, ORD1001) to view your current order status.</p>
        </div>
        <a href="${pageContext.request.contextPath}/track-order" class="btn-primary">Track Now</a>
    </section>
</main>

<footer class="footer">
    &copy; 2026 Zenthor E-Commerce Order Placement &amp; Status Tracking System
</footer>
</body>
</html>
