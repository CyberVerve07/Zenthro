package com.zenthor.dao;

import com.zenthor.entity.Order;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

/**
 * DAO layer for persisting and retrieving Order entities using Hibernate SessionFactory.
 */
@Repository
@Transactional
public class OrderDao {

    private final SessionFactory sessionFactory;

    public OrderDao(SessionFactory sessionFactory) {
        this.sessionFactory = sessionFactory;
    }

    public void saveOrder(Order order) {
        Session session = sessionFactory.getCurrentSession();
        session.persist(order);
    }

    @Transactional(readOnly = true)
    public Order findByOrderId(String orderId) {
        Session session = sessionFactory.getCurrentSession();
        return session.get(Order.class, orderId);
    }

    @Transactional(readOnly = true)
    public boolean existsByOrderId(String orderId) {
        return findByOrderId(orderId) != null;
    }
}
