/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.blog.dao;

import com.blog.entities.addsubcategory;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;

public class subcategorydao {

    private SessionFactory factory;

    public subcategorydao(SessionFactory factory) {
        this.factory = factory;
    }

    public List<addsubcategory> getsubcategory() {
        Session s = this.factory.openSession();
        Query query = s.createQuery("from addsubcategory");
        List<addsubcategory> subcategory = query.list();
        return subcategory;
    }

    public addsubcategory getsubcategorybyid(int id) {
        addsubcategory subcategory = null;
        try {
            Session session = this.factory.openSession();
            subcategory = session.get(addsubcategory.class, id);
            session.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return subcategory;
    }

}
