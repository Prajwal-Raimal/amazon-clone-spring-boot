
package amazon_437.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import amazon_437.model.Customer;
import amazon_437.model.Order;
import amazon_437.model.OrderItem;
import amazon_437.service.OrderService;
import jakarta.servlet.http.HttpSession;

@Controller
public class OrderController {

    private final OrderService orderService;

    public OrderController(OrderService orderService) {
        this.orderService = orderService;
    }

    // Display all customer orders
    @GetMapping("/orders")
    public String myOrders(
            HttpSession session,
            Model model) {

        Customer customer =
                (Customer) session.getAttribute("loggedInCustomer");

        if (customer == null) {
            return "redirect:/login";
        }

        List<Order> orders =
                orderService.getCustomerOrders(customer.getId());

        model.addAttribute("orders", orders);

        return "orders";
    }

    // Display individual order details
    @GetMapping("/order-details/{id}")
    public String orderDetails(
            @PathVariable Integer id,
            HttpSession session,
            Model model) {

        Customer customer =
                (Customer) session.getAttribute("loggedInCustomer");

        if (customer == null) {
            return "redirect:/login";
        }

        Order order = orderService.getCustomerOrder(
                id, customer.getId());

        List<OrderItem> items =
                orderService.getOrderItems(order.getId());

        model.addAttribute("order", order);
        model.addAttribute("orderItems", items);

        return "order-details";
    }
}
