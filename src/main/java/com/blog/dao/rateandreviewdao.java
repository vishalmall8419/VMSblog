
package com.blog.dao;

import com.blog.entities.bookrateandreview;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;

public class rateandreviewdao {
        private SessionFactory factory;

    public rateandreviewdao(SessionFactory factory) {
        this.factory = factory;
    }

    public List<bookrateandreview> getrateandreview() {
        Session s = this.factory.openSession();
        Query query = s.createQuery("from bookrateandreview");
        List<bookrateandreview> bookrateandreview = query.list();
        return bookrateandreview;
    }

    public bookrateandreview getrateandreviewbyid(int id) {
        bookrateandreview bookrateandreview = null;
        try {
            Session session = this.factory.openSession();
            bookrateandreview = session.get(bookrateandreview.class, id);
            session.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return bookrateandreview;
    }
}
