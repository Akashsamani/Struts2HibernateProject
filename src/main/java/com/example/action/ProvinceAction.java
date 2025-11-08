package com.example.action;

import com.example.dao.ProvinceDAO;
import com.example.model.Province;
import com.opensymphony.xwork2.ActionSupport;

import java.util.List;

public class ProvinceAction extends ActionSupport {
    
    private Long countryId;
    private List<Province> provinces;
    private String message;
    private String errorMessage;
    
    private ProvinceDAO provinceDAO = new ProvinceDAO();
    
    // Getters and Setters
    public Long getCountryId() {
        return countryId;
    }
    
    public void setCountryId(Long countryId) {
        this.countryId = countryId;
    }
    
    public List<Province> getProvinces() {
        return provinces;
    }
    
    public void setProvinces(List<Province> provinces) {
        this.provinces = provinces;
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
    public String getProvincesByCountry() {
        try {
            if (countryId != null) {
                provinces = provinceDAO.getProvincesByCountryId(countryId);
                message = "Provinces loaded successfully";
                return SUCCESS;
            } else {
                errorMessage = "Country ID is required";
                return ERROR;
            }
        } catch (Exception e) {
            errorMessage = "Error loading provinces: " + e.getMessage();
            return ERROR;
        }
    }
}
