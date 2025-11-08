package com.example.dao;

import com.example.model.Country;
import com.example.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;

import java.util.List;

public class CountryDAO {
    
    private SessionFactory sessionFactory;
    
    public CountryDAO() {
        this.sessionFactory = HibernateUtil.getSessionFactory();
    }
    
    public List<Country> getAllCountries() {
        try (Session session = sessionFactory.openSession()) {
            Query<Country> query = session.createQuery("FROM Country ORDER BY name", Country.class);
            return query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    public Country getCountryById(Long countryId) {
        try (Session session = sessionFactory.openSession()) {
            return session.get(Country.class, countryId);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    public Country getCountryByName(String name) {
        try (Session session = sessionFactory.openSession()) {
            Query<Country> query = session.createQuery("FROM Country WHERE name = :name", Country.class);
            query.setParameter("name", name);
            return query.uniqueResult();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    public boolean saveCountry(Country country) {
        try (Session session = sessionFactory.openSession()) {
            session.beginTransaction();
            session.save(country);
            session.getTransaction().commit();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
