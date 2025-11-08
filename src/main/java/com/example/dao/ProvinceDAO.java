package com.example.dao;

import com.example.model.Province;
import com.example.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;

import java.util.List;

public class ProvinceDAO {
    
    private SessionFactory sessionFactory;
    
    public ProvinceDAO() {
        this.sessionFactory = HibernateUtil.getSessionFactory();
    }
    
    public List<Province> getProvincesByCountryId(Long countryId) {
        try (Session session = sessionFactory.openSession()) {
            Query<Province> query = session.createQuery("FROM Province WHERE country.countryId = :countryId ORDER BY name", Province.class);
            query.setParameter("countryId", countryId);
            return query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    public Province getProvinceById(Long provinceId) {
        try (Session session = sessionFactory.openSession()) {
            return session.get(Province.class, provinceId);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    public boolean saveProvince(Province province) {
        try (Session session = sessionFactory.openSession()) {
            session.beginTransaction();
            session.save(province);
            session.getTransaction().commit();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
