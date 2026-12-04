package com.zenthor.service;

import com.zenthor.dao.OrderDao;
import com.zenthor.entity.Order;
import java.time.LocalDate;
import java.util.concurrent.ThreadLocalRandom;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Service layer for order validation, ID generation, placement, and tracking.
 */
@Service
@Transactional
public class OrderService {

    private final OrderDao orderDao;

    public OrderService(OrderDao orderDao) {
        this.orderDao = orderDao;
    }

    public Order placeOrder(Order order) {
        if (order == null) {
            throw new IllegalArgumentException("Order details are required.");
        }

        String customerName = trimToNull(order.getCustomerName());
        String mobileNumber = trimToNull(order.getMobileNumber());
        String productName = trimToNull(order.getProductName());
        Integer quantity = order.getQuantity();
        String deliveryAddress = trimToNull(order.getDeliveryAddress());

        if (customerName == null) {
            throw new IllegalArgumentException("Customer name is required.");
        }
        if (customerName.length() > 100) {
            throw new IllegalArgumentException("Customer name must not exceed 100 characters.");
        }
        if (mobileNumber == null) {
            throw new IllegalArgumentException("Mobile number is required.");
        }
        if (!mobileNumber.matches("\\d{10,15}")) {
            throw new IllegalArgumentException("Mobile number must contain 10 to 15 digits.");
        }
        if (productName == null) {
            throw new IllegalArgumentException("Product name is required.");
        }
        if (productName.length() > 150) {
            throw new IllegalArgumentException("Product name must not exceed 150 characters.");
        }
        if (quantity == null || quantity <= 0) {
            throw new IllegalArgumentException("Quantity must be greater than zero.");
        }
        if (deliveryAddress == null) {
            throw new IllegalArgumentException("Delivery address is required.");
        }
        if (deliveryAddress.length() > 500) {
            throw new IllegalArgumentException("Delivery address must not exceed 500 characters.");
        }

        order.setCustomerName(customerName);
        order.setMobileNumber(mobileNumber);
        order.setProductName(productName);
        order.setDeliveryAddress(deliveryAddress);
        order.setOrderId(generateUniqueOrderId());
        order.setOrderDate(LocalDate.now());
        order.setOrderStatus(Order.STATUS_PLACED);

        orderDao.saveOrder(order);
        return order;
    }

    @Transactional(readOnly = true)
    public Order getOrderById(String orderId) {
        String trimmedId = trimToNull(orderId);
        if (trimmedId == null) {
            throw new IllegalArgumentException("Please enter an Order ID.");
        }
        return orderDao.findByOrderId(trimmedId);
    }

    private String generateUniqueOrderId() {
        String candidate;
        do {
            int number = ThreadLocalRandom.current().nextInt(1000, 1_000_000);
            candidate = "ORD" + number;
        } while (orderDao.existsByOrderId(candidate));
        return candidate;
    }

    private String trimToNull(String value) {
        if (value == null) {
            return null;
        }
        String trimmed = value.trim();
        return trimmed.isEmpty() ? null : trimmed;
    }
}
