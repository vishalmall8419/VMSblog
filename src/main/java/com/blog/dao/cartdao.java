/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.blog.dao;

import com.blog.entities.cart;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;

public class cartdao {

    private SessionFactory factory;

    public cartdao(SessionFactory factory) {
        this.factory = factory;
    }

    public List<cart> getcartitems() {
        Session s = this.factory.openSession();
        Query query = s.createQuery("from cart");
        List<cart> carts = query.list();
        return carts;
    }

    public cart getcartitembyid(int id) {
        cart carts = null;
        try {
            Session session = this.factory.openSession();
            carts = session.get(cart.class, id);
            session.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return carts;
    }

    public cart getcartbybuyerandbookid(int buyerId, int bookId) {
        cart carts = null;
        try {
            // Query to check if the buyer has added the specific book to their cart
            String query = "FROM cart WHERE buyer.id = :buyerId AND bookincart.id = :bookId";

            // Open a session with Hibernate
            Session session = this.factory.openSession();

            // Create a query using the Hibernate session
            Query q = session.createQuery(query);

            // Set the parameters for the query (buyerId and bookId)
            q.setParameter("buyerId", buyerId);
            q.setParameter("bookId", bookId);

            // Fetch the unique result
            carts = (cart) q.uniqueResult();

            // Close the session
            session.close();
        } catch (Exception e) {
            e.printStackTrace();  // Log the exception for debugging
        }

        // Return the cart object, which will be null if no matching cart is found
        return carts;
    }

}
