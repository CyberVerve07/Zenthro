<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Zenthor - Order Confirmed</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav class="navbar">
    <a href="${pageContext.request.contextPath}/place-order" class="brand">
        <span class="brand-title">Zenthor</span>
        <span class="brand-sub">Explore <span>Plus</span></span>
    </a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/place-order">Shop &amp; Order</a>
        <a href="${pageContext.request.contextPath}/track-order">Track Order</a>
    </div>
</nav>

<main class="main-wrapper">
    <div class="container">
        <div class="alert alert-success">
            Order placed successfully! Save your Order ID to track your shipment status.
        </div>

        <div class="order-id-card">
            <div>
                <div class="order-id-label">Generated Order ID</div>
                <div class="order-id-value" id="orderIdText"><c:out value="${order.orderId}" /></div>
            </div>
            <button type="button" class="copy-btn" id="copyOrderIdBtn">Copy ID</button>
        </div>

        <table class="details-table">
            <tr>
                <th>Customer Name</th>
                <td><c:out value="${order.customerName}" /></td>
            </tr>
            <tr>
                <th>Mobile Number</th>
                <td><c:out value="${order.mobileNumber}" /></td>
            </tr>
            <tr>
                <th>Product Name</th>
                <td><c:out value="${order.productName}" /></td>
            </tr>
            <tr>
                <th>Quantity</th>
                <td><c:out value="${order.quantity}" /></td>
            </tr>
            <tr>
                <th>Delivery Address</th>
                <td><c:out value="${order.deliveryAddress}" /></td>
            </tr>
            <tr>
                <th>Order Date</th>
                <td><c:out value="${order.orderDate}" /></td>
            </tr>
            <tr>
                <th>Order Status</th>
                <td>
                    <span class="status-badge status-${order.orderStatus}">
                        <c:out value="${order.orderStatus}" />
                    </span>
                </td>
            </tr>
        </table>

        <div class="actions-row">
            <a href="${pageContext.request.contextPath}/track-order?orderId=${order.orderId}" class="btn btn-primary">Track This Order</a>
            <a href="${pageContext.request.contextPath}/place-order" class="btn btn-secondary">Place Another Order</a>
        </div>
    </div>
</main>

<footer class="footer">
    &copy; 2026 Zenthor E-Commerce Order Placement &amp; Status Tracking System
</footer>

<script>
    (function () {
        const copyBtn = document.getElementById("copyOrderIdBtn");
        const orderIdText = document.getElementById("orderIdText");
        if (copyBtn && orderIdText && navigator.clipboard) {
            copyBtn.addEventListener("click", function () {
                navigator.clipboard.writeText(orderIdText.textContent.trim()).then(function () {
                    copyBtn.textContent = "Copied!";
                    setTimeout(function () {
                        copyBtn.textContent = "Copy ID";
                    }, 1800);
                });
            });
        }
    })();
</script>
</body>
</html>
