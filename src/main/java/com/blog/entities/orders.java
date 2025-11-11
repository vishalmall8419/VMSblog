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
public class orders {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(length = 1500)
    private int id;
    
    @Column(length = 1500)
    private String orderid;
    
    @ManyToOne
    private register inorderuser;
    
    @ManyToOne
    private addbook inorderbook;
    
    @ManyToOne
    private payment inpaymentsys;

    public orders(int id, String orderid, register inorderuser, addbook inorderbook, payment inpaymentsys) {
        this.id = id;
        this.orderid = orderid;
        this.inorderuser = inorderuser;
        this.inorderbook = inorderbook;
        this.inpaymentsys = inpaymentsys;
    }

    public orders(String orderid, register inorderuser, addbook inorderbook, payment inpaymentsys) {
        this.orderid = orderid;
        this.inorderuser = inorderuser;
        this.inorderbook = inorderbook;
        this.inpaymentsys = inpaymentsys;
    }

    public orders() {
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getOrderid() {
        return orderid;
    }

    public void setOrderid(String orderid) {
        this.orderid = orderid;
    }

    public register getInorderuser() {
        return inorderuser;
    }

    public void setInorderuser(register inorderuser) {
        this.inorderuser = inorderuser;
    }

    public addbook getInorderbook() {
        return inorderbook;
    }

    public void setInorderbook(addbook inorderbook) {
        this.inorderbook = inorderbook;
    }

    public payment getInpaymentsys() {
        return inpaymentsys;
    }

    public void setInpaymentsys(payment inpaymentsys) {
        this.inpaymentsys = inpaymentsys;
    }

    @Override
    public String toString() {
        return "orders{" + "id=" + id + ", orderid=" + orderid + ", inorderuser=" + inorderuser + ", inorderbook=" + inorderbook + ", inpaymentsys=" + inpaymentsys + '}';
    }

 

}
