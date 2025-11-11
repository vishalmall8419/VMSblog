/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.blog.entities;


import com.blog.servlets.rateservlet;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.ManyToOne;


@Entity
public class bookrateandreview {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(length = 1000)
    private int rateid;
    
    @Column(length = 100)
    private int rate;
    
    @Column(length = 100)
    private String ratetime;
    @Column(length = 100)
    private String ratedate;
    @Column(length = 1000)
    private String title;
    
    @Column(length = 10000)
    private String review;
    
    @ManyToOne
    private register rater;

    @ManyToOne
    private addbook bookrateandreview;

    public bookrateandreview(int rateid, int rate,String title, String review, register rater, addbook bookrateandreview,String ratedate,String ratetime) {
        this.rateid = rateid;
        this.rate = rate;
        this.title = title;
        this.review = review;
        this.rater = rater;
        this.bookrateandreview = bookrateandreview;
        this.ratedate = ratedate;
        this.ratetime = ratetime;
    }

    public bookrateandreview(int rate,String title, String review, register rater, addbook bookrateandreview, String ratedate,String ratetime) {
        this.rate = rate;
        this.title = title;
        this.review = review;
        this.rater = rater;
        this.bookrateandreview = bookrateandreview;
         this.ratedate = ratedate;
        this.ratetime = ratetime;
    }

    public bookrateandreview() {
    }

    public int getRateid() {
        return rateid;
    }

    public void setRateid(int rateid) {
        this.rateid = rateid;
    }

    public int getRate() {
        return rate;
    }

    public void setRate(int rate) {
        this.rate = rate;
    }

    public String getReview() {
        return review;
    }

    public void setReview(String review) {
        this.review = review;
    }

    public register getRater() {
        return rater;
    }

    public void setRater(register rater) {
        this.rater = rater;
    }

    public addbook getBookrateandreview() {
        return bookrateandreview;
    }

    public void setBookrateandreview(addbook bookrateandreview) {
        this.bookrateandreview = bookrateandreview;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getRatetime() {
        return ratetime;
    }

    public void setRatetime(String ratetime) {
        this.ratetime = ratetime;
    }

    public String getRatedate() {
        return ratedate;
    }

    public void setRatedate(String ratedate) {
        this.ratedate = ratedate;
    }

    @Override
    public String toString() {
        return "bookrateandreview{" + "rateid=" + rateid + ", rate=" + rate + ", ratetime=" + ratetime + ", ratedate=" + ratedate + ", title=" + title + ", review=" + review + ", rater=" + rater + ", bookrateandreview=" + bookrateandreview + '}';
    }

    

  

    
    
}
