package com.example.action;

import com.example.dao.CountryDAO;
import com.example.dao.ProvinceDAO;
import com.example.dao.UserDAO;
import com.example.model.Country;
import com.example.model.Gender;
import com.example.model.Province;
import com.example.model.User;
import com.opensymphony.xwork2.ActionSupport;
import com.opensymphony.xwork2.ModelDriven;

import java.util.List;

public class UserAction extends ActionSupport implements ModelDriven<User> {
    
    private User user = new User();
    private List<Country> countries;
    private List<Province> provinces;
    private List<User> users;
    private String message;
    private String errorMessage;
    
    private CountryDAO countryDAO = new CountryDAO();
    private ProvinceDAO provinceDAO = new ProvinceDAO();
    private UserDAO userDAO = new UserDAO();
    
    // Getters and Setters
    @Override
    public User getModel() {
        return user;
    }
    
    public User getUser() {
        return user;
    }
    
    public void setUser(User user) {
        this.user = user;
    }
    
    public List<Country> getCountries() {
        return countries;
    }
    
    public void setCountries(List<Country> countries) {
        this.countries = countries;
    }
    
    public List<Province> getProvinces() {
        return provinces;
    }
    
    public void setProvinces(List<Province> provinces) {
        this.provinces = provinces;
    }
    
    public List<User> getUsers() {
        return users;
    }
    
    public void setUsers(List<User> users) {
        this.users = users;
    }
    
    public String getMessage() {
        return message;
    }
    
    public void setMessage(String message) {
        this.message = message;
    }
    
    public String getErrorMessage() {
        return errorMessage;
    }
    
    public void setErrorMessage(String errorMessage) {
        this.errorMessage = errorMessage;
    }
    
    // Action Methods
    public String showRegistrationForm() {
        try {
            countries = countryDAO.getAllCountries();
            return SUCCESS;
        } catch (Exception e) {
            errorMessage = "Error loading countries: " + e.getMessage();
            return ERROR;
        }
    }
    
    public String register() {
        try {
            // Validate required fields
            if (user.getName() == null || user.getName().trim().isEmpty()) {
                addFieldError("user.name", "Name is required");
            }
            if (user.getEmail() == null || user.getEmail().trim().isEmpty()) {
                addFieldError("user.email", "Email is required");
            }
            if (user.getPassword() == null || user.getPassword().trim().isEmpty()) {
                addFieldError("user.password", "Password is required");
            }
            
            // Check if email already exists
            if (user.getEmail() != null && userDAO.getUserByEmail(user.getEmail()) != null) {
                addFieldError("user.email", "Email already exists");
            }
            
            if (hasFieldErrors()) {
                countries = countryDAO.getAllCountries();
                if (user.getCountry() != null && user.getCountry().getCountryId() != null) {
                    provinces = provinceDAO.getProvincesByCountryId(user.getCountry().getCountryId());
                }
                return INPUT;
            }
            
            // Save user
            if (userDAO.saveUser(user)) {
                message = "User registered successfully!";
                return SUCCESS;
            } else {
                errorMessage = "Failed to register user. Please try again.";
                countries = countryDAO.getAllCountries();
                return ERROR;
            }
        } catch (Exception e) {
            errorMessage = "Error during registration: " + e.getMessage();
            countries = countryDAO.getAllCountries();
            return ERROR;
        }
    }
    
    public String listUsers() {
        try {
            users = userDAO.getAllUsers();
            return SUCCESS;
        } catch (Exception e) {
            errorMessage = "Error loading users: " + e.getMessage();
            return ERROR;
        }
    }
    
    // Validation method
    @Override
    public void validate() {
        if (user.getName() != null && user.getName().trim().length() < 2) {
            addFieldError("user.name", "Name must be at least 2 characters long");
        }
        
        if (user.getEmail() != null && !user.getEmail().matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
            addFieldError("user.email", "Please enter a valid email address");
        }
        
        if (user.getPassword() != null && user.getPassword().length() < 6) {
            addFieldError("user.password", "Password must be at least 6 characters long");
        }
    }
}
