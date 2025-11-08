package com.example.model;

import javax.persistence.*;

@Entity
@Table(name = "provinces")
public class Province {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "province_id")
    private Long provinceId;
    
    @Column(name = "name", nullable = false)
    private String name;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "country_id", nullable = false)
    private Country country;
    
    // Constructors
    public Province() {}
    
    public Province(String name, Country country) {
        this.name = name;
        this.country = country;
    }
    
    // Getters and Setters
    public Long getProvinceId() {
        return provinceId;
    }
    
    public void setProvinceId(Long provinceId) {
        this.provinceId = provinceId;
    }
    
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public Country getCountry() {
        return country;
    }
    
    public void setCountry(Country country) {
        this.country = country;
    }
    
    @Override
    public String toString() {
        return "Province{" +
                "provinceId=" + provinceId +
                ", name='" + name + '\'' +
                ", country=" + (country != null ? country.getName() : null) +
                '}';
    }
}
