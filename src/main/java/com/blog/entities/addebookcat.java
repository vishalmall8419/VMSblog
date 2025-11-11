
package com.blog.entities;

import java.util.ArrayList;
import java.util.List;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.OneToMany;

@Entity
public class addebookcat {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(length = 1000)
    private int catid;
    @Column(length = 1000)
    private String catname;

    @OneToMany(mappedBy = "ebookcategory")
    private List<addbook> ebookcategory = new ArrayList<>();
    
    
    public addebookcat(int catid, String catname,List<addbook> ebookcategory ) {
        this.catid = catid;
        this.catname = catname;
        this.ebookcategory = ebookcategory;
    }

    public addebookcat(String catname) {
        this.catname = catname;
    }
    
    public addebookcat(int catid, String catname) {
        this.catid = catid;
        this.catname = catname;
    }

    public addebookcat() {
    }

    public int getCatid() {
        return catid;
    }

    public void setCatid(int catid) {
        this.catid = catid;
    }

    public String getCatname() {
        return catname;
    }

    public void setCatname(String catname) {
        this.catname = catname;
    }

    public List<addbook> getEbookcategory() {
        return ebookcategory;
    }

    public void setEbookcategory(List<addbook> ebookcategory) {
        this.ebookcategory = ebookcategory;
    }

    @Override
    public String toString() {
        return "addebookcat{" + "catid=" + catid + ", catname=" + catname + ", ebookcategory=" + ebookcategory + '}';
    }    
    
    
}
