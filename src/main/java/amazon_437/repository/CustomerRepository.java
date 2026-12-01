package amazon_437.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import amazon_437.model.Customer;

@Repository
public interface CustomerRepository  extends JpaRepository<Customer,Integer>{

	Customer findByUsernameAndPassword(String username, String password);


}
