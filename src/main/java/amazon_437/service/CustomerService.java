package amazon_437.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import amazon_437.model.Customer;
import amazon_437.repository.CustomerRepository;

@Service
public class CustomerService {

	@Autowired
	CustomerRepository customerRepository;

	public Customer saveCustomer(Customer customer) {
		return customerRepository.save(customer);
	}

	public Customer verifyLoginCred(String username, String password) {
		return customerRepository.findByUsernameAndPassword(username, password);
	}

	public Customer getCustomerById(int id) {
		return customerRepository.findById(id).orElse(null);
	}
}
