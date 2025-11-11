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

/**
 *
 * @author vmall
 */

@Entity
public class reviewreply {
 
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(length = 100)
    private int replyid;
    
     @Column(length = 10000)
    private String reply;
     
    private String replydate;
    private String replytime;
    
    @ManyToOne
    private addbook bookrateandreviewreply;
    
    @ManyToOne
    private register reviewerid;
    
    @ManyToOne
    private register replyerid;

    public reviewreply(int replyid, String reply, String replydate, String replytime, addbook bookrateandreviewreply, register reviewerid, register replyerid) {
        this.replyid = replyid;
        this.reply = reply;
        this.replydate = replydate;
        this.replytime = replytime;
        this.bookrateandreviewreply = bookrateandreviewreply;
        this.reviewerid = reviewerid;
        this.replyerid = replyerid;
    }

    public reviewreply(String reply, String replydate, String replytime, addbook bookrateandreviewreply, register reviewerid, register replyerid) {
        this.reply = reply;
        this.replydate = replydate;
        this.replytime = replytime;
        this.bookrateandreviewreply = bookrateandreviewreply;
        this.reviewerid = reviewerid;
        this.replyerid = replyerid;
    }

    public reviewreply() {
    }

    public int getReplyid() {
        return replyid;
    }

    public void setReplyid(int replyid) {
        this.replyid = replyid;
    }

    public String getReply() {
        return reply;
    }

    public void setReply(String reply) {
        this.reply = reply;
    }

    public String getReplydate() {
        return replydate;
    }

    public void setReplydate(String replydate) {
        this.replydate = replydate;
    }

    public String getReplytime() {
        return replytime;
    }

    public void setReplytime(String replytime) {
        this.replytime = replytime;
    }

    public addbook getBookrateandreviewreply() {
        return bookrateandreviewreply;
    }

    public void setBookrateandreviewreply(addbook bookrateandreviewreply) {
        this.bookrateandreviewreply = bookrateandreviewreply;
    }

    public register getReviewerid() {
        return reviewerid;
    }

    public void setReviewerid(register reviewerid) {
        this.reviewerid = reviewerid;
    }

    public register getReplyerid() {
        return replyerid;
    }

    public void setReplyerid(register replyerid) {
        this.replyerid = replyerid;
    }

    @Override
    public String toString() {
        return "reviewreply{" + "replyid=" + replyid + ", reply=" + reply + ", replydate=" + replydate + ", replytime=" + replytime + ", bookrateandreviewreply=" + bookrateandreviewreply + ", reviewerid=" + reviewerid + ", replyerid=" + replyerid + '}';
    }

   
    
}
