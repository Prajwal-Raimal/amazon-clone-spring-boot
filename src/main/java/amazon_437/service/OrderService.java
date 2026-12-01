
package amazon_437.service;

import java.time.LocalDateTime;
import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import amazon_437.model.CartItem;
import amazon_437.model.Customer;
import amazon_437.model.Order;
import amazon_437.model.OrderItem;
import amazon_437.repository.CartRepository;
import amazon_437.repository.CustomerRepository;
import amazon_437.repository.OrderItemRepository;
import amazon_437.repository.OrderRepository;

@Service
public class OrderService {

    private final OrderRepository orderRepository;
    private final OrderItemRepository orderItemRepository;
    private final CustomerRepository customerRepository;
    private final CartRepository cartRepository;

    public OrderService(
            OrderRepository orderRepository,
            OrderItemRepository orderItemRepository,
            CustomerRepository customerRepository,
            CartRepository cartRepository) {

        this.orderRepository = orderRepository;
        this.orderItemRepository = orderItemRepository;
        this.customerRepository = customerRepository;
        this.cartRepository = cartRepository;
    }

    // Place Order
    @Transactional
    public Order placeOrder(
            Integer customerId,
            String fullName,
            String mobile,
            String address,
            String city,
            String state,
            String pincode,
            String paymentMethod) {

        Customer customer = customerRepository
                .findById(customerId)
                .orElseThrow(() ->
                    new RuntimeException("Customer not found"));

        List<CartItem> cartItems =
                cartRepository.findByCustomer_Id(customerId);

        if (cartItems.isEmpty()) {
            throw new RuntimeException("Cart is empty");
        }

        Order order = new Order();

        order.setCustomer(customer);
        order.setFullName(fullName);
        order.setMobile(mobile);
        order.setAddress(address);
        order.setCity(city);
        order.setState(state);
        order.setPincode(pincode);
        order.setPaymentMethod(paymentMethod);
        order.setOrderStatus("PLACED");
        order.setOrderDate(LocalDateTime.now());

        double totalAmount = 0;

        for (CartItem item : cartItems) {
            double price = item.getProduct().getPrice();
            totalAmount += price * item.getQuantity();
        }

        order.setTotalAmount(totalAmount);

        Order savedOrder = orderRepository.save(order);

        for (CartItem item : cartItems) {

            OrderItem orderItem = new OrderItem();

            double price = item.getProduct().getPrice();
            double subtotal = price * item.getQuantity();

            orderItem.setOrder(savedOrder);
            orderItem.setProduct(item.getProduct());
            orderItem.setQuantity(item.getQuantity());
            orderItem.setPrice(price);
            orderItem.setSubtotal(subtotal);

            orderItemRepository.save(orderItem);
        }

        cartRepository.deleteAll(cartItems);

        return savedOrder;
    }

    // Get all customer orders
    public List<Order> getCustomerOrders(Integer customerId) {

        return orderRepository
                .findByCustomer_IdOrderByOrderDateDesc(customerId);
    }

    // Get one order belonging to the customer
    public Order getCustomerOrder(
            Integer orderId, Integer customerId) {

        return orderRepository
                .findByIdAndCustomer_Id(orderId, customerId)
                .orElseThrow(() ->
                    new RuntimeException("Order not found"));
    }

    // Get items of a particular order
    public List<OrderItem> getOrderItems(Integer orderId) {

        return orderItemRepository.findByOrder_Id(orderId);
    }
}
