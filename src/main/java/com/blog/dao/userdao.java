
package com.blog.dao;

import com.blog.entities.register;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;


public class userdao {
    
     private SessionFactory factory;

    public userdao(SessionFactory factory) {
        this.factory = factory;
    }
    
    public register getuserbyemailandpassword(String email, String password) {
        register user = null;
        try {

            String queary = "from register where useremail =:e and userPassword =:p";
            Session session = this.factory.openSession();
            Query q = session.createQuery(queary);
            q.setParameter("e", email);
            q.setParameter("p", password);
            user = (register) q.uniqueResult();
            session.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return user;
    }
    
      public register getuserbyid(int id) {
        register user = null;
        try {
            Session session = this.factory.openSession();
            user = session.get(register.class, id);
            session.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }
    


    

    public register getuserbymobileandpassword(String mobile, String password) {
        register user = null;

        try {

            String queary = "from register where usermobile =:mob and userPassword =:p";
            Session session = this.factory.openSession();
            Query q = session.createQuery(queary);
            q.setParameter("mob", mobile);
            q.setParameter("p", password);
            user = (register) q.uniqueResult();
            session.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return user;
    }
    
    
    public List<register>getusers(){
        Session s = this.factory.openSession();
        Query query = s.createQuery("from register");
        List<register>list = query.list();
        return list;
    }

    
}
