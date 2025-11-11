<%-- 
    Document   : inedx
    Created on : Sep 24, 2024, 9:55:47 PM
    Author     : vmall
--%>


<%@page import="java.awt.desktop.UserSessionEvent"%>
<%@page import="java.util.Arrays"%>
<%@page import="java.util.Collections"%>
<%@page import="java.util.Collection"%>
<%@page import="java.util.Scanner"%>
<%@page import="java.util.List"%>
<%@page import="com.blog.entities.addbook"%>
<%@page import="com.blog.helper.FactoryProvider"%>
<%@page import="com.blog.dao.bookdao"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

    <head>
        <title>VMS-EBook</title>
        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta name="format-detection" content="telephone=no">
        <meta name="apple-mobile-web-app-capable" content="yes">
        <meta name="author" content="">
        <meta name="keywords" content="">
        <meta name="description" content="">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-4bw+/aepP/YC94hEpVNVgiZdgIC5+VKNBQNGCHeKRQN+PtmoHDEXuppvnDJzQIu9" crossorigin="anonymous">
        <link rel="stylesheet" type="text/css" href="css/normalize.css">
        <link rel="stylesheet" type="text/css" href="icomoon/icomoon.css">
        <link rel="stylesheet" type="text/css" href="css/vendor.css">
        <link rel="stylesheet" type="text/css" href="style.css">

        <style>
            .menu-toggle {
                white-space: nowrap !important;
            }
            .modal {
                position: fixed;
                bottom: auto;
                right: 20px;
                max-width: 300px; /* Set a max width for the modal */
            }
            body{
                overflow: auto !important;
            }

            body ::-webkit-scrollbar{
                display: none !important;
            }
            .modal-backdrop {
                background: transparent;
                opacity: 0;
            }
            .banner-image{
                max-width: 500px;
            }
            @media screen and (max-width:810px){
                .banner-image{
                    max-width:-webkit-fill-available;
                }
            }
        </style>
        <script>
            // Automatically show the message modal after the page loads if there is a message

            <%  String message = (String) session.getAttribute("message");%>
            window.onload = function () {
            <% if (message != null) { %>


                //                 Get the modal element
                var messageModalElement = document.getElementById('messageModal');
//                         Create the modal instance
                var messageModal = new bootstrap.Modal(messageModalElement);

                messageModal.show();

//                           Hide the modal when clicking anywhere in the window
                window.addEventListener('click', function (event) {
                    if (messageModalElement.contains(event.target) === false) {
                        messageModal.hide();
                    }
                });

//                      Automatically hide the modal after 5 seconds
                setTimeout(function () {
                    messageModal.hide();
                }, 500000);
            <% } %>
            };
            ;
        </script>
    </head>

    <% bookdao booksdao = new bookdao(FactoryProvider.getfactory());
        List<addbook> allbook = booksdao.getallbook();

    %>

    <body data-bs-spy="scroll" data-bs-target="#header" tabindex="0">

        <%@include file="components/navbar.jsp"%>

        <section id="billboard">

            <div class="container">
                <div class="row">
                    <div class="col-md-12">

                        <button class="prev slick-arrow">
                            <i class="icon icon-arrow-left"></i>
                        </button>



                        <div class="main-slider pattern-overlay">
                            <%                                Collections.reverse(allbook);
                                int onlytwo = 0;
                                for (addbook a : allbook) {
                                    if (onlytwo < 5) {
                                        onlytwo++;
                            %>
                            <div class="slider-item" style="    display: flex; justify-content: space-evenly;">
                                <div class="banner-content">
                                    <h2 class="banner-title"><%=a.getEbookName()%></h2>
                                    <p class="onlysomeword">
                                        <%=a.getAbout_Book()%>
                                    </p>
                                    <div class="btn-wrap">
                                        <a href="bookdetail.jsp?bookid=<%=a.getEbookid()%>" class="btn btn-outline-accent btn-accent-arrow">Read More<i
                                                class="icon icon-ns-arrow-right"></i></a>
                                    </div>
                                </div><!--banner-content-->
                                <div class="d-flex justify-content-center">
                                    <img src="../images/gallery/bookimage/<%=a.getImage()%>" alt="banner" class="banner-image">
                                </div>
                            </div>
                            <%}
                                }%><!--slider-item-->


                        </div><!--slider-->

                        <button class="next slick-arrow">
                            <i class="icon icon-arrow-right"></i>
                        </button>

                    </div>
                </div>
            </div>

        </section>

        <section id="client-holder" data-aos="fade-up">
            <div class="container">
                <div class="row">
                    <div class="inner-content">
                        <div class="logo-wrap">
                            <div class="grid">
                                <a href="#"><img src="images/client-image1.png" alt="client"></a>
                                <a href="#"><img src="images/client-image2.png" alt="client"></a>
                                <a href="#"><img src="images/client-image3.png" alt="client"></a>
                                <a href="#"><img src="images/client-image4.png" alt="client"></a>
                                <a href="#"><img src="images/client-image5.png" alt="client"></a>
                            </div>
                        </div><!--image-holder-->
                    </div>
                </div>
            </div>
        </section>

        <section id="featured-books" class="py-5 my-5">
            <div class="container">
                <div class="row">
                    <div class="col-md-12">

                        <div class="section-header align-center">
                            <div class="title">
                                <span>Some quality items</span>
                            </div>
                            <h2 class="section-title">Featured Books</h2>
                        </div>

                        <div class="product-list" data-aos="fade-up">
                            <div class="row">
                                <%
                                    int onlyfour = 0;

                                    for (addbook featuredbook : allbook) {
                                      int featurediscount = Integer.parseInt(featuredbook.getDiscount());

                                        if (featurediscount <= 0) {
                                        if (onlyfour < 4) {
                                            onlyfour++;
                                %>
                                <div class="col-md-3">
                                    <div class="product-item">
                                        <form action="../cartservlet" method="post">
                                            <figure class="product-style">
                                                <a href="bookdetail.jsp?bookid=<%=featuredbook.getEbookid()%>">
                                                    <img src="../images/gallery/bookimage/<%=featuredbook.getImage()%>" alt="Books" class="product-item">
                                                </a>
                                                <input hidden value="<%=featuredbook.getEbookid()%>" name="bookid">
                                                <input hidden name="action" value="add">
                                                <% if (users != null) {%>
                                                <input hidden value="<%=users.getUserId()%>" name="buyer">
                                                <%} else {%>
                                                <input hidden value="0" name="buyer">
                                                <%}
                                                    int actualquantity = Integer.parseInt(featuredbook.getQuantity());
                                                    if (actualquantity <= 0) {
                                                %>
                                                <button type="button" class="add-to-cart" style="background: red !important;" data-product-tile="add-to-cart" onclick="outofstock()">Out of Stock</button>
                                                <%} else {%>
                                                <button type="submit" class="add-to-cart" data-product-tile="add-to-cart">Add to Cart</button>
                                                <%}%>
                                            </figure>
                                        </form>
                                        <figcaption>
                                            <h3><a href="bookdetail.jsp?bookid=<%=featuredbook.getEbookid()%>"><%=featuredbook.getEbookName()%></a></h3>
                                            <span><%=featuredbook.getWriter()%></span>
                                            <% if (actualquantity <= 0) {%>
                                            <div class="item-price">₹<%=featuredbook.getPrice()%> <span style="color:red;font-weight:600;font-size: 15px;"> Out Of Stock</span></div>
                                            <small style="margin-top: -5px;">It will be available soon</small>
                                            <%} else {%>
                                            <div class="item-price">₹<%=featuredbook.getPrice()%></div>
                                            <%}%>
                                        </figcaption>
                                    </div>
                                </div>
                                <%}}
                                    }%>

                            </div><!--ft-books-slider-->
                        </div><!--grid-->


                    </div><!--inner-content-->
                </div>

                <div class="row">
                    <div class="col-md-12">

                        <div class="btn-wrap align-right">
                            <a href="#" class="btn-accent-arrow">View all products <i
                                    class="icon icon-ns-arrow-right"></i></a>
                        </div>

                    </div>
                </div>
            </div>
        </section>

        <section id="best-selling" class="leaf-pattern-overlay">
            <div class="corner-pattern-overlay"></div>
            <div class="container">
                <div class="row justify-content-center">

                    <div class="col-md-8">

                        <div class="row">

                            <%
                                int onebestbook = 0;
                                for (addbook featuredbook : allbook) {
                                    if (onebestbook <= 0) {
                                        float finalPrice = Float.parseFloat(String.format("%.2f", Float.parseFloat(featuredbook.getPrice()) - (Float.parseFloat(featuredbook.getPrice()) * Float.parseFloat(featuredbook.getDiscount()) / 100)));


                            %>
                            <div class="col-md-6">
                                <figure class="products-thumb">
                                    <img src="../images/gallery/bookimage/<%=featuredbook.getImage()%> " alt="book" class="single-image">
                                </figure>
                            </div>



                            <div class="col-md-6">
                                <div class="product-entry">
                                    <h2 class="section-title divider">Best Selling Book</h2>

                                    <div class="products-content">
                                        <div class="author-name">By <%=featuredbook.getWriter()%></div>
                                        <h3 class="item-title"><%=featuredbook.getEbookName()%></h3>
                                        <p class='onlysomeword'><%=featuredbook.getAbout_Book()%>.</p>
                                        <div class="item-price d-inline ">₹ <%=finalPrice%></div>
                                        <sup> <s style='display:inline;color: red;'>₹ <%=featuredbook.getPrice()%></s></sup>
                                        <div class="btn-wrap">
                                            <a href="bookdetail.jsp?bookid=<%=featuredbook.getEbookid()%>" class="btn-accent-arrow">shop it now 
                                                <i class="icon icon-ns-arrow-right"></i></a>
                                        </div>
                                    </div>

                                </div>
                            </div>

                            <%}
                                    onebestbook++;
                                }%>

                        </div>
                        <!-- / row -->

                    </div>

                </div>
            </div>
        </section>

        <section id="popular-books" class="bookshelf py-5 my-5">
            <div class="container">
                <div class="row">
                    <div class="col-md-12">

                        <div class="section-header align-center">
                            <div class="title">
                                <span>Some quality items</span>
                            </div>
                            <h2 class="section-title">Popular Books</h2>
                        </div>

                        <ul class="tabs">
                            <li data-tab-target="#all-genre" class="active tab">All Genre</li>
                            <li data-tab-target="#business" class="tab">Business</li>
                            <li data-tab-target="#technology" class="tab">Technology</li>
                            <li data-tab-target="#romantic" class="tab">Romantic</li>
                            <li data-tab-target="#adventure" class="tab">Adventure</li>
                            <li data-tab-target="#fictional" class="tab">Fictional</li>
                        </ul>

                        <div class="tab-content">
                            <div id="all-genre" data-tab-content class="active">
                                <div class="row">

                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item1.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Portrait photography</h3>
                                                <span>Adam Silber</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item2.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Once upon a time</h3>
                                                <span>Klien Marry</span>
                                                <div class="item-price">$ 35.00</div>
                                            </figcaption>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item3.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Tips of simple lifestyle</h3>
                                                <span>Bratt Smith</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item4.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Just felt from outside</h3>
                                                <span>Nicole Wilson</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>

                                </div>
                                <div class="row">

                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item5.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Peaceful Enlightment</h3>
                                                <span>Marmik Lama</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item6.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Great travel at desert</h3>
                                                <span>Sanchit Howdy</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item7.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Life among the pirates</h3>
                                                <span>Armor Ramsey</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item8.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Simple way of piece life</h3>
                                                <span>Armor Ramsey</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>

                                </div>

                            </div>
                            <div id="business" data-tab-content>
                                <div class="row">
                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item2.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Peaceful Enlightment</h3>
                                                <span>Marmik Lama</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item4.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Great travel at desert</h3>
                                                <span>Sanchit Howdy</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item6.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Life among the pirates</h3>
                                                <span>Armor Ramsey</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item8.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Simple way of piece life</h3>
                                                <span>Armor Ramsey</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>

                                </div>
                            </div>

                            <div id="technology" data-tab-content>
                                <div class="row">
                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item1.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Peaceful Enlightment</h3>
                                                <span>Marmik Lama</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item3.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Great travel at desert</h3>
                                                <span>Sanchit Howdy</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item5.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Life among the pirates</h3>
                                                <span>Armor Ramsey</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item7.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Simple way of piece life</h3>
                                                <span>Armor Ramsey</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div id="romantic" data-tab-content>
                                <div class="row">
                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item1.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Peaceful Enlightment</h3>
                                                <span>Marmik Lama</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item3.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Great travel at desert</h3>
                                                <span>Sanchit Howdy</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item5.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Life among the pirates</h3>
                                                <span>Armor Ramsey</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item7.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Simple way of piece life</h3>
                                                <span>Armor Ramsey</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div id="adventure" data-tab-content>
                                <div class="row">
                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item5.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Life among the pirates</h3>
                                                <span>Armor Ramsey</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item7.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Simple way of piece life</h3>
                                                <span>Armor Ramsey</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div id="fictional" data-tab-content>
                                <div class="row">
                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item5.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Life among the pirates</h3>
                                                <span>Armor Ramsey</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="product-item">
                                            <figure class="product-style">
                                                <img src="images/tab-item7.jpg" alt="Books" class="product-item">
                                                <button type="button" class="add-to-cart" data-product-tile="add-to-cart">Add to
                                                    Cart</button>
                                            </figure>
                                            <figcaption>
                                                <h3>Simple way of piece life</h3>
                                                <span>Armor Ramsey</span>
                                                <div class="item-price">$ 40.00</div>
                                            </figcaption>
                                        </div>
                                    </div>
                                </div>
                            </div>

                        </div>

                    </div><!--inner-tabs-->

                </div>
            </div>
        </section>

        <section id="quotation" class="align-center pb-5 mb-5">
            <div class="inner-content">
                <h2 class="section-title divider">Quote of the day</h2>
                <blockquote data-aos="fade-up">
                    <q>“The more that you read, the more things you will know. The more that you learn, the more places
                        you’ll go.”</q>
                    <div class="author-name">Dr. Seuss</div>
                </blockquote>
            </div>
        </section>

        <section id="special-offer" class="bookshelf pb-5 mb-5">

            <div class="section-header align-center">
                <div class="title">
                    <span>Grab your opportunity</span>
                </div>
                <h2 class="section-title">Books with offer</h2>
            </div>

            <div class="container">
                <div class="row">
                    <div class="inner-content">
                        <div class="product-list" data-aos="fade-up">
                            <div class="row">
                                <%
                                    int onlyfour1 = 0;

                                    for (addbook featuredbook : allbook) {
                                        int discount = Integer.parseInt(featuredbook.getDiscount());

                                        if (discount > 0) {

                                            if (onlyfour1 < 4) {
                                                onlyfour1++;
                                                float finalPrice = Float.parseFloat(String.format("%.2f", Float.parseFloat(featuredbook.getPrice()) - (Float.parseFloat(featuredbook.getPrice()) * Float.parseFloat(featuredbook.getDiscount()) / 100)));
                                %>
                                <div class="col-md-3">
                                    <div class="product-item">
                                        <form action="../cartservlet" method="post">
                                            <figure class="product-style">
                                                <a href="bookdetail.jsp?bookid=<%=featuredbook.getEbookid()%>">
                                                    <img src="../images/gallery/bookimage/<%=featuredbook.getImage()%>" alt="Books" class="product-item">
                                                </a>
                                                <input hidden value="<%=featuredbook.getEbookid()%>" name="bookid">
                                                <input hidden name="action" value="add">
                                                <% if (users != null) {%>
                                                <input hidden value="<%=users.getUserId()%>" name="buyer">
                                                <%} else {%>
                                                <input hidden value="0" name="buyer">
                                                <%}
                                                    int actualquantity = Integer.parseInt(featuredbook.getQuantity());
                                                    if (actualquantity <= 0) {
                                                %>
                                                <button type="button" class="add-to-cart" style="background: red !important;" data-product-tile="add-to-cart" onclick="outofstock()">Out of Stock</button>
                                                <%} else {%>
                                                <button type="submit" class="add-to-cart" data-product-tile="add-to-cart">Add to Cart</button>
                                                <%}%>
                                            </figure>
                                        </form>
                                        <figcaption>
                                            <h3><a href="bookdetail.jsp?bookid=<%=featuredbook.getEbookid()%>"><%=featuredbook.getEbookName()%></a></h3>
                                            <span><%=featuredbook.getWriter()%></span>
                                            <% if (actualquantity <= 0) {%>
                                            <div class="item-price">₹<%=finalPrice%> <span style="color:red;font-weight:600;font-size: 15px;"> Out Of Stock</span></div>
                                            <small style="margin-top: -5px;">It will be available soon</small>
                                            <%} else {%>
                                            <div class="item-price">₹<%=finalPrice%></div>
                                            <%}%>
                                        </figcaption>
                                    </div>
                                </div>
                                <%}}
                                    }%>

                            </div><!--ft-books-slider-->
                        </div><!--grid-->


                    </div><!--inner-content-->
                </div>
            </div>
        </section>

        <section id="subscribe">
            <div class="container">
                <div class="row justify-content-center">

                    <div class="col-md-8">
                        <div class="row">

                            <div class="col-md-6">

                                <div class="title-element">
                                    <h2 class="section-title divider">Subscribe to our newsletter</h2>
                                </div>

                            </div>
                            <div class="col-md-6">

                                <div class="subscribe-content" data-aos="fade-up">
                                    <p>Sed eu feugiat amet, libero ipsum enim pharetra hac dolor sit amet, consectetur. Elit
                                        adipiscing enim pharetra hac.</p>
                                    <form id="form">
                                        <input type="text" name="email" placeholder="Enter your email addresss here">
                                        <button class="btn-subscribe">
                                            <span>send</span>
                                            <i class="icon icon-send"></i>
                                        </button>
                                    </form>
                                </div>

                            </div>

                        </div>
                    </div>

                </div>
            </div>
        </section>

        <section id="latest-blog" class="py-5 my-5">
            <div class="container">
                <div class="row">
                    <div class="col-md-12">

                        <div class="section-header align-center">
                            <div class="title">
                                <span>Read our articles</span>
                            </div>
                            <h2 class="section-title">Latest Articles</h2>
                        </div>

                        <div class="row">

                            <div class="col-md-4">

                                <article class="column" data-aos="fade-up">

                                    <figure>
                                        <a href="#" class="image-hvr-effect">
                                            <img src="images/post-img1.jpg" alt="post" class="post-image">
                                        </a>
                                    </figure>

                                    <div class="post-item">
                                        <div class="meta-date">Mar 30, 2021</div>
                                        <h3><a href="#">Reading books always makes the moments happy</a></h3>

                                        <div class="links-element">
                                            <div class="categories">inspiration</div>
                                            <div class="social-links">
                                                <ul>
                                                    <li>
                                                        <a href="#"><i class="icon icon-facebook"></i></a>
                                                    </li>
                                                    <li>
                                                        <a href="#"><i class="icon icon-twitter"></i></a>
                                                    </li>
                                                    <li>
                                                        <a href="#"><i class="icon icon-behance-square"></i></a>
                                                    </li>
                                                </ul>
                                            </div>
                                        </div><!--links-element-->

                                    </div>
                                </article>

                            </div>
                            <div class="col-md-4">

                                <article class="column" data-aos="fade-up" data-aos-delay="200">
                                    <figure>
                                        <a href="#" class="image-hvr-effect">
                                            <img src="images/post-img2.jpg" alt="post" class="post-image">
                                        </a>
                                    </figure>
                                    <div class="post-item">
                                        <div class="meta-date">Mar 29, 2021</div>
                                        <h3><a href="#">Reading books always makes the moments happy</a></h3>

                                        <div class="links-element">
                                            <div class="categories">inspiration</div>
                                            <div class="social-links">
                                                <ul>
                                                    <li>
                                                        <a href="#"><i class="icon icon-facebook"></i></a>
                                                    </li>
                                                    <li>
                                                        <a href="#"><i class="icon icon-twitter"></i></a>
                                                    </li>
                                                    <li>
                                                        <a href="#"><i class="icon icon-behance-square"></i></a>
                                                    </li>
                                                </ul>
                                            </div>
                                        </div><!--links-element-->

                                    </div>
                                </article>

                            </div>
                            <div class="col-md-4">

                                <article class="column" data-aos="fade-up" data-aos-delay="400">
                                    <figure>
                                        <a href="#" class="image-hvr-effect">
                                            <img src="images/post-img3.jpg" alt="post" class="post-image">
                                        </a>
                                    </figure>
                                    <div class="post-item">
                                        <div class="meta-date">Feb 27, 2021</div>
                                        <h3><a href="#">Reading books always makes the moments happy</a></h3>

                                        <div class="links-element">
                                            <div class="categories">inspiration</div>
                                            <div class="social-links">
                                                <ul>
                                                    <li>
                                                        <a href="#"><i class="icon icon-facebook"></i></a>
                                                    </li>
                                                    <li>
                                                        <a href="#"><i class="icon icon-twitter"></i></a>
                                                    </li>
                                                    <li>
                                                        <a href="#"><i class="icon icon-behance-square"></i></a>
                                                    </li>
                                                </ul>
                                            </div>
                                        </div><!--links-element-->

                                    </div>
                                </article>

                            </div>

                        </div>

                        <div class="row">

                            <div class="btn-wrap align-center">
                                <a href="#" class="btn btn-outline-accent btn-accent-arrow" tabindex="0">Read All Articles<i
                                        class="icon icon-ns-arrow-right"></i></a>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </section>

        <section id="download-app" class="leaf-pattern-overlay">
            <div class="corner-pattern-overlay"></div>
            <div class="container">
                <div class="row justify-content-center">
                    <div class="col-md-8">
                        <div class="row">

                            <div class="col-md-5">
                                <figure>
                                    <img src="images/device.png" alt="phone" class="single-image">
                                </figure>
                            </div>

                            <div class="col-md-7">
                                <div class="app-info">
                                    <h2 class="section-title divider">Download our app now !</h2>
                                    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sagittis sed ptibus
                                        liberolectus nonet psryroin. Amet sed lorem posuere sit iaculis amet, ac urna.
                                        Adipiscing fames semper erat ac in suspendisse iaculis.</p>
                                    <div class="google-app">
                                        <img src="images/google-play.jpg" alt="google play">
                                        <img src="images/app-store.jpg" alt="app store">
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>
            </div>
        </section>

        <footer id="footer">
            <div class="container">
                <div class="row">

                    <div class="col-md-4">

                        <div class="footer-item">
                            <div class="company-brand">
                                <img src="images/main-logo.png" alt="logo" class="footer-logo">
                                <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sagittis sed ptibus liberolectus
                                    nonet psryroin. Amet sed lorem posuere sit iaculis amet, ac urna. Adipiscing fames
                                    semper erat ac in suspendisse iaculis.</p>
                            </div>
                        </div>

                    </div>

                    <div class="col-md-2">

                        <div class="footer-menu">
                            <h5>About Us</h5>
                            <ul class="menu-list">
                                <li class="menu-item">
                                    <a href="#">vision</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">articles </a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">careers</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">service terms</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">donate</a>
                                </li>
                            </ul>
                        </div>

                    </div>
                    <div class="col-md-2">

                        <div class="footer-menu">
                            <h5>Discover</h5>
                            <ul class="menu-list">
                                <li class="menu-item">
                                    <a href="#">Home</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">Books</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">Authors</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">Subjects</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">Advanced Search</a>
                                </li>
                            </ul>
                        </div>

                    </div>
                    <div class="col-md-2">

                        <div class="footer-menu">
                            <h5>My account</h5>
                            <ul class="menu-list">
                                <li class="menu-item">
                                    <a href="#">Sign In</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">View Cart</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">My Wishtlist</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">Track My Order</a>
                                </li>
                            </ul>
                        </div>

                    </div>
                    <div class="col-md-2">

                        <div class="footer-menu">
                            <h5>Help</h5>
                            <ul class="menu-list">
                                <li class="menu-item">
                                    <a href="#">Help center</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">Report a problem</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">Suggesting edits</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">Contact us</a>
                                </li>
                            </ul>
                        </div>

                    </div>

                </div>
                <!-- / row -->

            </div>
        </footer>

        <div id="footer-bottom">
            <div class="container">
                <div class="row">
                    <div class="col-md-12">

                        <div class="copyright">
                            <div class="row">

                                <div class="col-md-6">
                                    <p>© 2022 All rights reserved. Free HTML Template by <a
                                            href="https://www.templatesjungle.com/" target="_blank">TemplatesJungle</a></p>
                                </div>

                                <div class="col-md-6">
                                    <div class="social-links align-right">
                                        <ul>
                                            <li>
                                                <a href="#"><i class="icon icon-facebook"></i></a>
                                            </li>
                                            <li>
                                                <a href="#"><i class="icon icon-twitter"></i></a>
                                            </li>
                                            <li>
                                                <a href="#"><i class="icon icon-youtube-play"></i></a>
                                            </li>
                                            <li>
                                                <a href="#"><i class="icon icon-behance-square"></i></a>
                                            </li>
                                        </ul>
                                    </div>
                                </div>

                            </div>
                        </div><!--grid-->

                    </div><!--footer-bottom-content-->
                </div>
            </div>
        </div>
        <% if (message
                    != null) {%>
        <div class="modal fade" style="height: auto;bottom:3%; top:auto;left:auto;" id="messageModal" tabindex="-1" aria-labelledby="messageModalLabel" aria-hidden="true">
            <div class="modal-dialog">

                <div class="modal-content" style="background:#ffa5a561;">
                    <div class="modal-header">
                        <h5 class="modal-title" id="messageModalLabel">Message</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body" style="color: red;">
                        <%= message%>
                        <% if (users == null) { %>
                        <div class="row d-flex justify-content-around mb-1">
                            <a href="../login.jsp" class="btn btn-primary btn-sm col-sm-5">Login</a>
                            <a href="../registration.jsp" class="btn btn-primary btn-sm col-sm-5">Register</a>
                        </div>
                        <%}%>
                    </div>

                </div>
            </div>
        </div>
        <%    session.removeAttribute("message");
            }%>


        <script>
            // Function to limit text to 100 words for each div with the "content" class
            function limitTextTo100Words() {
                const contentDivs = document.getElementsByClassName('onlysomeword');

                for (let div of contentDivs) {
                    const text = div.innerText || div.textContent;
                    // Split the text into words
                    const words = text.split(' ');

                    // Check if more than 100 words
                    if (words.length > 40) {
                        // Join the first 100 words and add '...'
                        const limitedText = words.slice(0, 40).join(' ') + `......`;

                        // Set the limited text
                        div.innerText = limitedText;
                    }
                }
            }

            // Call the function to limit text for all divs with the "content" class
            limitTextTo100Words();

            function outofstock() {
                Swal.fire({
                    icon: 'warning',
                    title: 'Out of Stock',
                    text: 'Sorry, this item is currently out of stock. Please check back later!',
                    confirmButtonText: 'OK',
                    backdrop: true,
                    toast: false,
                    timer: 5000 // Optional: auto close after 5 seconds
                });
            }

// Call the function when needed
            outofstock();

        </script>
        <script src="js/jquery-1.11.0.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.bundle.min.js"
                integrity="sha384-HwwvtgBNo3bZJJLYd8oVXjrBZt8cqVSpeBNS5n7C8IVInixGAoxmnlMuBnhbgrkm"
        crossorigin="anonymous"></script>
        <script src="js/plugins.js"></script>
        <script src="js/script.js"></script>

    </body>

</html>