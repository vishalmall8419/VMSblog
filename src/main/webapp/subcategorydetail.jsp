<%-- 
    Document   : topics-detail
    Created on : Aug 31, 2024, 10:38:53 PM
    Author     : vmall
--%>

<%@page import="com.blog.dao.blogDao"%>
<%@page import="com.blog.entities.blog"%>
<%@page import="com.blog.entities.addsubcategory"%>
<%@page import="com.blog.dao.subcategorydao"%>
<%@page import="java.util.List"%>
<%@page import="com.blog.entities.addcategory"%>
<%@page import="com.blog.helper.FactoryProvider"%>
<%@page import="com.blog.dao.categorydao"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!doctype html>
<html lang="en">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">

        <meta name="description" content="">
        <meta name="author" content="">

        <title>VMS Sub Category : Detail</title>

        <!-- CSS FILES -->        
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="shortcut icon" href="images/bmslogos.png" type="image/x-icon">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@500;600;700&family=Open+Sans&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="component/bootstrap-icons.css">
        <link rel="stylesheet" href="component/bootstrap.min.css">
        <link rel="stylesheet" href="css/newsdetail.css">
        <%@include file="component/templatecss.jsp"%>

        <style>
            .container-fluid{
                max-width: 1300px;
            }
            .maincategorybar{
                color: #052bff !important;
            }
            .subcategorybar{
                color: #ff5700 !important;
            }
            h6{
                font-size: 1rem;
                color:black;
            }
            small{
                font-size: 14px;
                color:blue !important;
                text-transform: capitalize !important;
            }
        </style>

    </head>
    <%int subcatid = Integer.parseInt(request.getParameter("subcatid"));
      %>
    <body id="top">
        <%@include file="component/navbar.jsp"%>

        <%
            categorydao allcatde = new categorydao(FactoryProvider.getfactory());
            subcategorydao allsubcatde = new subcategorydao(FactoryProvider.getfactory());
            blogDao allbdao = new blogDao(FactoryProvider.getfactory());
            List<blog> allblog = allbdao.getblogs();
            List<addcategory> allcat = allcatde.getcategory();
            List<addsubcategory> allsubcat = allsubcatde.getsubcategory();
            for (addsubcategory subcatdetail : allsubcat) {
                if (subcatdetail.getSubcategoryid() == subcatid) {

        %>



        <header class="site-header d-flex flex-column justify-content-center align-items-center">
            <div class="container">
                <div class="row justify-content-center align-items-center">

                    <div class="col-lg-5 col-12 mb-5">
                        <nav aria-label="breadcrumb">
                            <ol class="breadcrumb" style="background: transparent;">
                                <li class="breadcrumb-item"><a href="index.jsp">Homepage</a></li>

                                <li class="breadcrumb-item active" aria-current="page"><%=subcatdetail.getAddcategoryinsub().getCategoryname()%></li>
                            </ol>
                        </nav>

                        <h2 class="text-white">Introduction to <br> <%=subcatdetail.getSubcategorytitle()%></h2>

                        <div class="d-flex align-items-center mt-5">
                            <a href="#content" class="btn custom-btn custom-border-btn smoothscroll me-4">Read More</a>

                            <a href="#top" class="custom-icon bi-bookmark smoothscroll"></a>
                        </div>
                    </div>

                    <div class="col-lg-5 col-12">
                        <div class="topics-detail-block bg-white shadow-lg">
                            <img src="images/topics/undraw_Remote_design_team_re_urdx.png" class="topics-detail-block-image img-fluid">
                        </div>
                    </div>

                </div>
            </div>
        </header>

        <!--side bar-->



        <div class="container-fluid d-md-flex align-items-stretch">
            <!-- Page Content  -->
            <div id="content" class="p-4 p-md-5 pt-5">
                <h2 class="mb-4">Introduction to <%=subcatdetail.getSubcategorytitle()%></h2>
                <h5 class="mb-2">Brief Description</h5>
                <p><%=subcatdetail.getBriefdescription()%></p>
                <div class="row my-4">
                    <div class="col-sm">
                        <img src="images/gallery/SubCategoryImage/<%=subcatdetail.getImage()%>" class="topics-detail-block-image img-fluid">
                    </div>
                </div>
                <h5 class="mb-2">Detailed Description</h5>
                <p><%=subcatdetail.getFulldescription()%></p>
                <h6 style="pointer-events:none;display: flex;align-items: center; justify-content: space-between;"> 
                    <div style="display: flex;align-items: center;">
                        <div style="margin-right: .5%;">
                            <img style="height:3em;width:3em; margin-right:1.5%;padding:8.3%; border:2px solid gray;border-radius:100%; " src="images/gallery/userImage/<%=subcatdetail.getAddsubcategorizer().getUserImage()%>">
                        </div>
                        <div>
                            <div style="display: contents;"><%=subcatdetail.getAddsubcategorizer().getUsername()%></div> 
                            <small style="cursor: default;"><%=subcatdetail.getAddsubcategorizer().getType()%></small>
                        </div>
                    </div>  
                </h6>

            </div>
            <%}

                }%>

            <nav id="sidebar" style="position: relative;">
                <div class="p-4 pt-5" style="position: sticky;top:5rem;">
                    <h5>Categories</h5>
                    <ul class="list-unstyled components mb-5">
                        <!--category-->
                        <%
                            for (addcategory cat : allcat) {
                        %>

                        <li>
                            <!--this anket tag is for open Category-->
                            <a href="#Category<%=cat.getCategoryid()%>" data-toggle="collapse" aria-expanded="false" class="dropdown-toggle maincategorybar"><%=cat.getCategoryname()%></a>
                            <ul class="collapse list-unstyled" id="Category<%=cat.getCategoryid()%>">
                                <%
                                    for (addsubcategory subcat : allsubcat) {
                                        if (subcat.getAddcategoryinsub().getCategoryid() == cat.getCategoryid()) {
                                %>
                                <li>
                                    <!--this anket tag is for open SubCategory-->
                                    <a href="#subcategory<%=subcat.getSubcategoryid()%>" data-toggle="collapse" aria-expanded="false" class="dropdown-toggle subcategorybar"><%=subcat.getSubcategorytitle()%></a>
                                    <ul class="collapse list-unstyled" id="subcategory<%=subcat.getSubcategoryid()%>">
                                        <% for (blog blog : allblog) {
                                                if (blog.getAddcategoryinblog().getCategoryid() == cat.getCategoryid() && blog.getAddsubcategoryinblog().getSubcategoryid() == subcat.getSubcategoryid()) {
                                        %>
                                        <li><a href="topics-detail.jsp?blogid=<%=blog.getBlogId()%>"><span class="fa fa-chevron-right mr-2"></span><%=blog.getBlogtitle()%></a></li>

                                        <%

                                                }
                                            }
                                        %>
                                    </ul>   
                                </li>
                                <%
                                        }
                                    }%>
                            </ul>
                        </li>
                        <%}%>

                    </ul>
                    <div class="mb-5">
                        <h5>Related Blog</h5>
                        <div class="tagcloud">
                            <% for (addcategory cat : allcat) {
                                    for (addsubcategory subcat : allsubcat) {
                                        for (blog blog : allblog) {
                                            if (blog.getAddcategoryinblog().getCategoryid() == cat.getCategoryid() && blog.getAddsubcategoryinblog().getSubcategoryid() == subcat.getSubcategoryid()) {
                                                if (blog.getAddsubcategoryinblog().getSubcategoryid() == subcatid) {
                            %>
                            <a href="topics-detail.jsp?blogid=<%=blog.getBlogId()%>" class="tag-cloud-link"><%=blog.getBlogtitle()%></a>
                            <%}
                                            }
                                        }
                                    }
                                }%>
                        </div>
                    </div>
                    <div class="mb-5">
                        <h5>Newsletter</h5>
                        <form action="#" class="subscribe-form">
                            <div class="form-group d-flex">
                                <div class="icon"><span class="icon-paper-plane"></span></div>
                                <input type="text" class="form-control" placeholder="Enter Email Address">
                            </div>
                        </form>
                    </div>
                </div>
            </nav>
        </div>

        <!--sidebar end-->



        <!--recent start-->
        <section class="explore-section" style="padding-top: 100px;" id="section_2">
            <div class="container">

                <div class="col-12 text-center">
                    <h2 class="mb-4">Recent Blogs</h1>
                </div>

            </div>



            <div class="container">



                <div class="tab-content" id="myTabContent">
                    <div class="tab-pane fade show active" id="design-tab-pane" role="tabpanel" aria-labelledby="design-tab" tabindex="0">
                        <div class="row">
                            <div class="col-lg-4 col-md-6 col-12 mb-4 mb-lg-0">
                                <div class="custom-block bg-white shadow-lg">
                                    <a href="topics-detail.jsp">
                                        <div class="d-flex">
                                            <div>
                                                <h5 class="mb-2">Web Design</h5>

                                                <p class="mb-0">Topic Listing Template based on Bootstrap 5</p>
                                            </div>

                                            <span class="badge bg-design rounded-pill ms-auto">14</span>
                                        </div>

                                        <img src="images/topics/undraw_Remote_design_team_re_urdx.png" class="custom-block-image img-fluid" alt="">
                                    </a>
                                </div>
                            </div>

                            <div class="col-lg-4 col-md-6 col-12 mb-4 mb-lg-0">
                                <div class="custom-block bg-white shadow-lg">
                                    <a href="topics-detail.jsp">
                                        <div class="d-flex">
                                            <div>
                                                <h5 class="mb-2">Graphic</h5>

                                                <p class="mb-0">Lorem Ipsum dolor sit amet consectetur</p>
                                            </div>

                                            <span class="badge bg-design rounded-pill ms-auto">75</span>
                                        </div>

                                        <img src="images/topics/undraw_Redesign_feedback_re_jvm0.png" class="custom-block-image img-fluid" alt="">
                                    </a>
                                </div>
                            </div>
                            <div class="col-lg-4 col-md-6 col-12 mb-4 mb-lg-0">
                                <div class="custom-block bg-white shadow-lg">
                                    <a href="topics-detail.jsp">
                                        <div class="d-flex">
                                            <div>
                                                <h5 class="mb-2">Graphic</h5>

                                                <p class="mb-0">Lorem Ipsum dolor sit amet consectetur</p>
                                            </div>

                                            <span class="badge bg-design rounded-pill ms-auto">75</span>
                                        </div>

                                        <img src="images/topics/undraw_Redesign_feedback_re_jvm0.png" class="custom-block-image img-fluid" alt="">
                                    </a>
                                </div>
                            </div>


                        </div>
                    </div>
                </div>
            </div>

        </section>

        <!--recent end-->



        <section class="section-padding section-bg">
            <div class="container">
                <div class="row justify-content-center">

                    <div class="col-lg-5 col-12">
                        <img src="images/rear-view-young-college-student.jpg" class="newsletter-image img-fluid" alt="">
                    </div>

                    <div class="col-lg-5 col-12 subscribe-form-wrap d-flex justify-content-center align-items-center">
                        <form  class="custom-form subscribe-form" action="./newslatterservlet" method="post" role="form">
                            <h4 class="mb-4 pb-2">Get Newsletter</h4>

                            <input type="email" name="subscribeemail" id="subscribe-email" pattern="[^ @]*@[^ @]*" class="form-control" placeholder="Email Address" required="">
                            <input hidden value="topicdetail" name="nspage">
                            <div class="col-lg-12 col-12">
                                <button type="submit" class="form-control">Subscribe</button>
                            </div>
                        </form>
                    </div>

                </div>
            </div>
        </section>
        <footer class="site-footer section-padding">
            <div class="container">
                <div class="row">

                    <div class="col-lg-3 col-12 mb-4 pb-2">
                        <a class="navbar-brand mb-2" href="index.jsp">
                            <div style="background:url('./images/vmsblog logo hd.png') center center no-repeat;background-size: cover;width: 245px; height: 140px;"></div>                        </a>
                    </div>

                    <div class="col-lg-3 col-md-4 col-6">
                        <h6 class="site-footer-title mb-3">Resources</h6>

                        <ul class="site-footer-links">
                            <li class="site-footer-link-item">
                                <a href="#" class="site-footer-link">Home</a>
                            </li>

                            <li class="site-footer-link-item">
                                <a href="#" class="site-footer-link">How it works</a>
                            </li>

                            <li class="site-footer-link-item">
                                <a href="#" class="site-footer-link">FAQs</a>
                            </li>

                            <li class="site-footer-link-item">
                                <a href="#" class="site-footer-link">Contact</a>
                            </li>
                        </ul>
                    </div>

                    <div class="col-lg-3 col-md-4 col-6 mb-4 mb-lg-0">
                        <h6 class="site-footer-title mb-3">Information</h6>

                        <p class="text-white d-flex mb-1">
                            <a href="tel: 305-240-9671" class="site-footer-link">
                                305-240-9671
                            </a>
                        </p>

                        <p class="text-white d-flex">
                            <a href="mailto:info@company.com" class="site-footer-link">
                                info@company.com
                            </a>
                        </p>
                    </div>

                    <div class="col-lg-3 col-md-4 col-12 mt-4 mt-lg-0 ms-auto">
                        <div class="btn" id="google_translate">

                        </div>

                        <p class="copyright-text mt-lg-5 mt-4">Copyright © 2048 Topic Listing Center. All rights reserved.
                            <br><br>Design: <a rel="nofollow" href="https://templatemo.com" target="_blank">TemplateMo</a> Distribution <a href="https://themewagon.com">ThemeWagon</a></p>

                    </div>

                </div>
            </div>
        </footer>




        <!-- JAVASCRIPT FILES -->
        <!--google translate-->
        <script src="http://translate.google.com/translate_a/element.js?cb=loadGoogleTranslate"></script>
        <script>
            function loadGoogleTranslate() {
                new google.translate.TranslateElement("google_translate");
            }
        </script>

        <!--bootstrap-->
        <script src="js/jquery.min.js"></script>
        <script src="js/bootstrap.bundle.min.js"></script>
        <script src="js/jquery.sticky.js"></script>
        <script src="js/custom.js"></script>
        <!-- JAVASCRIPT FILES for bootstrap 4.3 -->
        <script src="js2/bootstrap.min.js"></script>
    </body>
</html>