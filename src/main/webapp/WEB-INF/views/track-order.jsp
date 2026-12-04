<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Zenthor - Track Order</title>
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
                    <a href="${pageContext.request.contextPath}/track-order" class="active">Track Order</a>
                </div>
            </nav>

            <main class="main-wrapper">
                <div class="container container-wide">
                    <div class="page-header">
                        <h1>Track Your Order</h1>
                        <p class="subtitle">Enter your Order ID (for example, ORD1001) to view the latest status.</p>
                    </div>

                    <form class="search-form" action="${pageContext.request.contextPath}/track-order" method="get">
                        <input type="text" name="orderId" placeholder="Enter Order ID (e.g. ORD1001)"
                            value="<c:out value='${searchedOrderId}'/>" required />
                        <button type="submit" class="btn btn-primary">Track Order</button>
                    </form>

                    <c:if test="${not empty errorMessage}">
                        <div class="alert alert-error">
                            <c:out value="${errorMessage}" />
                        </div>
                    </c:if>

                    <c:if test="${not empty notFoundMessage}">
                        <div class="alert alert-warning">
                            <c:out value="${notFoundMessage}" />
                        </div>
                    </c:if>

                    <c:if test="${not empty order}">
                        <c:choose>
                            <c:when test="${order.orderStatus == 'CANCELLED'}">
                                <div class="alert alert-error">
                                    This order has been <strong>CANCELLED</strong>.
                                </div>
                            </c:when>
                            <c:otherwise>
                                <c:set var="stepIndex" value="1" />
                                <c:if test="${order.orderStatus == 'CONFIRMED'}">
                                    <c:set var="stepIndex" value="2" />
                                </c:if>
                                <c:if test="${order.orderStatus == 'PROCESSING'}">
                                    <c:set var="stepIndex" value="3" />
                                </c:if>
                                <c:if test="${order.orderStatus == 'SHIPPED'}">
                                    <c:set var="stepIndex" value="4" />
                                </c:if>
                                <c:if test="${order.orderStatus == 'DELIVERED'}">
                                    <c:set var="stepIndex" value="5" />
                                </c:if>

                                <div class="stepper-wrapper">
                                    <div class="stepper">
                                        <div
                                            class="step ${stepIndex > 1 ? 'completed' : (stepIndex == 1 ? 'active' : '')}">
                                            <div class="step-circle">${stepIndex > 1 ? '&#10003;' : '1'}</div>
                                            <div class="step-label">PLACED</div>
                                        </div>
                                        <div
                                            class="step ${stepIndex > 2 ? 'completed' : (stepIndex == 2 ? 'active' : '')}">
                                            <div class="step-circle">${stepIndex > 2 ? '&#10003;' : '2'}</div>
                                            <div class="step-label">CONFIRMED</div>
                                        </div>
                                        <div
                                            class="step ${stepIndex > 3 ? 'completed' : (stepIndex == 3 ? 'active' : '')}">
                                            <div class="step-circle">${stepIndex > 3 ? '&#10003;' : '3'}</div>
                                            <div class="step-label">PROCESSING</div>
                                        </div>
                                        <div
                                            class="step ${stepIndex > 4 ? 'completed' : (stepIndex == 4 ? 'active' : '')}">
                                            <div class="step-circle">${stepIndex > 4 ? '&#10003;' : '4'}</div>
                                            <div class="step-label">SHIPPED</div>
                                        </div>
                                        <div class="step ${stepIndex == 5 ? 'completed active' : ''}">
                                            <div class="step-circle">${stepIndex == 5 ? '&#10003;' : '5'}</div>
                                            <div class="step-label">DELIVERED</div>
                                        </div>
                                    </div>
                                </div>
                            </c:otherwise>
                        </c:choose>

                        <table class="details-table">
                            <tr>
                                <th>Order ID</th>
                                <td><strong>
                                        <c:out value="${order.orderId}" />
                                    </strong></td>
                            </tr>
                            <tr>
                                <th>Current Status</th>
                                <td>
                                    <span class="status-badge status-${order.orderStatus}">
                                        <c:out value="${order.orderStatus}" />
                                    </span>
                                </td>
                            </tr>
                            <tr>
                                <th>Customer Name</th>
                                <td>
                                    <c:out value="${order.customerName}" />
                                </td>
                            </tr>
                            <tr>
                                <th>Mobile Number</th>
                                <td>
                                    <c:out value="${order.mobileNumber}" />
                                </td>
                            </tr>
                            <tr>
                                <th>Product Name</th>
                                <td>
                                    <c:out value="${order.productName}" />
                                </td>
                            </tr>
                            <tr>
                                <th>Quantity</th>
                                <td>
                                    <c:out value="${order.quantity}" />
                                </td>
                            </tr>
                            <tr>
                                <th>Delivery Address</th>
                                <td>
                                    <c:out value="${order.deliveryAddress}" />
                                </td>
                            </tr>
                            <tr>
                                <th>Order Date</th>
                                <td>
                                    <c:out value="${order.orderDate}" />
                                </td>
                            </tr>
                        </table>
                    </c:if>
                </div>
            </main>

            <footer class="footer">
                &copy; 2026 Zenthor E-Commerce Order Placement &amp; Status Tracking System
            </footer>
        </body>

        </html>