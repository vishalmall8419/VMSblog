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
public class blog {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(length = 1500)
    private int blogId;

    @Column(length = 500)
    private String blogtitle;

    @Column(length = 1500)
    private String blogbriefdescription;

    @Column(length = 10000)
    private String blogfulldescription;

    @Column(length = 100)
    private String blogimage;

    @Column(length = 100)
    private String blogdate;
    @Column(length = 100)
    private String blogtime;

    @ManyToOne
    private addcategory addcategoryinblog;
    @ManyToOne
    private addsubcategory addsubcategoryinblog;
    
    @ManyToOne
    private register addblogger;

    @OneToMany(mappedBy = "addcontentinblog")
    private List<addcontent> addcontentinblog = new ArrayList<>();
    
    

    public blog(int blogId, String blogtitle, String blogbriefdescription, String blogfulldescription, String blogimage, String blogdate, String blogtime, addcategory addcategoryinblog, addsubcategory addsubcategoryinblog, register addblogger, List<addcontent> addcontentinblog) {
        this.blogId = blogId;
        this.blogtitle = blogtitle;
        this.blogbriefdescription = blogbriefdescription;
        this.blogfulldescription = blogfulldescription;
        this.blogimage = blogimage;
        this.blogdate = blogdate;
        this.blogtime = blogtime;
        this.addcategoryinblog = addcategoryinblog;
        this.addsubcategoryinblog = addsubcategoryinblog;
        this.addblogger = addblogger;
        this.addcontentinblog = addcontentinblog;
      
    }

    public blog(int blogId, String blogtitle, String blogbriefdescription, String blogfulldescription, String blogimage, String blogdate, String blogtime, addcategory addcategoryinblog, addsubcategory addsubcategoryinblog, register addblogger) {
        this.blogId = blogId;
        this.blogtitle = blogtitle;
        this.blogbriefdescription = blogbriefdescription;
        this.blogfulldescription = blogfulldescription;
        this.blogimage = blogimage;
        this.blogdate = blogdate;
        this.blogtime = blogtime;
        this.addcategoryinblog = addcategoryinblog;
        this.addsubcategoryinblog = addsubcategoryinblog;
        this.addblogger = addblogger;
    }

    public blog(String blogtitle, String blogbriefdescription, String blogfulldescription, String blogimage, String blogdate, String blogtime, addcategory addcategoryinblog, addsubcategory addsubcategoryinblog, register addblogger) {
        this.blogtitle = blogtitle;
        this.blogbriefdescription = blogbriefdescription;
        this.blogfulldescription = blogfulldescription;
        this.blogimage = blogimage;
        this.blogdate = blogdate;
        this.blogtime = blogtime;
        this.addcategoryinblog = addcategoryinblog;
        this.addsubcategoryinblog = addsubcategoryinblog;
        this.addblogger = addblogger;
    }

    public blog() {
    }

    public int getBlogId() {
        return blogId;
    }

    public void setBlogId(int blogId) {
        this.blogId = blogId;
    }

    public String getBlogtitle() {
        return blogtitle;
    }

    public void setBlogtitle(String blogtitle) {
        this.blogtitle = blogtitle;
    }

    public String getBlogbriefdescription() {
        return blogbriefdescription;
    }

    public void setBlogbriefdescription(String blogbriefdescription) {
        this.blogbriefdescription = blogbriefdescription;
    }

    public String getBlogfulldescription() {
        return blogfulldescription;
    }

    public void setBlogfulldescription(String blogfulldescription) {
        this.blogfulldescription = blogfulldescription;
    }

    public String getBlogimage() {
        return blogimage;
    }

    public void setBlogimage(String blogimage) {
        this.blogimage = blogimage;
    }

    public addcategory getAddcategoryinblog() {
        return addcategoryinblog;
    }

    public void setAddcategoryinblog(addcategory addcategoryinblog) {
        this.addcategoryinblog = addcategoryinblog;
    }

    public addsubcategory getAddsubcategoryinblog() {
        return addsubcategoryinblog;
    }

    public void setAddsubcategoryinblog(addsubcategory addsubcategoryinblog) {
        this.addsubcategoryinblog = addsubcategoryinblog;
    }

    public String getBlogdate() {
        return blogdate;
    }

    public void setBlogdate(String blogdate) {
        this.blogdate = blogdate;
    }

    public register getAddblogger() {
        return addblogger;
    }

    public void setAddblogger(register addblogger) {
        this.addblogger = addblogger;
    }

    public String getBlogtime() {
        return blogtime;
    }

    public void setBlogtime(String blogtime) {
        this.blogtime = blogtime;
    }

    public List<addcontent> getAddcontentinblog() {
        return addcontentinblog;
    }

    public void setAddcontentinblog(List<addcontent> addcontentinblog) {
        this.addcontentinblog = addcontentinblog;
    }

    @Override
    public String toString() {
        return "blog{" + "blogId=" + blogId + ", blogtitle=" + blogtitle + ", blogbriefdescription=" + blogbriefdescription + ", blogfulldescription=" + blogfulldescription + ", blogimage=" + blogimage + ", blogdate=" + blogdate + ", blogtime=" + blogtime + ", addcategoryinblog=" + addcategoryinblog + ", addsubcategoryinblog=" + addsubcategoryinblog + ", addblogger=" + addblogger + ", addcontentinblog=" + addcontentinblog + '}';
    }

 

 

   

}
