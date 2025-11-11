<%-- 
    Document   : topics-listing
    Created on : Aug 31, 2024, 10:39:54 PM
    Author     : vmall
--%>

<%@page import="com.blog.entities.addcontent"%>
<%@page import="com.blog.dao.contentdao"%>
<%@page import="com.blog.entities.blog"%>
<%@page import="com.blog.servlets.addblogsservlet"%>
<%@page import="com.blog.dao.blogDao"%>
<%@page import="java.util.Collections"%>
<%@page import="java.util.Arrays"%>
<%@page import="com.blog.entities.addcategory"%>
<%@page import="java.util.List"%>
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

        <title>VMSBLOG : Blogs</title>

        <!-- CSS FILES -->        
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link rel="shortcut icon" href="images/bmslogos.png" type="image/x-icon">
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@500;600;700&family=Open+Sans&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
        <link rel="stylesheet" href="component/bootstrap-icons.css">
        <link rel="stylesheet" href="component/bootstrap.min.css">              
        <%@include  file="component/templatecss.jsp" %>

        <style>
            #search{
                border: 0px !important;
                width: 100% !important;
            }
            #search:focus{
                border: 0px !important;
            }
            #search:hover{
                border: 0px !important;
            }
            @media only screen and (min-width: 575.5px){
                #content{
                    display: flex;
                }

            }
            @media only screen and (min-width: 10px) and (max-width: 575.5px) {
                #toggleButton{
                    display: flex !important;
                }
                #content{
                    display: none;
                }

            }
            @media only screen and (min-width: 10px) and (max-width: 300px) {
                .custom-wrap{
                    flex-wrap:wrap !important;
                }
                .custom-wrap > div > button{
                    margin-top: 5% !important;
                }
            }
            .show {
                color: black;
            }

            .hide {
                color: black;
            }
        </style>

        <%

            String search = request.getParameter("search");
            String sort = request.getParameter("sortby");
            blogDao blogdao = new blogDao(FactoryProvider.getfactory());
            List<blog> allblog = blogdao.getblogs();
            contentdao contdao = new contentdao(FactoryProvider.getfactory());
            List<addcontent> allcontent = contdao.getcontent();

        %>


        <script>
            document.addEventListener('DOMContentLoaded', function () {
                var sort = "<%=sort%>";
                var search = "<%=search%>";
                console.log(sort);

                if (sort === "all") {
                    document.getElementById("all1").selected = true;
                } else if (sort === "recent") {
                    document.getElementById("recent1").selected = true;
                } else if (sort === "atoz") {
                    document.getElementById("atoz1").selected = true;
                } else if (sort === "ztoa") {
                    document.getElementById("ztoa1").selected = true;
                } else if (search != null) {

                }
            });

            function toggleContent() {
                const content = document.getElementById('content');
                const icon = document.getElementById('toggleButton').querySelector('i');

                if (content.style.display === 'none') {
                    content.style.display = 'flex';
                    icon.classList.remove('fa-arrow-up-wide-short');
                    icon.classList.add('fa-arrow-down-short-wide');
                    document.getElementById('toggleButton').classList.remove('show');
                    document.getElementById('toggleButton').classList.add('hide');
                } else {
                    content.style.display = 'none';
                    icon.classList.remove('fa-arrow-down-short-wide');
                    icon.classList.add('fa-arrow-up-wide-short');
                    document.getElementById('toggleButton').classList.remove('hide');
                    document.getElementById('toggleButton').classList.add('show');
                }
            }
        </script>



    </head>

    <body class="topics-listing-page" id="top">

        <%@include file="component/navbar.jsp" %>


        <header class="site-header d-flex flex-column justify-content-center align-items-center">
            <div class="container">
                <div class="row align-items-center">

                    <div class="col-lg-5 col-12">
                        <nav aria-label="breadcrumb">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="index.jsp">Homepage</a></li>
                                <li class="breadcrumb-item active" aria-current="page">Blogs</li>
                            </ol>
                        </nav>

                        <h2 class="text-white">All Blogs</h2>
                    </div>

                </div>
            </div>
        </header>


        <section class="section-padding">
            <div class="container">

                <div class="col-lg-12 col-12 text-center">
                    <h3 class="mb-4">Blogs</h3>
                </div>
                <div class="row d-flex align-items-center position-sticky m-3" style="z-index:4;top: 92px;padding: 0px 10px; border-radius:10px;background: #f5f5f580;backdrop-filter: blur(27px);">
                    <!--hide show button-->
                    <span id="toggleButton" class="show d-none flex-row-reverse m-1" onclick="toggleContent()"><i class="fa-solid fa-arrow-up-wide-short"></i></span>

                    <div class=" row col-lg-12 col-12 d-flex justify-content-between mb-3" style="transition: all ease-in-out 3s;">
                        <!--search-->
                        <div class="col-sm-4">
                            <form action="allblogs.jsp" method="get" class="row row-cols-lg-auto g-3 align-items-center mt-1">
                                <div class="col-12 d-flex flex-row form-control">
                                    <button type="submit" style="border:none;background: transparent;display: flex;"><span class="material-symbols-outlined">search</span></button>
                                    <input type="text" id="search" name="search" placeholder="Search" value="<%if (search != null) {
                                            out.print(search);
                                        }%>">
                                </div>
                            </form>
                        </div>
                        <!--sort--> 
                        <div class="col-sm-6 justify-content-end " id="content" style=" margin-top: 10px;">
                            <form action="allblogs.jsp" method="get">
                                <div  class="custom-wrap row d-flex flex-row g-1 align-items-center mt-1 justify-content-center flex-row " style="flex-wrap: nowrap;">
                                    <div class="col-sm">
                                        <select class="form-select" id="inlineFormSelectPref" name="sortby">
                                            <option  id="all1" value="all">All</option>
                                            <option id="recent1" value="recent">Recent</option>
                                            <option  id="atoz1" value="atoz">A to Z</option>
                                            <option  id="ztoa1" value="ztoa">Z to A</option>
                                        </select>
                                    </div>
                                    <div class="col-sm" style="display: contents;">
                                        <button type="submit" class="btn btn-primary mt-auto">Sort</button>
                                    </div>
                                </div>

                            </form>
                        </div>
                    </div>

                </div>
                <%
                    int totlesearch = 0;
                    if (search != null) {
                        for (blog all : allblog) {

                            if (all.getBlogtitle().trim().toLowerCase().contains(search.trim().toLowerCase()) || all.getBlogbriefdescription().trim().toLowerCase().contains(search.trim().toLowerCase()) || all.getBlogfulldescription().trim().toLowerCase().contains(search.trim().toLowerCase()) || all.getAddsubcategoryinblog().getSubcategorytitle().trim().toLowerCase().contains(search.trim().toLowerCase()) || all.getAddcategoryinblog().getCategoryname().trim().toLowerCase().contains(search.trim().toLowerCase())) {
                                totlesearch++;
                            }
                        }
                    }

                    if (search != null) {

                        if (search.equals("")) {
                        } else {
                %>
                <span class='d-flex justify-content-between'>
                    <% if (totlesearch > 0) {%>
                    <small style = "margin-left: 2%;" > You have Searched for <span  style = "color:blue;" >" <%=search%> "</span> all related topics are here ...</small>
                    <%} else {%>
                    <small style = "margin-left: 2%;" > You have Searched for <span  style = "color:blue;" >" <%=search%> "</span> and no matches found sorry ...!</small>
                    <%}%>
                    <small style = "margin-left: 2%;" > Found <span  style = "color:blue;" >" <%=totlesearch%> "</span> search result</small>
                </span>
                <%}
                    }%>   
                <div class="row row-cols-1 row-cols-md-2 mt-2 g-4">

                    <!-- --------------------------------------- search--------------------------------------------> 





                    <% if (search != null) {

                            if (totlesearch > 0) {
                                for (blog all : allblog) {

                                    if (all.getBlogtitle().trim().toLowerCase().contains(search.trim().toLowerCase()) || all.getBlogbriefdescription().trim().toLowerCase().contains(search.trim().toLowerCase()) || all.getBlogfulldescription().trim().toLowerCase().contains(search.trim().toLowerCase()) || all.getAddsubcategoryinblog().getSubcategorytitle().trim().toLowerCase().contains(search.trim().toLowerCase()) || all.getAddcategoryinblog().getCategoryname().trim().toLowerCase().contains(search.trim().toLowerCase())) {
                    %>
                    <div class="col-lg-4 col-md-6 col-12 mb-4 mb-lg-0">
                        <div class="custom-block bg-white shadow-lg">
                            <a href="topics-detail.jsp?blogid=<%=all.getBlogId()%>" >
                                <div class="d-flex">
                                    <div>
                                        <h5 class="mb-2"><%=all.getBlogtitle()%></h5>

                                        <p class="mb-0"><%=all.getBlogbriefdescription()%></p>
                                    </div>

                                    <span class="badge bg-design rounded-pill ms-auto"><% int t = 0;
                                        for (addcontent cont : allcontent) {
                                            if (cont.getAddcontentinblog().getBlogId() == all.getBlogId()) {
                                                t++;
                                            }
                                        }
                                        if (t <= 0) {
                                            out.print(1);
                                        } else {
                                            out.print(t + 1);
                                        }%></span>
                                </div>

                                <img src="images/gallery/blogImage/<%=all.getBlogimage()%>" class="custom-block-image img-fluid" style="border-radius: 10px;" alt="">
                            </a>
                        </div>
                    </div>
                    <% }

                        }
                    } else {%>
                    <h2>No  result found</h2>
                    <%}

                        }%>



                    <!---------------------------------------------sort----------------------------------------------> 
                    <%
                        if (sort != null) {
                            if (sort.equalsIgnoreCase("all")) {
                                for (blog all : allblog) {
                    %>
                    <div class="col-lg-4 col-md-6 col-12 mb-4 mb-lg-0">
                        <div class="custom-block bg-white shadow-lg">
                            <a href="topics-detail.jsp?blogid=<%=all.getBlogId()%>" >
                                <div class="d-flex">
                                    <div>
                                        <h5 class="mb-2"><%=all.getBlogtitle()%></h5>

                                        <p class="mb-0"><%=all.getBlogbriefdescription()%></p>
                                    </div>

                                    <span class="badge bg-design rounded-pill ms-auto"><% int t = 0;
                                        for (addcontent con : allcontent) {
                                            if (con.getAddcontentinblog().getBlogId() == all.getBlogId()) {
                                                t++;
                                            }
                                        }
                                        if (t <= 0) {
                                            out.print(1);
                                        } else {
                                            out.print(t + 1);
                                        }%></span>
                                </div>

                                <img src="images/gallery/blogImage/<%=all.getBlogimage()%>" class="custom-block-image img-fluid" style="border-radius: 10px;" alt="">
                            </a>
                        </div>
                    </div>
                    <%}

                    } else if (sort.equalsIgnoreCase("recent")) {

                        int Totalblog = 0;
                        for (blog totalblog : allblog) {
                            Totalblog++;
                        }

//                                        collecting all the id in an array
                        int blogidarray[] = new int[Totalblog];
                        int catind = 0;
                        for (blog totalblog : allblog) {
                            blogidarray[catind] = totalblog.getBlogId();
                            catind++;

                        }

//                                     sorted the collected id in decending order and storing the data in the same array 
                        for (int i = 0; i < blogidarray.length - 1; i++) {
                            for (int j = 0; j < blogidarray.length - i - 1; j++) {
                                if (blogidarray[j] < blogidarray[j + 1]) {
                                    int first = blogidarray[j];
                                    blogidarray[j] = blogidarray[j + 1];
                                    blogidarray[j + 1] = first;
                                }
                            }
                        }

                        for (int i = 0; i < Totalblog; i++) {
                            blog blog = blogdao.getblogbyid(blogidarray[i]);

                    %>
                    <div class="col-lg-4 col-md-6 col-12 mb-4 mb-lg-0">
                        <div class="custom-block bg-white shadow-lg">
                            <a href="topics-detail.jsp?blogid=<%=blog.getBlogId()%>" >
                                <div class="d-flex">
                                    <div>
                                        <h5 class="mb-2"><%=blog.getBlogtitle()%></h5>

                                        <p class="mb-0"><%=blog.getBlogbriefdescription()%></p>
                                    </div>

                                    <span class="badge bg-design rounded-pill ms-auto"><% int t = 0;
                                        for (addcontent con : allcontent) {
                                            if (con.getAddcontentinblog().getBlogId() == blog.getBlogId()) {
                                                t++;
                                            }
                                        }
                                        if (t <= 0) {
                                            out.print(1);
                                        } else {
                                            out.print(t + 1);
                                        }%></span>
                                </div>

                                <img src="images/gallery/blogImage/<%=blog.getBlogimage()%>" class="custom-block-image img-fluid" style="border-radius: 10px;" alt="">
                            </a>
                        </div>
                    </div>
                    <%}
                    } else if (sort.equalsIgnoreCase("atoz")) {

                        // Count total categories
                        int totalblog = allblog.size(); // Get the size directly from the list

                        // Collecting all the names in an array
                        String[] blogNameArray = new String[totalblog];
                        int blogNameIndex = 0;

                        for (blog blog : allblog) {
                            blogNameArray[blogNameIndex] = blog.getBlogtitle().trim().toLowerCase();
                            blogNameIndex++;
                        }

                        // Sort the category names
                        Arrays.sort(blogNameArray);

                        for (String blogname : blogNameArray) {
                            for (blog blog : allblog) {

                                if (blog.getBlogtitle().trim().equalsIgnoreCase(blogname)) {

                    %>
                    <div class="col-lg-4 col-md-6 col-12 mb-4 mb-lg-0">
                        <div class="custom-block bg-white shadow-lg">
                            <a href="topics-detail.jsp?blogid=<%=blog.getBlogId()%>" >
                                <div class="d-flex">
                                    <div>
                                        <h5 class="mb-2"><%=blog.getBlogtitle()%></h5>

                                        <p class="mb-0"><%=blog.getBlogbriefdescription()%></p>
                                    </div>

                                    <span class="badge bg-design rounded-pill ms-auto"><% int t = 0;
                                        for (addcontent con : allcontent) {
                                            if (con.getAddcontentinblog().getBlogId() == blog.getBlogId()) {
                                                t++;
                                            }
                                        }
                                        if (t <= 0) {
                                            out.print(1);
                                        } else {
                                            out.print(t + 1);
                                        }%></span>
                                </div>

                                <img src="images/gallery/blogImage/<%=blog.getBlogimage()%>" class="custom-block-image img-fluid" style="border-radius: 10px;" alt="">
                            </a>
                        </div>
                    </div>

                    <%}
                            }
                        }
                    } else if (sort.equalsIgnoreCase("ztoa")) {

                        // Count total categories
                        int totalblog = allblog.size(); // Get the size directly from the list

                        // Collecting all the names in an array
                        String[] blogNameArray = new String[totalblog];
                        int blogNameIndex = 0;

                        for (blog blog : allblog) {
                            blogNameArray[blogNameIndex] = blog.getBlogtitle().trim().toLowerCase();
                            blogNameIndex++;
                        }

                        // Sort the category names in reverse order
                        Arrays.sort(blogNameArray, Collections.reverseOrder());

                        for (String blogname : blogNameArray) {
                            for (blog blog : allblog) {

                                if (blog.getBlogtitle().trim().equalsIgnoreCase(blogname)) {

                    %>
                    <div class="col-lg-4 col-md-6 col-12 mb-4 mb-lg-0">
                        <div class="custom-block bg-white shadow-lg">
                            <a href="topics-detail.jsp?blogid=<%=blog.getBlogId()%>" >
                                <div class="d-flex">
                                    <div>
                                        <h5 class="mb-2"><%=blog.getBlogtitle()%></h5>

                                        <p class="mb-0"><%=blog.getBlogbriefdescription()%></p>
                                    </div>

                                    <span class="badge bg-design rounded-pill ms-auto"><% int t = 0;
                                        for (addcontent con : allcontent) {
                                            if (con.getAddcontentinblog().getBlogId() == blog.getBlogId()) {
                                                t++;
                                            }
                                        }
                                        if (t <= 0) {
                                            out.print(1);
                                        } else {
                                            out.print(t + 1);
                                        }%></span>
                                </div>

                                <img src="images/gallery/blogImage/<%=blog.getBlogimage()%>" class="custom-block-image img-fluid" style="border-radius: 10px;" alt="">
                            </a>
                        </div>
                    </div>
                    <%}
                                }
                            }
                        }
                    } else {
                        if (search == null) {
                            for (blog all : allblog) {
                    %>
                    <!--------------------------------------------//default-->
                    <div class="col-lg-4 col-md-6 col-12 mb-4 mb-lg-0">
                        <div class="custom-block bg-white shadow-lg">
                            <a href="topics-detail.jsp?blogid=<%=all.getBlogId()%>" >
                                <div class="d-flex">
                                    <div>
                                        <h5 class="mb-2"><%=all.getBlogtitle()%></h5>

                                        <p class="mb-0"><%=all.getBlogbriefdescription()%></p>
                                    </div>

                                    <span class="badge bg-design rounded-pill ms-auto"><% int t = 0;
                                        for (addcontent con : allcontent) {
                                            if (con.getAddcontentinblog().getBlogId() == all.getBlogId()) {
                                                t++;
                                            }
                                        }
                                        if (t <= 0) {
                                            out.print(1);
                                        } else {
                                            out.print(t + 1);
                                        }%></span>
                                </div>

                                <img src="images/gallery/blogImage/<%=all.getBlogimage()%>" class="custom-block-image img-fluid" style="border-radius: 10px;" alt="">
                            </a>
                        </div>
                    </div>
                    <%}
                            }
                        }%>



                </div>



            </div>

        </section>


        <section class="section-padding section-bg">
            <div class="container">
                <div class="row">

                    <div class="col-lg-12 col-12">
                        <h3 class="mb-4">Trending Topics</h3>
                    </div>

                    <div class="col-lg-6 col-md-6 col-12 mt-3 mb-4 mb-lg-0">
                        <div class="custom-block bg-white shadow-lg">
                            <a href="topics-detail.jsp">
                                <div class="d-flex">
                                    <div>
                                        <h5 class="mb-2">Investment</h5>

                                        <p class="mb-0">Lorem Ipsum dolor sit amet consectetur</p>
                                    </div>

                                    <span class="badge bg-finance rounded-pill ms-auto">30</span>
                                </div>

                                <img src="images/topics/undraw_Finance_re_gnv2.png" class="custom-block-image img-fluid" alt="">
                            </a>
                        </div>
                    </div>

                    <div class="col-lg-6 col-md-6 col-12 mt-lg-3">
                        <div class="custom-block custom-block-overlay">
                            <div class="d-flex flex-column h-100">
                                <img src="images/businesswoman-using-tablet-analysis.jpg" class="custom-block-image img-fluid" alt="">

                                <div class="custom-block-overlay-text d-flex">
                                    <div>
                                        <h5 class="text-white mb-2">Finance</h5>

                                        <p class="text-white">Lorem ipsum dolor, sit amet consectetur adipisicing elit. Sint animi necessitatibus aperiam repudiandae nam omnis</p>

                                        <a href="topics-detail.jsp" class="btn custom-btn mt-2 mt-lg-3">Learn More</a>
                                    </div>

                                    <span class="badge bg-finance rounded-pill ms-auto">25</span>
                                </div>

                                <div class="social-share d-flex">
                                    <p class="text-white me-4">Share:</p>

                                    <ul class="social-icon">
                                        <li class="social-icon-item">
                                            <a href="#" class="social-icon-link bi-twitter"></a>
                                        </li>

                                        <li class="social-icon-item">
                                            <a href="#" class="social-icon-link bi-facebook"></a>
                                        </li>

                                        <li class="social-icon-item">
                                            <a href="#" class="social-icon-link bi-pinterest"></a>
                                        </li>
                                    </ul>

                                    <a href="#" class="custom-icon bi-bookmark ms-auto"></a>
                                </div>

                                <div class="section-overlay"></div>
                            </div>
                        </div>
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
    </body>
</html>