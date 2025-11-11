
package com.blog.dao;

import com.blog.entities.newslatter;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;

public class newslatterDao {
  
    private SessionFactory factory;

    public newslatterDao(SessionFactory factory) {
        this.factory = factory;
    }

    public List<newslatter> getallnewslatter() {
        Session s = this.factory.openSession();
        Query query = s.createQuery("from newslatter");
        List<newslatter> nltr = query.list();
        return nltr;
    }

    public newslatter getnewslatterbyemail(String email) {
        newslatter newslatter = null;
        try {

            String queary = "from newslatter where newslatteremail =:e";
            Session session = this.factory.openSession();
            Query q = session.createQuery(queary);
            q.setParameter("e", email);
            newslatter = (newslatter) q.uniqueResult();
            session.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return newslatter;
    }
   
    
}
