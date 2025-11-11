/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.blog.dao;

import com.blog.entities.payment;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;

public class paymentdao {
   
    
      
     private SessionFactory factory;

    public paymentdao(SessionFactory factory) {
        this.factory = factory;
    }
    
    public payment getdataorderidandpaymentid(String orderid, String paymentid) {
        payment payment = null;
        try {

            String queary = "from payment where orderid =:orid and paymentid =:pyid";
            Session session = this.factory.openSession();
            Query q = session.createQuery(queary);
            q.setParameter("orid", orderid);
            q.setParameter("pyid", paymentid);
            payment = (payment) q.uniqueResult();
            session.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return payment;
    }
    
      public payment getpaymentbyid(int id) {
        payment payment = null;
        try {
            Session session = this.factory.openSession();
            payment = session.get(payment.class, id);
            session.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return payment;
    }
    

    
    
    public List<payment>getusers(){
        Session s = this.factory.openSession();
        Query query = s.createQuery("from payment");
        List<payment>list = query.list();
        return list;
    }
    
    
}
