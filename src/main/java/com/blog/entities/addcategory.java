package com.blog.entities;

import java.util.ArrayList;
import java.util.List;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.ManyToOne;
import javax.persistence.OneToMany;

@Entity
public class addcategory {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(length = 1000, name = "categoryid")
    private int categoryid;

    @Column(length = 400, name = "CategoryName")
    private String categoryname;
    @Column(length = 400, name = "CategorySubject")
    private String categorysubject;
    @Column(length = 10000, name = "CategoryDescription")
    private String categorydescription;

    @OneToMany(mappedBy = "addcategoryinblog")
    private List<blog> categoryblog = new ArrayList<>();

    @OneToMany(mappedBy = "addcategoryinsub")
    private List<addsubcategory> categorysubcategory = new ArrayList<>();

    @ManyToOne
    private register addcategorizer;

    public addcategory(int categoryid, String categoryname, String categorysubject, String categorydescription, List<blog> categoryblog, List<addsubcategory> categorysubcategory) {
        this.categoryid = categoryid;
        this.categoryname = categoryname;
        this.categorysubject = categorysubject;
        this.categorydescription = categorydescription;
        this.categoryblog = categoryblog;
        this.categorysubcategory = categorysubcategory;
    }

    public addcategory(int categoryid, String categoryname, String categorysubject, String categorydescription,register addcategorizer) {
        this.categoryid = categoryid;
        this.categoryname = categoryname;
        this.categorysubject = categorysubject;
        this.categorydescription = categorydescription;
        this.addcategorizer = addcategorizer;
    }

    public addcategory(String categoryname, String categorysubject, String categorydescription,register addcategorizer ) {
        this.categoryname = categoryname;
        this.categorysubject = categorysubject;
        this.categorydescription = categorydescription;
         this.addcategorizer = addcategorizer;
    }

    public addcategory() {
    }

    public int getCategoryid() {
        return categoryid;
    }

    public void setCategoryid(int categoryid) {
        this.categoryid = categoryid;
    }

    public String getCategoryname() {
        return categoryname;
    }

    public void setCategoryname(String categoryname) {
        this.categoryname = categoryname;
    }

    public String getCategorysubject() {
        return categorysubject;
    }

    public void setCategorysubject(String categorysubject) {
        this.categorysubject = categorysubject;
    }

    public String getCategorydescription() {
        return categorydescription;
    }

    public void setCategorydescription(String categorydescription) {
        this.categorydescription = categorydescription;
    }

    public List<blog> getCategoryblog() {
        return categoryblog;
    }

    public void setCategoryblog(List<blog> categoryblog) {
        this.categoryblog = categoryblog;
    }

    public List<addsubcategory> getCategorysubcategory() {
        return categorysubcategory;
    }

    public void setCategorysubcategory(List<addsubcategory> categorysubcategory) {
        this.categorysubcategory = categorysubcategory;
    }

    public register getAddcategorizer() {
        return addcategorizer;
    }

    public void setAddcategorizer(register addcategorizer) {
        this.addcategorizer = addcategorizer;
    }

    @Override
    public String toString() {
        return "addcategory{" + "categoryid=" + categoryid + ", categoryname=" + categoryname + ", categorysubject=" + categorysubject + ", categorydescription=" + categorydescription + ", categoryblog=" + categoryblog + ", categorysubcategory=" + categorysubcategory + ", addcategorizer=" + addcategorizer + '}';
    }

    
  

}
