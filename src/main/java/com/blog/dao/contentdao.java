/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.blog.dao;

import com.blog.entities.addcontent;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;

public class contentdao {
    private SessionFactory factory;

    public contentdao(SessionFactory factory) {
        this.factory = factory;
    }
    
    
     public List<addcontent> getcontent() {
         Session s = this.factory.openSession();
         Query query = s.createQuery("from addcontent");
        List<addcontent> contents = query.list();
        return contents;
    }

    public addcontent getcontentbyid(int id) {
        addcontent contents = null;
        try {
            Session session = this.factory.openSession();
            contents = session.get(addcontent.class, id);
            session.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return contents;
    }
    
}
