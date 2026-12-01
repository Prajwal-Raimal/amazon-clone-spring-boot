
package amazon_437.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import amazon_437.model.Order;
import amazon_437.model.OrderItem;
import amazon_437.repository.OrderItemRepository;
import amazon_437.repository.OrderRepository;
import jakarta.servlet.http.HttpSession;

@Controller
public class OrderConfirmationController {

    @Autowired
    private OrderRepository orderRepository;

    @Autowired
    private OrderItemRepository orderItemRepository;

    @GetMapping("/order-confirmation/{orderId}")
    public String orderConfirmation(
            @PathVariable Integer orderId,
            HttpSession session,
            Model model) {

        // Check customer login
        Integer customerId = (Integer) session.getAttribute("loginId");

        if (customerId == null) {
            return "redirect:/login";
        }

        // Find order belonging to logged-in customer
        Order order = orderRepository
                .findByIdAndCustomer_Id(orderId, customerId)
                .orElse(null);

        if (order == null) {
            return "redirect:/products";
        }

        // Get products belonging to this order
        List<OrderItem> orderItems =
                orderItemRepository.findByOrder_Id(orderId);

        // Send data to JSP
        model.addAttribute("order", order);
        model.addAttribute("orderItems", orderItems);

        return "order-confirmation";
    }
}
