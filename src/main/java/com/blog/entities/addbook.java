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
public class addbook {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(length = 1000)
    private int ebookid;
    @Column(length = 1000)
    private String ebookName;
    @Column(length = 400)
    private String Writer;
    @Column(length = 100)
    private String No_of_Pages;
    @Column(length = 100)
    private String Price;
    @Column(length = 100)
    private String Discount;
    @Column(length = 100)
    private String Language;
    @Column(length = 100)
    private String Publisher;
    @Column(length = 100)
    private String Quantity;
    @Column(length = 100)
    private String Page_Quality;
    @Column(length = 10000)
    private String About_Book;
    @Column(length = 1000)
    private String Image;
    @Column(length = 1000)
    private String pdf;

    @ManyToOne
    private addebookcat ebookcategory;
    @ManyToOne
    private register seller;

    @OneToMany(mappedBy = "bookincart")
    private List<cart> bookincart = new ArrayList<>();
    
    @OneToMany(mappedBy = "bookrateandreview")
    private List<bookrateandreview> bookrateandreview = new ArrayList<>();
    
    @OneToMany(mappedBy = "bookrateandreviewreply")
    private List<reviewreply> bookrateandreviewreply = new ArrayList<>();
    
    @OneToMany(mappedBy = "inorderbook")
    private List<orders> inorderbook = new ArrayList<>();

    public addbook(int ebookid, String ebookName, String Writer, String No_of_Pages, String Price, String Discount, String Language, String Publisher, String Quantity, String Page_Quality, String About_Book, String Image, String pdf, register seller, addebookcat ebookcategory, List<bookrateandreview> bookrateandreview, List<cart> bookincart,List<orders> inorderbook,List<reviewreply> bookrateandreviewreply  ) {
        this.ebookid = ebookid;
        this.ebookName = ebookName;
        this.Writer = Writer;
        this.No_of_Pages = No_of_Pages;
        this.Price = Price;
        this.Discount = Discount;
        this.Language = Language;
        this.Publisher = Publisher;
        this.Quantity = Quantity;
        this.Page_Quality = Page_Quality;
        this.About_Book = About_Book;
        this.Image = Image;
        this.pdf = pdf;
        this.seller = seller;
        this.ebookcategory = ebookcategory;
        this.bookrateandreview = bookrateandreview;
        this.bookrateandreviewreply = bookrateandreviewreply;
        this.bookincart = bookincart;
        this.inorderbook = inorderbook;
    }
    public addbook(int ebookid, String ebookName, String Writer, String No_of_Pages, String Price, String Discount, String Language, String Publisher, String Quantity, String Page_Quality, String About_Book, String Image, String pdf, register seller, addebookcat ebookcategory, List<bookrateandreview> bookrateandreview, List<cart> bookincart ) {
        this.ebookid = ebookid;
        this.ebookName = ebookName;
        this.Writer = Writer;
        this.No_of_Pages = No_of_Pages;
        this.Price = Price;
        this.Discount = Discount;
        this.Language = Language;
        this.Publisher = Publisher;
        this.Quantity = Quantity;
        this.Page_Quality = Page_Quality;
        this.About_Book = About_Book;
        this.Image = Image;
        this.pdf = pdf;
        this.seller = seller;
        this.ebookcategory = ebookcategory;
        this.bookrateandreview = bookrateandreview;
        this.bookincart = bookincart;
    }

    public addbook(int ebookid, String ebookName, String Writer, String No_of_Pages, String Price, String Discount, String Language, String Publisher, String Quantity, String Page_Quality, String About_Book, String Image, String pdf, register seller, addebookcat ebookcategory) {
        this.ebookid = ebookid;
        this.ebookName = ebookName;
        this.Writer = Writer;
        this.No_of_Pages = No_of_Pages;
        this.Price = Price;
        this.Discount = Discount;
        this.Language = Language;
        this.Publisher = Publisher;
        this.Quantity = Quantity;
        this.Page_Quality = Page_Quality;
        this.About_Book = About_Book;
        this.Image = Image;
        this.pdf = pdf;
        this.seller = seller;
        this.ebookcategory = ebookcategory;
    }

    public addbook(String ebookName, String Writer, String No_of_Pages, String Price, String Discount, String Language, String Publisher, String Quantity, String Page_Quality, String About_Book, String Image, String pdf, register seller, addebookcat ebookcategory) {
        this.ebookName = ebookName;
        this.Writer = Writer;
        this.No_of_Pages = No_of_Pages;
        this.Price = Price;
        this.Discount = Discount;
        this.Language = Language;
        this.Publisher = Publisher;
        this.Quantity = Quantity;
        this.Page_Quality = Page_Quality;
        this.About_Book = About_Book;
        this.Image = Image;
        this.pdf = pdf;
        this.seller = seller;
        this.ebookcategory = ebookcategory;
    }

    public addbook() {
    }

    public int getEbookid() {
        return ebookid;
    }

    public void setEbookid(int ebookid) {
        this.ebookid = ebookid;
    }

    public String getEbookName() {
        return ebookName;
    }

    public void setEbookName(String ebookName) {
        this.ebookName = ebookName;
    }

    public String getWriter() {
        return Writer;
    }

    public void setWriter(String Writer) {
        this.Writer = Writer;
    }

    public String getNo_of_Pages() {
        return No_of_Pages;
    }

    public void setNo_of_Pages(String No_of_Pages) {
        this.No_of_Pages = No_of_Pages;
    }

    public String getPrice() {
        return Price;
    }

    public void setPrice(String Price) {
        this.Price = Price;
    }

    public String getDiscount() {
        return Discount;
    }

    public void setDiscount(String Discount) {
        this.Discount = Discount;
    }

    public String getLanguage() {
        return Language;
    }

    public void setLanguage(String Language) {
        this.Language = Language;
    }

    public String getPublisher() {
        return Publisher;
    }

    public void setPublisher(String Publisher) {
        this.Publisher = Publisher;
    }

    public String getQuantity() {
        return Quantity;
    }

    public void setQuantity(String Quantity) {
        this.Quantity = Quantity;
    }

    public String getPage_Quality() {
        return Page_Quality;
    }

    public void setPage_Quality(String Page_Quality) {
        this.Page_Quality = Page_Quality;
    }

    public String getAbout_Book() {
        return About_Book;
    }

    public void setAbout_Book(String About_Book) {
        this.About_Book = About_Book;
    }

    public String getImage() {
        return Image;
    }

    public void setImage(String Image) {
        this.Image = Image;
    }

    public addebookcat getEbookcategory() {
        return ebookcategory;
    }

    public register getSellername() {
        return seller;
    }

    public void setSellername(register seller) {
        this.seller = seller;
    }

    public void setEbookcategory(addebookcat ebookcategory) {
        this.ebookcategory = ebookcategory;
    }

    public List<bookrateandreview> getBookrateandreview() {
        return bookrateandreview;
    }

    public void setBookrateandreview(List<bookrateandreview> bookrateandreview) {
        this.bookrateandreview = bookrateandreview;
    }

    public String getPdf() {
        return pdf;
    }

    public void setPdf(String pdf) {
        this.pdf = pdf;
    }

    public register getSeller() {
        return seller;
    }

    public void setSeller(register seller) {
        this.seller = seller;
    }

    public List<cart> getBookincart() {
        return bookincart;
    }

    public void setBookincart(List<cart> bookincart) {
        this.bookincart = bookincart;
    }

    public List<orders> getInorderbook() {
        return inorderbook;
    }

    public void setInorderbook(List<orders> inorderbook) {
        this.inorderbook = inorderbook;
    }

    public List<reviewreply> getBookrateandreviewreply() {
        return bookrateandreviewreply;
    }

    public void setBookrateandreviewreply(List<reviewreply> bookrateandreviewreply) {
        this.bookrateandreviewreply = bookrateandreviewreply;
    }

    @Override
    public String toString() {
        return "addbook{" + "ebookid=" + ebookid + ", ebookName=" + ebookName + ", Writer=" + Writer + ", No_of_Pages=" + No_of_Pages + ", Price=" + Price + ", Discount=" + Discount + ", Language=" + Language + ", Publisher=" + Publisher + ", Quantity=" + Quantity + ", Page_Quality=" + Page_Quality + ", About_Book=" + About_Book + ", Image=" + Image + ", pdf=" + pdf + ", ebookcategory=" + ebookcategory + ", seller=" + seller + ", bookincart=" + bookincart + ", bookrateandreview=" + bookrateandreview + ", bookrateandreviewreply=" + bookrateandreviewreply + ", inorderbook=" + inorderbook + '}';
    }
    

 

  

}
