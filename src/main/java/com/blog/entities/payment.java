/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.blog.entities;

import java.util.ArrayList;
import java.util.List;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.OneToMany;

@Entity
public class payment {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(length = 1000)
    private int id;
    @Column(length = 1000)
    private String orderid;
    @Column(length = 1000)
    private String paymentid;
    @Column(length = 1000)
    private String userid;
    @Column(length = 1000)
    private String amount;

    @OneToMany(fetch = FetchType.EAGER, mappedBy = "inpaymentsys")
    private List<orders> inpaymentsys = new ArrayList<>();

    public payment(int id, String orderid, String paymentid, String userid, String amount, List<orders> inpaymentsys) {
        this.id = id;
        this.orderid = orderid;
        this.paymentid = paymentid;
        this.userid = userid;
        this.amount = amount;
        this.inpaymentsys = inpaymentsys;
    }

    public payment(int id, String orderid, String paymentid, String userid, String amount) {
        this.id = id;
        this.orderid = orderid;
        this.paymentid = paymentid;
        this.userid = userid;
        this.amount = amount;
    }

    public payment() {
    }

    public payment(String paymentid, String orderid, String userid, String amount) {
        this.paymentid = paymentid;
        this.orderid = orderid;
        this.userid = userid;
        this.amount = amount;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getPaymentid() {
        return paymentid;
    }

    public void setPaymentid(String paymentid) {
        this.paymentid = paymentid;
    }

    public String getUserid() {
        return userid;
    }

    public void setUserid(String userid) {
        this.userid = userid;
    }

    public String getAmount() {
        return amount;
    }

    public void setAmount(String amount) {
        this.amount = amount;
    }

    public String getOrderid() {
        return orderid;
    }

    public void setOrderid(String orderid) {
        this.orderid = orderid;
    }

    public List<orders> getInpaymentsys() {
        return inpaymentsys;
    }

    public void setInpaymentsys(List<orders> inpaymentsys) {
        this.inpaymentsys = inpaymentsys;
    }

    @Override
    public String toString() {
        return "payment{" + "id=" + id + ", orderid=" + orderid + ", paymentid=" + paymentid + ", userid=" + userid + ", amount=" + amount + ", inpaymentsys=" + inpaymentsys + '}';
    }

}
