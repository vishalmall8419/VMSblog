/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.blog.dao;

import com.blog.entities.orders;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;

public class orderdao {

    private SessionFactory factory;

    public orderdao(SessionFactory factory) {
        this.factory = factory;
    }

    public List<orders> getorders() {
        Session s = this.factory.openSession();
        Query query = s.createQuery("from orders");
        List<orders> orders = query.list();
        return orders;
    }

    public orders getorderbyid(int id) {
        orders orders = null;
        try {
            Session session = this.factory.openSession();
            orders = session.get(orders.class, id);
            session.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return orders;
    }

    public orders getorderbyuseridandbookid(int userid, int bookid) {
        orders orders = null;
        try {
            // Query to check if the buyer has added the specific book to their cart
            String query = "FROM orders WHERE inorderuser.UserId = :userid AND inorderbook.ebookid = :bookid";

            // Open a session with Hibernate
            Session session = this.factory.openSession();

            // Create a query using the Hibernate session
            Query q = session.createQuery(query);

            // Set the parameters for the query (buyerId and bookId)
            q.setParameter("userid", userid);
            q.setParameter("bookid", bookid);

            // Fetch the unique result
            orders = (orders) q.uniqueResult();

            // Close the session
            session.close();
        } catch (Exception e) {
            e.printStackTrace();  // Log the exception for debugging
        }

        // Return the cart object, which will be null if no matching cart is found
        return orders;
    }
}
