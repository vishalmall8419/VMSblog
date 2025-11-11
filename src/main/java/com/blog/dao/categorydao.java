/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.blog.dao;

import com.blog.entities.addcategory;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;

public class categorydao {

    private SessionFactory factory;

    public categorydao(SessionFactory factory) {
        this.factory = factory;
    }

    public List<addcategory> getcategory() {
        Session s = this.factory.openSession();
        Query query = s.createQuery("from addcategory");
        List<addcategory> category = query.list();
        return category;
    }

  
    
      public addcategory getcategorybyid(int id) { 
        addcategory category=null;
        try {
           Session session = this.factory.openSession(); 
            category = session.get(addcategory.class, id);
            session.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return category;
    }
     

}
