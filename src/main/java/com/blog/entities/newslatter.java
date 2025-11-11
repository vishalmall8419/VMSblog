
package com.blog.entities;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

@Entity
public class newslatter {
 
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(length = 10000)
    private int newslatterId;
    
    @Column(length = 1000)
    private String newslatteremail;

    public newslatter(String newslatteremail) {
        this.newslatteremail = newslatteremail;
    }

    public newslatter(int newslatterId, String newslatteremail) {
        this.newslatterId = newslatterId;
        this.newslatteremail = newslatteremail;
    }

    public newslatter() {
    }

    public int getNewslatterId() {
        return newslatterId;
    }

    public void setNewslatterId(int newslatterId) {
        this.newslatterId = newslatterId;
    }

    public String getNewslatteremail() {
        return newslatteremail;
    }

    public void setNewslatteremail(String newslatteremail) {
        this.newslatteremail = newslatteremail;
    }

    @Override
    public String toString() {
        return "newslatter{" + "newslatterId=" + newslatterId + ", newslatteremail=" + newslatteremail + '}';
    }
    
    
    
    
        
    
}
