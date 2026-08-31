package com.mvc.service;

import com.mvc.model.User;
import com.mvc.repository.UserRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional
public class UserService {

    private UserRepository repository;

    public UserService(UserRepository repository) {
        super();
        this.repository = repository;
    }

    public User saveUser(User user) {
        return repository.save(user);
    }

    public User checkLogin(String email, String password) {
        return repository.findByEmailAndPassword(email, password).orElse(new User());
    }

    public User getUserByEmail(String email) {
        return repository.findByEmail(email).orElse(new User());
    }

    public java.util.List<User> getAllUsers() {
        return repository.findAll();
    }

    public void deleteUser(Long id) {
        repository.deleteById(id);
    }
}
