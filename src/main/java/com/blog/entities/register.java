/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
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
public class register {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(length = 1500)
    private int UserId;

    @Column(length = 100)
    private String username;
    @Column(length = 100)
    private String useremail;
    @Column(length = 100)
    private String userImage;
    @Column(length = 100)
    private String userPassword;
    @Column(length = 100)
    private String usermobile;
    @Column(length = 100)
    private String type;

    @Column(length = 100)
    private String accountstatus;

    @OneToMany(mappedBy = "addblogger")
    private List<blog> blogger = new ArrayList<>();
    @OneToMany(mappedBy = "addcategorizer")
    private List<addcategory> categorizer = new ArrayList<>();
    @OneToMany(mappedBy = "addsubcategorizer")
    private List<addsubcategory> subcategorizer = new ArrayList<>();

    @OneToMany(mappedBy = "seller")
    private List<addbook> seller = new ArrayList<>();
    @OneToMany(mappedBy = "buyer")
    private List<cart> buyer = new ArrayList<>();
    
    @OneToMany(mappedBy = "inorderuser")
    private List<orders> inorderuser = new ArrayList<>();
    
    @OneToMany(mappedBy = "rater")
    private List<bookrateandreview> rater = new ArrayList<>(); 
    
     @OneToMany(mappedBy = "reviewerid")
    private List<reviewreply> reviewerid = new ArrayList<>(); 
    
    @OneToMany(mappedBy = "replyerid")
    private List<reviewreply> replyerid = new ArrayList<>();
    
  

    public register(int UserId, String username, String useremail, String userImage, String userPassword, String usermobile, String type, String accountstatus, List<blog> blogger, List<addcategory> categorizer, List<addsubcategory> subcategorizer, List<addbook> seller, List<cart> buyer, List<orders> inorderuser,List<bookrateandreview> rater,List<reviewreply> reviewerid,List<reviewreply> replyerid ) {
        this.UserId = UserId;
        this.username = username;
        this.useremail = useremail;
        this.userImage = userImage;
        this.userPassword = userPassword;
        this.usermobile = usermobile;
        this.type = type;
        this.accountstatus = accountstatus;
        this.blogger = blogger;
        this.categorizer = categorizer;
        this.subcategorizer = subcategorizer;
        this.seller = seller;
        this.buyer = buyer;
        this.inorderuser = inorderuser;
        this.rater = rater;
        this.reviewerid = reviewerid;
        this.replyerid = replyerid;
    }

    public register(int UserId, String username, String useremail, String userImage, String userPassword, String usermobile, String type, String accountstatus) {
        this.UserId = UserId;
        this.username = username;
        this.useremail = useremail;
        this.userImage = userImage;
        this.userPassword = userPassword;
        this.usermobile = usermobile;
        this.type = type;
        this.accountstatus = accountstatus;
    }

    public register(String username, String useremail, String userImage, String userPassword, String usermobile, String type, String accountstatus) {
        this.username = username;
        this.useremail = useremail;
        this.userImage = userImage;
        this.userPassword = userPassword;
        this.usermobile = usermobile;
        this.type = type;
        this.accountstatus = accountstatus;
    }

    public register() {
    }

    public int getUserId() {
        return UserId;
    }

    public void setUserId(int UserId) {
        this.UserId = UserId;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getUseremail() {
        return useremail;
    }

    public void setUseremail(String useremail) {
        this.useremail = useremail;
    }

    public String getUserImage() {
        return userImage;
    }

    public void setUserImage(String userImage) {
        this.userImage = userImage;
    }

    public String getUserPassword() {
        return userPassword;
    }

    public void setUserPassword(String userPassword) {
        this.userPassword = userPassword;
    }

    public String getUsermobile() {
        return usermobile;
    }

    public void setUsermobile(String usermobile) {
        this.usermobile = usermobile;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public String getAccountstatus() {
        return accountstatus;
    }

    public void setAccountstatus(String accountstatus) {
        this.accountstatus = accountstatus;
    }

    public List<blog> getBlogger() {
        return blogger;
    }

    public void setBlogger(List<blog> blogger) {
        this.blogger = blogger;
    }

    public List<addcategory> getCategorizer() {
        return categorizer;
    }

    public void setCategorizer(List<addcategory> categorizer) {
        this.categorizer = categorizer;
    }

    public List<addsubcategory> getSubcategorizer() {
        return subcategorizer;
    }

    public void setSubcategorizer(List<addsubcategory> subcategorizer) {
        this.subcategorizer = subcategorizer;
    }

    public List<addbook> getSeller() {
        return seller;
    }

    public void setSeller(List<addbook> seller) {
        this.seller = seller;
    }

    public List<cart> getBuyer() {
        return buyer;
    }

    public void setBuyer(List<cart> buyer) {
        this.buyer = buyer;
    }

    public List<orders> getInorderuser() {
        return inorderuser;
    }

    public void setInorderuser(List<orders> inorderuser) {
        this.inorderuser = inorderuser;
    }

    public List<bookrateandreview> getRater() {
        return rater;
    }

    public void setRater(List<bookrateandreview> rater) {
        this.rater = rater;
    }

    public List<reviewreply> getReviewerid() {
        return reviewerid;
    }

    public void setReviewerid(List<reviewreply> reviewerid) {
        this.reviewerid = reviewerid;
    }

    public List<reviewreply> getReplyerid() {
        return replyerid;
    }

    public void setReplyerid(List<reviewreply> replyerid) {
        this.replyerid = replyerid;
    }

    
    @Override
    public String toString() {
        return "register{" + "UserId=" + UserId + ", username=" + username + ", useremail=" + useremail + ", userImage=" + userImage + ", userPassword=" + userPassword + ", usermobile=" + usermobile + ", type=" + type + ", accountstatus=" + accountstatus + ", blogger=" + blogger + ", categorizer=" + categorizer + ", subcategorizer=" + subcategorizer + ", seller=" + seller + ", buyer=" + buyer + ", inorderuser=" + inorderuser + ", rater=" + rater + '}';
    }

    
    
   

}
