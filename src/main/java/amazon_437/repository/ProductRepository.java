package amazon_437.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import amazon_437.model.Product;

@Repository
public interface ProductRepository extends JpaRepository<Product,Integer>{

}
