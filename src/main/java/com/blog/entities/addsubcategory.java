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
public class addsubcategory {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(length = 1500)
    private int subcategoryid;

    @Column(length = 500)
    private String subcategorytitle;

    @Column(length = 500)
    private String briefdescription;

    @Column(length = 10000)
    private String fulldescription;
    @Column(length = 100)
    private String image;

    @ManyToOne
    private addcategory addcategoryinsub;
    
      @ManyToOne
    private register addsubcategorizer;
    
    @OneToMany(mappedBy = "addsubcategoryinblog")
    private List<blog> subcategoryblog = new ArrayList<>();

    public addsubcategory(int subcategoryid, String subcategorytitle, String briefdescription, String fulldescription, String image, addcategory addcategoryinsub,List<blog> subcategoryblog) {
        this.subcategoryid = subcategoryid;
        this.subcategorytitle = subcategorytitle;
        this.briefdescription = briefdescription;
        this.fulldescription = fulldescription;
        this.image = image;
        this.addcategoryinsub = addcategoryinsub;
        this.subcategoryblog=subcategoryblog;
    }
    

    public addsubcategory(String subcategorytitle, String briefdescription, String fulldescription, String image, addcategory addcategoryinsub,register addsubcategorizer) {
        this.subcategorytitle = subcategorytitle;
        this.briefdescription = briefdescription;
        this.fulldescription = fulldescription;
        this.image = image;
        this.addcategoryinsub = addcategoryinsub;
        this.addsubcategorizer = addsubcategorizer;
    }

    public addsubcategory(int subcategoryid, String subcategorytitle, String briefdescription, String fulldescription, String image, addcategory addcategoryinsub,register addsubcategorizer) {
        this.subcategoryid = subcategoryid;
        this.subcategorytitle = subcategorytitle;
        this.briefdescription = briefdescription;
        this.fulldescription = fulldescription;
        this.image = image;
        this.addcategoryinsub = addcategoryinsub;
        this.addsubcategorizer = addsubcategorizer;
    }

   
    

  
    public addsubcategory() {
    }

    public int getSubcategoryid() {
        return subcategoryid;
    }

    public void setSubcategoryid(int subcategoryid) {
        this.subcategoryid = subcategoryid;
    }

    public String getSubcategorytitle() {
        return subcategorytitle;
    }

    public void setSubcategorytitle(String subcategorytitle) {
        this.subcategorytitle = subcategorytitle;
    }

 

    public String getBriefdescription() {
        return briefdescription;
    }

    public void setBriefdescription(String briefdescription) {
        this.briefdescription = briefdescription;
    }

    public String getFulldescription() {
        return fulldescription;
    }

    public void setFulldescription(String fulldescription) {
        this.fulldescription = fulldescription;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public addcategory getAddcategoryinsub() {
        return addcategoryinsub;
    }

    public void setAddcategoryinsub(addcategory addcategoryinsub) {
        this.addcategoryinsub = addcategoryinsub;
    }

    public List<blog> getSubcategoryblog() {
        return subcategoryblog;
    }

    public void setSubcategoryblog(List<blog> subcategoryblog) {
        this.subcategoryblog = subcategoryblog;
    }

    public register getAddsubcategorizer() {
        return addsubcategorizer;
    }

    public void setAddsubcategorizer(register addsubcategorizer) {
        this.addsubcategorizer = addsubcategorizer;
    }

    @Override
    public String toString() {
        return "addsubcategory{" + "subcategoryid=" + subcategoryid + ", subcategorytitle=" + subcategorytitle + ", briefdescription=" + briefdescription + ", fulldescription=" + fulldescription + ", image=" + image + ", addcategoryinsub=" + addcategoryinsub + ", addsubcategorizer=" + addsubcategorizer + ", subcategoryblog=" + subcategoryblog + '}';
    }

  
   

  

    

}
