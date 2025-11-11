/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.blog.entities;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.ManyToOne;

@Entity
public class addcontent {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(length = 1500)
    private int contentId;
    @Column(length = 100)
    private String contentdate;
    @Column(length = 100)
    private String contenttime;
    @Column(length = 1500)
    private String contentimage;
    @Column(length = 1500)
    private String contentHeading;
    @Column(length = 10000)
    private String contentdescription;

    @ManyToOne
    private blog addcontentinblog;

//    to add image
    public addcontent(int contentId, String contentdate, String contenttime, String contentimage, String contentHeading, String contentdescription, blog addcontentinblog) {
        this.contentId = contentId;
        this.contentdate = contentdate;
        this.contenttime = contenttime;
        this.contentimage = contentimage;
        this.contentHeading = contentHeading;
        this.contentdescription = contentdescription;
        this.addcontentinblog = addcontentinblog;
    }

//    to add content
    public addcontent(String contentdate, String contenttime, String contentHeading, String contentdescription, blog addcontentinblog) {
        this.contentdate = contentdate;
        this.contenttime = contenttime;
        this.contentHeading = contentHeading;
        this.contentdescription = contentdescription;
        this.addcontentinblog = addcontentinblog;
    }

//    to edit content (dont have image section)
    public addcontent(int contentId, String contentdate, String contenttime, String contentHeading, String contentdescription, blog addcontentinblog) {
        this.contentId = contentId;
        this.contentdate = contentdate;
        this.contenttime = contenttime;
        this.contentHeading = contentHeading;
        this.contentdescription = contentdescription;
        this.addcontentinblog = addcontentinblog;
    }

    public addcontent() {
    }

    public int getContentId() {
        return contentId;
    }

    public void setContentId(int contentId) {
        this.contentId = contentId;
    }

    public String getContentimage() {
        return contentimage;
    }

    public void setContentimage(String contentimage) {
        this.contentimage = contentimage;
    }

    public String getContentHeading() {
        return contentHeading;
    }

    public void setContentHeading(String contentHeading) {
        this.contentHeading = contentHeading;
    }

    public String getContentdescription() {
        return contentdescription;
    }

    public void setContentdescription(String contentdescription) {
        this.contentdescription = contentdescription;
    }

    public blog getAddcontentinblog() {
        return addcontentinblog;
    }

    public void setAddcontentinblog(blog addcontentinblog) {
        this.addcontentinblog = addcontentinblog;
    }

    public String getContentdate() {
        return contentdate;
    }

    public void setContentdate(String contentdate) {
        this.contentdate = contentdate;
    }

    public String getContenttime() {
        return contenttime;
    }

    public void setContenttime(String contenttime) {
        this.contenttime = contenttime;
    }

    @Override
    public String toString() {
        return "addcontent{" + "contentId=" + contentId + ", contentdate=" + contentdate + ", contenttime=" + contenttime + ", contentimage=" + contentimage + ", contentHeading=" + contentHeading + ", contentdescription=" + contentdescription + ", addcontentinblog=" + addcontentinblog + '}';
    }

}
