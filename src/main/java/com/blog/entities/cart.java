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
public class cart {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int cartid;

    @Column(length = 1000)
    private String cartdate;
    @Column(length = 1000)
    private String carttime;

    @ManyToOne
    private addbook bookincart;

    @ManyToOne
    private register buyer;

    public cart() {
    }

    public cart(int cartid, String cartdate, String carttime, addbook bookincart, register buyer) {
        this.cartid = cartid;
        this.cartdate = cartdate;
        this.carttime = carttime;
        this.bookincart = bookincart;
        this.buyer = buyer;
    }

    public cart(String cartdate, String carttime, addbook bookincart, register buyer) {
        this.cartdate = cartdate;
        this.carttime = carttime;
        this.bookincart = bookincart;
        this.buyer = buyer;
    }

    public int getCartid() {
        return cartid;
    }

    public void setCartid(int cartid) {
        this.cartid = cartid;
    }

    public String getCartdate() {
        return cartdate;
    }

    public void setCartdate(String cartdate) {
        this.cartdate = cartdate;
    }

    public String getCarttime() {
        return carttime;
    }

    public void setCarttime(String carttime) {
        this.carttime = carttime;
    }

    public addbook getBookincart() {
        return bookincart;
    }

    public void setBookincart(addbook bookincart) {
        this.bookincart = bookincart;
    }

    public register getBuyer() {
        return buyer;
    }

    public void setBuyer(register buyer) {
        this.buyer = buyer;
    }

    @Override
    public String toString() {
        return "cart{" + "cartid=" + cartid + ", cartdate=" + cartdate + ", carttime=" + carttime + ", bookincart=" + bookincart + ", buyer=" + buyer + '}';
    }

}
