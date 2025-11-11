
package com.blog.dao;


import com.blog.entities.addebookcat;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;


public class bookcatdao {
  
    
    private SessionFactory factory;

    public bookcatdao(SessionFactory factory) {
        this.factory = factory;
    }

    public List<addebookcat> getallbookcategory() {
        Session s = this.factory.openSession();
        Query query = s.createQuery("from addebookcat");
        List<addebookcat> addebookcat = query.list();
        return addebookcat;
    }

    public addebookcat getbookcategorybyname(String name) {
        addebookcat addebookcat = null;
        try {

            String queary = "from addebookcat where catname =:catname";
            Session session = this.factory.openSession();
            Query q = session.createQuery(queary);
            q.setParameter("catname", name);
            addebookcat = (addebookcat) q.uniqueResult();
            session.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return addebookcat;
    }
    public addebookcat getbookcategorybyid(int id) {
        addebookcat addebookcatid = null;
        try {

            String queary = "from addebookcat where catid =:catid";
            Session session = this.factory.openSession();
            Query q = session.createQuery(queary);
            q.setParameter("catid", id);
            addebookcatid = (addebookcat) q.uniqueResult();
            session.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return addebookcatid;
    }
    
}
