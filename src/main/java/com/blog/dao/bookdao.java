/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.blog.dao;


import com.blog.entities.addbook;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;

public class bookdao {
     private SessionFactory factory;

    public bookdao(SessionFactory factory) {
        this.factory = factory;
    }

    public List<addbook> getallbook() {
        Session s = this.factory.openSession();
        Query query = s.createQuery("from addbook");
        List<addbook> book = query.list();
        return book;
    }

    public addbook getbookbyid(int id) {
        addbook bookid = null;
        try {

            String queary = "from addbook where ebookid =:id";
            Session session = this.factory.openSession();
            Query q = session.createQuery(queary);
            q.setParameter("id", id);
            bookid = (addbook) q.uniqueResult();
            session.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return bookid;
    } 
}
