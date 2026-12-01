
package amazon_437.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import amazon_437.model.CartItem;
import amazon_437.model.Customer;
import amazon_437.model.Order;
import amazon_437.service.CartService;
import amazon_437.service.CustomerService;
import amazon_437.service.OrderService;
import jakarta.servlet.http.HttpSession;

@Controller
public class CheckoutController {

    @Autowired
    private CartService cartService;

    @Autowired
    private CustomerService customerService;

    @Autowired
    private OrderService orderService;

    // Display checkout page
    @GetMapping("/checkout")
    public String checkout(HttpSession session, Model model) {

        Integer customerId = (Integer) session.getAttribute("loginId");

        if (customerId == null) {
            return "redirect:/login";
        }

        Customer customer = customerService.getCustomerById(customerId);

        if (customer == null) {
            session.invalidate();
            return "redirect:/login";
        }

        List<CartItem> cartItems = cartService.getCartItems(customerId);

        if (cartItems == null || cartItems.isEmpty()) {
            return "redirect:/cart";
        }

        double cartTotal = cartService.getCartTotal(customerId);

        model.addAttribute("customer", customer);
        model.addAttribute("cartItems", cartItems);
        model.addAttribute("cartTotal", cartTotal);

        return "checkout";
    }

    // Place order
    @PostMapping("/place-order")
    public String placeOrder(
            @RequestParam String fullName,
            @RequestParam String mobile,
            @RequestParam String address,
            @RequestParam String city,
            @RequestParam String state,
            @RequestParam String pincode,
            @RequestParam String paymentMethod,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Integer customerId = (Integer) session.getAttribute("loginId");

        if (customerId == null) {
            return "redirect:/login";
        }

        // Validate shipping details
        if (fullName.isBlank()
                || mobile.isBlank()
                || address.isBlank()
                || city.isBlank()
                || state.isBlank()
                || pincode.isBlank()) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage", "Please fill in all delivery details.");

            return "redirect:/checkout";
        }

        if (!mobile.matches("[0-9]{10}")) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage", "Enter a valid 10-digit mobile number.");

            return "redirect:/checkout";
        }

        if (!pincode.matches("[0-9]{6}")) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage", "Enter a valid 6-digit PIN code.");

            return "redirect:/checkout";
        }

        if (!"COD".equals(paymentMethod)) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage", "Only Cash on Delivery is currently available.");

            return "redirect:/checkout";
        }

        try {

            Order savedOrder = orderService.placeOrder(
                    customerId,
                    fullName.trim(),
                    mobile.trim(),
                    address.trim(),
                    city.trim(),
                    state.trim(),
                    pincode.trim(),
                    paymentMethod
            );

            redirectAttributes.addFlashAttribute(
                    "successMessage", "Your order has been placed successfully!");

            return "redirect:/order-confirmation/" + savedOrder.getId();

        } catch (RuntimeException e) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage", "Unable to place your order. " + e.getMessage());

            return "redirect:/cart";
        }
    }
}
