package amazon_437.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import amazon_437.model.CartItem;
import amazon_437.model.Customer;
import amazon_437.model.Product;
import amazon_437.repository.CartRepository;
import amazon_437.repository.CustomerRepository;
import amazon_437.repository.ProductRepository;

@Service
public class CartService {

	@Autowired
	CartRepository cartRepository;

	@Autowired
	CustomerRepository customerRepository;

	@Autowired
	ProductRepository productRepository;

	// Add product to cart
	@Transactional
	public void addToCart(Integer customerId, Integer productId) {

		Customer customer = customerRepository.findById(customerId)
				.orElseThrow(() -> new RuntimeException("Customer not found"));

		Product product = productRepository.findById(productId)
				.orElseThrow(() -> new RuntimeException("Product not found"));

		// Check whether product already exists in cart
		CartItem existingItem = cartRepository.findByCustomer_IdAndProduct_Id(customerId, productId).orElse(null);

		if (existingItem != null) {

			// Increase existing quantity
			existingItem.setQuantity(existingItem.getQuantity() + 1);

			cartRepository.save(existingItem);

		} else {

			// Create new cart item
			CartItem cartItem = new CartItem();

			cartItem.setCustomer(customer);
			cartItem.setProduct(product);
			cartItem.setQuantity(1);

			cartRepository.save(cartItem);
		}
	}

	// Get all cart items of a customer
	public List<CartItem> getCartItems(Integer customerId) {

		return cartRepository.findByCustomer_Id(customerId);
	}

	// Remove cart item
	public void removeCartItem(Integer cartItemId, Integer customerId) {

		CartItem cartItem = cartRepository.findByIdAndCustomer_Id(cartItemId, customerId).orElse(null);

		if (cartItem != null) {
			cartRepository.delete(cartItem);
		}
	}

	// Calculate total cart amount
	public double getCartTotal(Integer customerId) {

		List<CartItem> cartItems = getCartItems(customerId);

		double total = 0;

		for (CartItem item : cartItems) {

			double price = item.getProduct().getPrice();

			int quantity = item.getQuantity();

			total = total + (price * quantity);
		}

		return total;
	}
}
