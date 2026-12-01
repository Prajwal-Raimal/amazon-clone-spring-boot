
package amazon_437.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import amazon_437.model.CartItem;

@Repository
public interface CartRepository extends JpaRepository<CartItem, Integer> {

	Optional<CartItem> findByCustomer_IdAndProduct_Id(Integer customerId, Integer productId);

	List<CartItem> findByCustomer_Id(Integer customerId);

	Optional<CartItem> findByIdAndCustomer_Id(Integer cartItemId, Integer customerId);
}
