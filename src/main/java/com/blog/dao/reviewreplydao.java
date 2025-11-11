/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.blog.dao;


import com.blog.entities.reviewreply;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;


public class reviewreplydao {
        private SessionFactory factory;

    public reviewreplydao(SessionFactory factory) {
        this.factory = factory;
    }

    public List<reviewreply> getreviewreply() {
        Session s = this.factory.openSession();
        Query query = s.createQuery("from reviewreply");
        List<reviewreply> reviewreply = query.list();
        return reviewreply;
    }

    public reviewreply getreviewreplybyid(int id) {
        reviewreply reviewreply = null;
        try {
            Session session = this.factory.openSession();
            reviewreply = session.get(reviewreply.class, id);
            session.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return reviewreply;
    }
}
