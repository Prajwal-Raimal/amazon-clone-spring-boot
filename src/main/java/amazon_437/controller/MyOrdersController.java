
package amazon_437.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import amazon_437.model.Order;
import amazon_437.repository.OrderRepository;
import jakarta.servlet.http.HttpSession;

@Controller
public class MyOrdersController {

    @Autowired
    private OrderRepository orderRepository;

    @GetMapping("/my-orders")
    public String myOrders(HttpSession session, Model model) {

        // Check customer login
        Integer customerId = (Integer) session.getAttribute("loginId");

        if (customerId == null) {
            return "redirect:/login";
        }

        // Get orders belonging to logged-in customer
        List<Order> orders =
                orderRepository.findByCustomer_Id(customerId);

        // Send orders to JSP
        model.addAttribute("orders", orders);

        return "my-orders";
    }
}
