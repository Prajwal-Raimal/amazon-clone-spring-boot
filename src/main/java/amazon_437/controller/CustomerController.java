package amazon_437.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import amazon_437.model.Customer;
import amazon_437.service.CustomerService;
import jakarta.servlet.http.HttpSession;

@Controller
public class CustomerController {

    @Autowired
    CustomerService customerService;


    // Customer Registration
    @PostMapping("/register-customer")
    public String registerCustomer(@ModelAttribute Customer customer,
                                   Model model) {

        Customer cus = customerService.saveCustomer(customer);

        if (cus != null) {
            model.addAttribute("msg", "Register Successful");
            return "login";
        }

        model.addAttribute("msg", "Register Failed");
        return "register";
    }


    // Customer Login
    @PostMapping("/verify-login")
    public String loginCustomer(String username,
                                String password,
                                Model model,
                                HttpSession session) {

        Customer customer =
                customerService.verifyLoginCred(username, password);

        if (customer != null) {

            // Store customer ID in session
            session.setAttribute("loginId", customer.getId());

            // Store complete customer object in session
            session.setAttribute("loggedInCustomer", customer);

            // Check customer role
            if (customer.getUsername().equals("admin")) {
                session.setAttribute("role", "admin");
            } else {
                session.setAttribute("role", "user");
            }

            model.addAttribute("msg",
                    username + " : Login Successful");

            return "home";
        }

        model.addAttribute("msg",
                username + " : Login Failed");

        return "login";
    }


    // View Customer Profile
    @GetMapping("/profile")
    public String showProfile(HttpSession session, Model model) {

        Integer loginId =
                (Integer) session.getAttribute("loginId");

        if (loginId == null) {
            return "redirect:/login";
        }

        Customer customer =
                customerService.getCustomerById(loginId);

        if (customer == null) {
            session.invalidate();
            return "redirect:/login";
        }

        model.addAttribute("customer", customer);

        return "profile";
    }


    // Open Edit Profile Page
    @GetMapping("/editProfile")
    public String editProfile(HttpSession session, Model model) {

        Integer loginId =
                (Integer) session.getAttribute("loginId");

        if (loginId == null) {
            return "redirect:/login";
        }

        Customer customer =
                customerService.getCustomerById(loginId);

        if (customer == null) {
            session.invalidate();
            return "redirect:/login";
        }

        model.addAttribute("customer", customer);

        return "editprofile";
    }


    // Update Customer Profile
    @PostMapping("/updateProfile")
    public String updateProfile(@ModelAttribute Customer customer,
                                HttpSession session) {

        // Get logged-in customer ID
        Integer loginId =
                (Integer) session.getAttribute("loginId");

        if (loginId == null) {
            return "redirect:/login";
        }

        // Fetch existing customer from database
        Customer existingCustomer =
                customerService.getCustomerById(loginId);

        if (existingCustomer == null) {
            session.invalidate();
            return "redirect:/login";
        }

        // Update customer details
        existingCustomer.setFullName(customer.getFullName());
        existingCustomer.setEmail(customer.getEmail());
        existingCustomer.setMobile(customer.getMobile());
        existingCustomer.setUsername(customer.getUsername());
        existingCustomer.setAddress(customer.getAddress());

        // Save updated customer
        Customer savedCustomer =
                customerService.saveCustomer(existingCustomer);

        // Update session with latest customer details
        session.setAttribute("loggedInCustomer", savedCustomer);

        // Redirect to profile page
        return "redirect:/profile";
    }


    // Customer Logout
    @GetMapping("/logout")
    public String logoutCustomer(HttpSession session) {

        session.invalidate();

        return "redirect:/login";
    }
    
    

}