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
import amazon_437.service.CartService;
import jakarta.servlet.http.HttpSession;

@Controller
public class CartController {

	@Autowired
	CartService cartService;

//	Add products to cart
	@PostMapping("/add-to-cart")
	public String addToCart(@RequestParam Integer productId, HttpSession session,
			RedirectAttributes redirectAttributes) {
		Integer customerId = (Integer) session.getAttribute("loginId");

		if (customerId == null) {
			return "redirect:/login";
		}

		cartService.addToCart(customerId, productId);

		redirectAttributes.addFlashAttribute("msg", "product added to cart successfully");

		return "redirect:/cart";
	}

	@GetMapping("/cart")
	public String viewCart(HttpSession session, Model model) {
		Integer customerId = (Integer) session.getAttribute("loginId");
		if (customerId == null) {
			return "redirect:/login";
		}

		List<CartItem> cartItems = cartService.getCartItems(customerId);
		double cartTotal = cartService.getCartTotal(customerId);
		model.addAttribute("cartItems", cartItems);
		model.addAttribute("cartTotal", cartTotal);

		return "cart";
	}

	@PostMapping("/remove-cart-item")
	public String removeFromCart(@RequestParam Integer cartItemId, HttpSession session,
			RedirectAttributes redirectAttributes) {
		Integer customerId = (Integer) session.getAttribute("loginId");

		if (customerId == null) {
			return "redirect:/login";
		}

		cartService.removeCartItem(cartItemId, customerId);
		redirectAttributes.addFlashAttribute("msg", "Product removed from cart!");

		return "redirect:/cart";
	}
}
