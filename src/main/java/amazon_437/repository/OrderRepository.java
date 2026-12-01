
package amazon_437.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import amazon_437.model.Order;

@Repository
public interface OrderRepository extends JpaRepository<Order, Integer> {

    // Get all orders of a particular customer
    List<Order> findByCustomer_Id(Integer customerId);

    // Get a particular order belonging to a particular customer
    Optional<Order> findByIdAndCustomer_Id(
            Integer orderId, Integer customerId
    );

	List<Order> findByCustomer_IdOrderByOrderDateDesc(Integer customerId);

}
