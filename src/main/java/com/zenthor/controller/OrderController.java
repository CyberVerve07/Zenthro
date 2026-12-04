package com.zenthor.controller;

import com.zenthor.entity.Order;
import com.zenthor.service.OrderService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

/**
 * Spring MVC controller handling order placement and order status tracking.
 */
@Controller
public class OrderController {

    private final OrderService orderService;

    public OrderController(OrderService orderService) {
        this.orderService = orderService;
    }

    @GetMapping("/")
    public String home() {
        return "redirect:/place-order";
    }

    @GetMapping("/place-order")
    public String showPlaceOrderForm(Model model) {
        model.addAttribute("order", new Order());
        return "place-order";
    }

    @PostMapping("/place-order")
    public String submitOrder(
            @ModelAttribute("order") Order order,
            BindingResult bindingResult,
            Model model) {
        if (bindingResult.hasErrors()) {
            model.addAttribute("errorMessage", "Please enter valid order details. Quantity must be a whole number greater than zero.");
            return "place-order";
        }

        try {
            Order savedOrder = orderService.placeOrder(order);
            model.addAttribute("order", savedOrder);
            return "order-success";
        } catch (IllegalArgumentException ex) {
            model.addAttribute("errorMessage", ex.getMessage());
            return "place-order";
        } catch (Exception ex) {
            model.addAttribute("errorMessage", "Unable to place order right now. Please try again.");
            return "place-order";
        }
    }

    @GetMapping("/track-order")
    public String trackOrder(
            @RequestParam(value = "orderId", required = false) String orderId,
            Model model) {
        if (orderId != null) {
            model.addAttribute("searchedOrderId", orderId.trim());
            try {
                Order order = orderService.getOrderById(orderId);
                if (order != null) {
                    model.addAttribute("order", order);
                } else {
                    model.addAttribute("notFoundMessage", "Order ID not found.");
                }
            } catch (IllegalArgumentException ex) {
                model.addAttribute("errorMessage", ex.getMessage());
            } catch (Exception ex) {
                model.addAttribute("errorMessage", "Unable to retrieve order status right now. Please try again.");
            }
        }
        return "track-order";
    }
}
