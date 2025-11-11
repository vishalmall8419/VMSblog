

<%@page import="com.blog.dao.orderdao"%>
<%@page import="com.blog.entities.orders"%>
<%@page import="com.blog.dao.userdao"%>
<%@page import="com.blog.helper.FactoryProvider"%>
<%@page import="java.util.List"%>
<%@page import="com.blog.entities.register"%>
<%  register usersa = (register) session.getAttribute("current-user");

    if (usersa == null) {
        session.setAttribute("message", "You are not logged in yet");
        response.sendRedirect("../login.jsp");
        return;
    } else {
        userdao getstatus = new userdao(FactoryProvider.getfactory());
        List<register> allusersforstatues = getstatus.getusers();

        for (register alluserid : allusersforstatues) {
            register blockbystatus = getstatus.getuserbyid(alluserid.getUserId());
            if (usersa.getUserId() == blockbystatus.getUserId()) {
                if (blockbystatus.getAccountstatus().trim().equals("inactive")) {
                    session.setAttribute("accountStatus", "Your account is temporarly in active ");
                    session.setAttribute("tocontect", "Please contect to our executive");
                    response.sendRedirect("../inactiveUser.jsp");
                }
            }

        }
    }
%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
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
            <% }%>
            };
            ;
        </script>

    </head>
    <body>

        <%@include  file="components/navbar.jsp" %>








        <section id="special-offer" class="bookshelf pb-5 mb-5">

            <div class="section-header align-center">
                <div class="title">
                    <span>Read your book and get lost in new worlds</span>
                </div>
                <h2 class="section-title">Enjoy Your books</h2>
            </div>

            <div class="container">
                <div class="row">
                    <div class="inner-content">
                        <div class="product-list" data-aos="fade-up">
                            <div class="row row-cols-1 row-cols-md-4 g-4 d-flex justify-content-center">
                                <%                                    orderdao orderdao = new orderdao(FactoryProvider.getfactory());
                                    List<orders> myallbooks = orderdao.getorders();
                                    for (orders myodr : myallbooks) {

                                        if (myodr.getInorderuser().getUserId() == users.getUserId()) {
                                %>

                                <div class="product-item">
                                    <figure class="product-style">
                                        <img src="../images/gallery/bookimage/<%=myodr.getInorderbook().getImage()%>" alt="Books" class="product-item">
                                      
                                        <button onclick="window.location.href = 'readbook.jsp?bookpdf=<%=myodr.getInorderbook().getPdf()%>&bookname=<%=myodr.getInorderbook().getEbookName()%>'" type="button" class="add-to-cart" data-product-tile="add-to-cart">Read</button>
                                       
                                    </figure>
                                    <figcaption>
                                        <h3><%=myodr.getInorderbook().getEbookName()%></h3>
                                        <span><%=myodr.getInorderbook().getWriter()%></span>
                                        <div class="item-price">
                                            <span class="btn btn-light" style="border-radius: 5px;"><a href="../images/gallery/bookpdf/<%=myodr.getInorderbook().getPdf()%>" target="blank">Download Now</a></span>
                                        </div>
                                    </figcaption>
                                </div>

                                <%}
                                    }%>
                            </div>
                        </div>
                    </div><!--grid-->
                </div>
            </div><!--inner-content-->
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
<% if (message != null) {%>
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



<script src="js/jquery-1.11.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-HwwvtgBNo3bZJJLYd8oVXjrBZt8cqVSpeBNS5n7C8IVInixGAoxmnlMuBnhbgrkm"
crossorigin="anonymous"></script>
<script src="js/plugins.js"></script>
<script src="js/script.js"></script>
</body>
</html>
