/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.blog.dao;

import com.blog.entities.blog;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;

public class blogDao {

    private SessionFactory factory;

    public blogDao(SessionFactory factory) {
        this.factory = factory;
    }

    public List<blog> getblogs() {
        Session s = this.factory.openSession();
        Query query = s.createQuery("from blog");
        List<blog> blogs = query.list();
        return blogs;
    }

    public blog getblogbyid(int id) {
        blog blogs = null;
        try {
            Session session = this.factory.openSession();
            blogs = session.get(blog.class, id);
            session.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return blogs;
    }

}
