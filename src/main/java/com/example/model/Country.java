package com.example.model;

import javax.persistence.*;
import java.util.List;
import java.util.ArrayList;

@Entity
@Table(name = "countries")
public class Country {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "country_id")
    private Long countryId;
    
    @Column(name = "name", nullable = false, unique = true)
    private String name;
    
    @Column(name = "code", length = 3)
    private String code;
    
    @OneToMany(mappedBy = "country", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Province> provinces = new ArrayList<>();
    
    // Constructors
    public Country() {}
    
    public Country(String name, String code) {
        this.name = name;
        this.code = code;
    }
    
    // Getters and Setters
    public Long getCountryId() {
        return countryId;
    }
    
    public void setCountryId(Long countryId) {
        this.countryId = countryId;
    }
    
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public String getCode() {
        return code;
    }
    
    public void setCode(String code) {
        this.code = code;
    }
    
    public List<Province> getProvinces() {
        return provinces;
    }
    
    public void setProvinces(List<Province> provinces) {
        this.provinces = provinces;
    }
    
    public void addProvince(Province province) {
        provinces.add(province);
        province.setCountry(this);
    }
    
    public void removeProvince(Province province) {
        provinces.remove(province);
        province.setCountry(null);
    }
    
    @Override
    public String toString() {
        return "Country{" +
                "countryId=" + countryId +
                ", name='" + name + '\'' +
                ", code='" + code + '\'' +
                '}';
    }
}
