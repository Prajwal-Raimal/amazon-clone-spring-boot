package amazon_437.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import amazon_437.model.Product;
import amazon_437.repository.ProductRepository;

@Service
public class ProductService {

	@Autowired
	ProductRepository productRepository;

	public List<Product> getAllProductsService() {
		List<Product> allProducts=productRepository.findAll();
		return allProducts;
	}
	
	
}
