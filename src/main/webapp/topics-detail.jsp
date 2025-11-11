<%-- 
    Document   : topics-detail
    Created on : Aug 31, 2024, 10:38:53 PM
    Author     : vmall
--%>

<%@page import="com.blog.entities.addcontent"%>
<%@page import="com.blog.dao.contentdao"%>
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

        <title>VMS Blog : Detail</title>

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
                max-width: 15000px;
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
            #sidebar:nth-child(1){
                display:block;
            }
            .headingsidebarright{
                display: none
            }

            @media only screen and (min-width: 1800px){
                #sidebar:nth-child(1){
                    display:block;
                }
                .headingsidebarright{
                    display: none;
                }
                .rightsidebar{
                    position: sticky;
                    top:5rem;
                }
            }
            @media only screen and (min-width: 1200px) and (max-width: 1800px) {
                #sidebar:nth-child(1){
                    display:block;
                }
                .headingsidebarright{
                    display: none;
                }
                .rightsidebar{
                    position: static;
                    top:5rem;
                }
            }
            @media only screen and (min-width: 0px) and (max-width: 1200px) {
                #sidebar:nth-child(1){
                    display:none;
                }
                .headingsidebarright{
                    display: block;
                }
                .rightsidebar{
                    position: sticky;
                    top:5rem;
                }
            }
            h2{
                font-size: 30px !important ;
                color: #707070;
            }
            p{
                font-size: 18px;
            }
            .controls-container {
                position: fixed;
                bottom: 4%;
                right: 4%;
                display: flex;
                flex-direction: column;
                align-items: center;
                width: 80px; /* Fixed width to prevent layout shift */
                max-width: 80px; /* Prevents resizing */
            }

            .speed-controller {
                padding: 10px;
                padding: 10px 6px 15px 6px;
                transform: rotate(180deg);
                border-radius: 5px;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.2);
                background: #007bff;
                margin-bottom: 10px;
                z-index: -1;
                writing-mode: vertical-lr;
                display: flex;
                flex-direction: row-reverse;
            }
            .floating-button {
                background-color: #007bff;
                color: white;
                border: none;
                border-radius: 50%;
                width: 60px;
                height: 60px;
                font-size: 24px;
                cursor: pointer;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.2);
            }

            /* Media Queries for Responsiveness */
            @media (max-width: 600px) {
                .controls-container {
                    right: 2%; /* Adjusts position on smaller screens */
                }

                .floating-button {
                    width: 50px; /* Smaller button */
                    height: 50px; /* Smaller button */
                    font-size: 20px; /* Smaller icon */
                }

                .speed-controller {
                    padding: 8px; /* Less padding for smaller screens */
                }

                #speech-rate {
                    width: 30px; /* Smaller slider */
                }
            }

            @media (max-width: 400px) {
                .controls-container {
                    right: 1%; /* Further adjustment for very small screens */
                }

                .floating-button {
                    width: 40px; /* Even smaller button */
                    height: 40px; /* Even smaller button */
                    font-size: 18px; /* Even smaller icon */
                }

                .speed-controller {
                    padding: 5px; /* Less padding */
                }
            }


        </style>

    </head>
    <%int blogid = Integer.parseInt(request.getParameter("blogid"));
        categorydao allcatde = new categorydao(FactoryProvider.getfactory());
        subcategorydao allsubcatde = new subcategorydao(FactoryProvider.getfactory());
        contentdao contentdao = new contentdao(FactoryProvider.getfactory());
        blogDao allbdao = new blogDao(FactoryProvider.getfactory());
        List<blog> allblog = allbdao.getblogs();
        List<blog> allblogs = allbdao.getblogs();
        List<addcontent> allcontent = contentdao.getcontent();
        List<addcategory> allcat = allcatde.getcategory();
        List<addsubcategory> allsubcat = allsubcatde.getsubcategory();
    %>
    <body id="top">
        <%@include file="component/navbar.jsp"%>

        <%if (blogid <= 0) {%>

        <header class="site-header d-flex flex-column justify-content-center align-items-center">
            <div class="container">
                <div class="row justify-content-center align-items-center">

                    <div class="col-lg-5 col-12 mb-5">
                        <nav aria-label="breadcrumb">
                            <ol class="breadcrumb" style="background: transparent;">
                                <li class="breadcrumb-item"><a href="index.jsp">Homepage</a></li>

                                <li class="breadcrumb-item active" aria-current="page">Category</li>
                            </ol>
                        </nav>

                        <h2 class="text-white">Introduction to VMSBlog<br> </h2>
                        <p style="color: red;">No Topic Selected</p>
                        <small style="color:white !important;">Please choose some topics from side bar</small>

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
            <div id="content1" class="p-4 p-md-5 pt-5">
                <h1 class="text-center">Welcome to VMSBlog</h1>
                <h2 style="font-size: 46px !important;
                    color: black !important" class="text-center">Your Go-To Source for Insightful Content</h2>

                <section class="mt-5">
                    <h3>Introduction</h3>
                    <p>Welcome to VMSBlog, where we blend passion with knowledge to deliver a unique blogging experience. My name is Vishal Mall, and I’m thrilled to share my thoughts, ideas, and insights with you through this platform. Whether you're here to learn something new, find inspiration, or simply explore topics that pique your interest, VMSBlog has something for everyone.</p>
                    <p id="content2">In an age where information is abundant yet often overwhelming, VMSBlog stands out as a beacon of thoughtful content. Here, we prioritize quality over quantity, curating articles that are not only informative but also engaging. Each post is crafted with care, aiming to provide value to our readers while fostering a sense of community and dialogue.</p>
                </section>

                <section class="mt-5" >
                    <h3>The Vision Behind VMSBlog</h3>
                    <p>At VMSBlog, the vision is simple yet powerful: to create a space where diverse topics can be explored in depth, promoting learning and discussion. I believe that every person has a story to tell and a perspective to share. Through this blog, I hope to highlight various viewpoints and inspire others to express their own thoughts and experiences.</p>
                    <p  id="content3">The name VMSBlog is a tribute to my identity—Vishal Mall, but it’s also about you, the reader. "VMS" can stand for "Vishal’s Multi-Subject" blog, representing the wide range of topics we cover. This inclusivity is key; I aim to create a welcoming space for everyone, regardless of background or interest.</p>
                </section>

                <section class="mt-5">
                    <h3>What Can You Expect from VMSBlog?</h3>
                    <ul>
                        <li><strong>Diverse Topics:</strong> VMSBlog covers a plethora of subjects, including technology, lifestyle, personal development, travel, health, and more.</li>
                        <li><strong>In-Depth Articles:</strong> Each blog post is a deep dive into the subject matter, providing thorough research and credible sources.</li>
                        <li><strong>Engaging Community:</strong> Readers are encouraged to engage with the content by leaving comments and sharing their thoughts.</li>
                        <li><strong>Regular Updates:</strong> Expect regular updates and new content to keep you informed about the latest trends and ideas.</li>
                        <li><strong>Personal Touch:</strong> Each post aims to infuse my personality, making the reading experience enjoyable and relatable.</li>
                    </ul>
                </section>

                <section class="mt-5">
                    <h3>How to Navigate VMSBlog</h3>
                    <p>Upon entering VMSBlog, you’ll find a user-friendly interface designed for easy navigation. The homepage showcases featured articles, trending topics, and recent posts, allowing you to quickly find what interests you. You can explore categories to dive deeper into specific subjects or use the search function to find particular topics.</p>
                </section>

                <section class="mt-5">
                    <h3>Getting Involved</h3>
                    <p>One of the most exciting aspects of VMSBlog is the opportunity for reader involvement. If you have an idea for a topic you’d like to see covered, I encourage you to reach out! Guest contributions are welcome, and I’m always open to collaborating with fellow bloggers or anyone passionate about sharing their knowledge.</p>
                    <p>Additionally, follow VMSBlog on social media platforms to stay updated on new posts, behind-the-scenes insights, and community events.</p>
                </section>

                <section class="mt-5">
                    <h3>Conclusion</h3>
                    <p>In conclusion, VMSBlog is more than just a collection of articles; it’s a platform for exploration, connection, and growth. My mission is to provide you with content that informs, inspires, and sparks curiosity. Whether you’re looking for practical advice, personal stories, or just a good read, you’ll find it here.</p>
                    <p>Thank you for joining me on this journey. I invite you to explore, engage, and enjoy all that VMSBlog has to offer. Your thoughts and experiences are what truly make this blog come alive, and I can’t wait to see where our shared journey takes us!</p>
                </section>
            </div>

            <nav id="sidebar" style="position: relative;">
                <div class="p-4 pt-5" style="position: sticky;
                     top:5rem;">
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
                        <h5>Related Blogs</h5>
                        <div class="tagcloud">
                            <% for (addcategory cat : allcat) {
                                    for (addsubcategory subcat : allsubcat) {
                                        //                                        
                                        for (blog blog : allblog) {
                                            if (blog.getAddcategoryinblog().getCategoryid() == cat.getCategoryid() && blog.getAddsubcategoryinblog().getSubcategoryid() == subcat.getSubcategoryid()) {

                            %>
                            <a href="topics-detail.jsp?blogid=<%=blog.getBlogId()%>" class="tag-cloud-link"><%=blog.getBlogtitle()%></a>
                            <%}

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

            </nav>
        </div>



        <!--if choosen topic-->

        <%} else {
            for (blog blogtopic : allblog) {
                if (blogtopic.getBlogId() == blogid) {

        %>



        <header class="site-header d-flex flex-column justify-content-center align-items-center">
            <div class="container">
                <div class="row justify-content-center align-items-center">

                    <div class="col-lg-5 col-12 mb-5">
                        <nav aria-label="breadcrumb">
                            <ol class="breadcrumb" style="background: transparent;">
                                <li class="breadcrumb-item"><a href="index.jsp">Homepage</a></li>

                                <li class="breadcrumb-item active" aria-current="page"><%=blogtopic.getAddsubcategoryinblog().getSubcategorytitle()%></li>
                            </ol>
                        </nav>

                        <h2 class="text-white"><%=blogtopic.getBlogtitle()%></h2>

                        <div class="d-flex align-items-center mt-5">
                            <a href="#content" class="btn custom-btn custom-border-btn smoothscroll me-4">Read More</a>

                            <a href="#top" class="custom-icon bi-bookmark smoothscroll"></a>
                        </div>
                    </div>

                    <div class="col-lg-5 col-12">
                        <%if (blogtopic.getBlogimage() == null) { %>
                        <div class="topics-detail-block bg-white shadow-lg">
                            <img src="images/topics/undraw_Remote_design_team_re_urdx.png" class="topics-detail-block-image img-fluid">
                        </div>
                        <%} else {%>
                        <div class="topics-detail-block bg-white shadow-lg">
                            <img src="images/gallery/blogImage/<%=blogtopic.getBlogimage()%>" class="topics-detail-block-image img-fluid">
                        </div>
                        <%}%>
                    </div>

                </div>
            </div>
        </header>

        <!--side bar-->



        <div class="container-fluid d-md-flex align-items-stretch">
            <!-- Page Content  -->
            <nav id="sidebar" style="position: relative;
                 min-width: 240px !important;
                 max-width: 270px;
                 border-left: 0px;
                 border-right:1px solid rgba(0, 0, 0, 0.05);
                 ; ">
                <div class="p-4 pt-5" style="position: sticky;
                     top:5rem;">
                    <div>
                        <div class="mb-5">
                            <%
                                int heading = 0;
                                for (blog blog : allblogs) {
                                    if (blog.getBlogId() == blogid) {
                                        for (addcontent cont : blog.getAddcontentinblog()) {
                                            if (cont.getAddcontentinblog().getBlogId() == blogid) {
                                                heading++;
                                            }
                                        }
                                    }
                                }
                                if (heading > 0) {

                            %>

                            <h5>Headings</h5>
                            <div class="tagcloud">

                                <%   for (blog blog : allblogs) {
                                        if (blog.getBlogId() == blogid) {
                                            for (addcontent cont : blog.getAddcontentinblog()) {
                                                if (cont.getAddcontentinblog().getBlogId() == blogid) {

                                %>
                                <a href="topics-detail.jsp?blogid=<%=blog.getBlogId()%>#<%=cont.getContentId()%>" class="tag-cloud-link"><%=cont.getContentHeading()%></a>
                                <%
                                                }
                                            }
                                        }
                                    }

                                %>
                            </div>
                            <%}%>
                        </div>
                        <div class="mb-5">
                            <h5>Related Blog</h5>
                            <div class="tagcloud">

                                <%   int activesubcat = 0;
                                    for (addcategory cat : allcat) {
                                        for (addsubcategory subcat : allsubcat) {
                                            for (blog blog : allblog) {
                                                if (blog.getAddcategoryinblog().getCategoryid() == cat.getCategoryid() && blog.getAddsubcategoryinblog().getSubcategoryid() == subcat.getSubcategoryid()) {
                                                    if (blogid == blog.getBlogId()) {
                                                        activesubcat = subcat.getSubcategoryid();
                                                    }
                                                    if (blog.getAddsubcategoryinblog().getSubcategoryid() == activesubcat) {
                                %>
                                <a href="topics-detail.jsp?blogid=<%=blog.getBlogId()%>" class="tag-cloud-link"><%=blog.getBlogtitle()%></a>
                                <%
                                                    }
                                                }

                                            }
                                        }
                                    }

                                %>
                            </div>
                        </div>
                    </div>
                </div>
            </nav>

            <div id="content" class="p-4 p-md-5 pt-5">
                <!--blog-->
                <div>
                    <h2 style="font-size: 46px !important;
                        color: black !important" class="mb-4"><%=blogtopic.getBlogtitle()%></h2>
                    <p><%=blogtopic.getBlogbriefdescription()%></p>
                    <div class="row my-4">
                        <div class="col-sm">
                            <img src="images/gallery/blogImage/<%=blogtopic.getBlogimage()%>" class="topics-detail-block-image img-fluid">
                        </div>
                    </div>
                    <div id="asda"></div>
                    <h5 class="mb-2">Detailed Description</h5>
                    <p><%=blogtopic.getBlogfulldescription()%></p>
                    <h6 style="pointer-events:none;
                        margin: 20px 0px;
                        display: flex;
                        align-items: center;
                        justify-content: space-between;"> 
                        <div style="display: flex;
                             align-items: center;">
                            <div style="margin-right: .5%;">
                                <img style="height:3em;
                                     width:3em;
                                     margin-right:1.5%;
                                     padding:8.3%;
                                     border:2px solid gray;
                                     border-radius:100%; " src="images/gallery/userImage/<%=blogtopic.getAddblogger().getUserImage()%>">
                            </div>
                            <div>
                                <div style="display: contents;"><%=blogtopic.getAddblogger().getUsername()%></div> 
                                <small style="cursor: default;"><%=blogtopic.getAddblogger().getType()%></small>
                            </div>
                        </div>  
                        <div>
                            <div >
                                <div class="time-display" 
                                      data-date=" <%=blogtopic.getBlogdate()%>" 
                                      data-time="<%=blogtopic.getBlogtime()%><">
                                </div>
                            </div>
                        </div>
                    </h6>
                </div>
                <%}

                    }%>
                <!--blog content-->
                <div>
                    <%
                        for (addcontent content : allcontent) {
                            if (content.getAddcontentinblog().getBlogId() == blogid) {
                    %>
                    <div id="<%=content.getContentId()%>">
                        <!--dont remove this tag-->
                    </div>
                    <h5  class="mb-2"><%=content.getContentHeading()%></h5>
                    <%if (content.getContentimage() != null) {%>
                    <div class="row my-4">
                        <div class="col-sm">
                            <img src="images/gallery/blogImage/<%=content.getContentimage()%>" class="topics-detail-block-image img-fluid">
                        </div>
                    </div>
                    <%}%>
                    <p><%=content.getContentdescription()%></p>
                    <h6 style="pointer-events:none;
                        display: flex;
                        align-items: center;
                        justify-content: space-between;"> 
                        <div style="display: flex;
                             align-items: center;">
                            <div style="margin-right: .5%;">
                                <img style="height:3em;
                                     width:3em;
                                     margin-right:1.5%;
                                     padding:8.3%;
                                     border:2px solid gray;
                                     border-radius:100%; " src="images/gallery/userImage/<%=content.getAddcontentinblog().getAddblogger().getUserImage()%>">
                            </div>
                            <div>
                                <div style="display: contents;"><%=content.getAddcontentinblog().getAddblogger().getUsername()%></div> 
                                <small style="cursor: default;"><%=content.getAddcontentinblog().getAddblogger().getType()%></small>
                            </div>
                        </div>  
                        <div>
                            <div class="time-display" 
                                  data-date="  <%=content.getContentdate()%> " 
                                  data-time=" <%=content.getContenttime()%>">
                            </div>
                        </div>
                    </h6>
                    <%}
                        }%>
                </div>
            </div>
            <!--side bar-->

            <nav id="sidebar" style="position: relative;
                 min-width: 230px !important;
                 max-width: 270px;">
                <div class="p-4 pt-5 rightsidebar">
                    <div>
                        <div class="headingsidebarright">
                            <div class="mb-5">
                                <h5>Headings</h5>
                                <div class="tagcloud">

                                    <%
                                        int activesubcat1 = 0;
                                        for (addcategory cat : allcat) {
                                            for (addsubcategory subcat : allsubcat) {
                                                for (blog blog : allblog) {
                                                    if (blog.getAddcategoryinblog().getCategoryid() == cat.getCategoryid() && blog.getAddsubcategoryinblog().getSubcategoryid() == subcat.getSubcategoryid()) {
                                                        if (blogid == blog.getBlogId()) {
                                                            activesubcat1 = subcat.getSubcategoryid();
                                                        }
                                                        if (blog.getAddsubcategoryinblog().getSubcategoryid() == activesubcat1) {
                                                            for (addcontent cont : allcontent) {

                                    %>
                                    <a href="topics-detail.jsp?blogid=<%=blog.getBlogId()%>#<%=cont.getContentId()%>" class="tag-cloud-link"><%=cont.getContentHeading()%></a>
                                    <%
                                                            }
                                                        }
                                                    }

                                                }
                                            }
                                        }

                                    %>
                                </div>
                            </div>
                            <div class="mb-5">
                                <h5>Related Blog</h5>
                                <div class="tagcloud">

                                    <%                                int activesubcat = 0;
                                        for (addcategory cat : allcat) {
                                            for (addsubcategory subcat : allsubcat) {
                                                for (blog blog : allblog) {
                                                    if (blog.getAddcategoryinblog().getCategoryid() == cat.getCategoryid() && blog.getAddsubcategoryinblog().getSubcategoryid() == subcat.getSubcategoryid()) {
                                                        if (blogid == blog.getBlogId()) {
                                                            activesubcat = subcat.getSubcategoryid();
                                                        }
                                                        if (blog.getAddsubcategoryinblog().getSubcategoryid() == activesubcat) {
                                    %>
                                    <a href="topics-detail.jsp?blogid=<%=blog.getBlogId()%>" class="tag-cloud-link"><%=blog.getBlogtitle()%></a>
                                    <%
                                                        }
                                                    }

                                                }
                                            }
                                        }

                                    %>
                                </div>
                            </div>
                        </div>
                        <h5>Categories</h5>
                        <ul class="list-unstyled components mb-5">
                            <!--category-->
                            <%                            for (addcategory cat : allcat) {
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
                            <h5>Newsletter</h5>
                            <form action="#" class="subscribe-form">
                                <div class="form-group d-flex">
                                    <div class="icon"><span class="icon-paper-plane"></span></div>
                                    <input type="text" class="form-control" placeholder="Enter Email Address">
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </nav>
            <!--sidebar end-->
        </div>


        <%}%>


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
                            <div style="background:url('./images/vmsblog logo hd.png') center center no-repeat;
                                 background-size: cover;
                                 width: 245px;
                                 height: 140px;"></div>                        </a>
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

        <!--================text to speach button  -==================-->

        <div class="controls-container">
            <!-- Speed controller --> 
            <div class="speed-controller" id="spcontrol">
                <input type="range" id="speech-rate" min="0" max="5" step="1" value="1">
                <span id="rate-value" style="transform: rotate(90deg); padding: 8px 0px; margin: 0px 0px 5px 0px; border-radius: 4px; border: 1px solid gray; background: white;">1</span>
            </div>
        </div>

        <!-- JAVASCRIPT FILES -->
        <!-- google translate -->
        <script src="http://translate.google.com/translate_a/element.js?cb=loadGoogleTranslate"></script>
        <script>
            function loadGoogleTranslate() {
                new google.translate.TranslateElement("google_translate");
            }
        </script>

        <% for (blog blogtopic : allblog) {
                if (blogtopic.getBlogId() == blogid) {%>
        <script>
            const button = document.getElementById('spcontrol');
            const rateSlider = document.getElementById('speech-rate');
            const rateValue = document.getElementById('rate-value');
            const descriptions = [
                `<%=blogtopic.getBlogbriefdescription()%>`,
                `<%=blogtopic.getBlogfulldescription()%>`,
            <% for (addcontent content : allcontent) {%>
                `<%=content.getContentdescription()%>`,
            <% } %>
            ];

            let speechIndex = 0;
            const utterance = new SpeechSynthesisUtterance();

            // Check local storage to see if speaking
            const isSpeaking = localStorage.getItem('isSpeaking') === 'true';
            if (isSpeaking) {
                button.style.backgroundColor = '#dc3545'; // Change color to indicate speaking
                readNext(); // Start reading if it was speaking
            }

            // Start reading when the button is clicked
            rateSlider.onchange = function () {
                if (speechIndex === 0) { // Only reset if starting fresh
                    readNext();
                    button.style.backgroundColor = '#dc3545'; // Change color to indicate speaking
                    rateValue.innerText = rateSlider.value;
                } else {
                    rateValue.innerText = rateSlider.value;
                    window.speechSynthesis.cancel(); // Stop speech
                    resetSpeech();
                }
            };

            function readNext() {
                if (speechIndex < descriptions.length) {
                    utterance.text = descriptions[speechIndex];
                    utterance.rate = rateSlider.value; // Set speech rate from slider
                    window.speechSynthesis.speak(utterance);
                    speechIndex++;

                    utterance.onend = () => {
                        readNext(); // Read next description after finishing
                    };

                    // Save speaking state to local storage
                    localStorage.setItem('isSpeaking', 'true');
                } else {
                    resetSpeech();
                }
            }

            function resetSpeech() {
                speechIndex = 0;
                button.style.backgroundColor = '#007bff'; // Reset color
                localStorage.setItem('isSpeaking', 'false'); // Update local storage
            }

        </script>
        <% }
            }%>

        <!--bootstrap-->
        <!-- Option 1: jQuery and Bootstrap Bundle (includes Popper) -->
        <script src="https://cdn.jsdelivr.net/npm/jquery@3.5.1/dist/jquery.slim.min.js"
                integrity="sha384-DfXdz2htPH0lsSSs5nCTpuj/zy4C+OGpamoFVy38MVBnE+IbbVYUew+OrCXaRkfj"
        crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"
                integrity="sha384-Fy6S3B9q64WdZWQUiU+q4/2Lc9npb8tCaSX9FK7E8HnRr0Jz8D6OP9dO5Vg3Q9ct"
        crossorigin="anonymous"></script>
        <script src="js/jquery.min.js"></script>
        <script src="js/bootstrap.bundle.min.js"></script>
        <script src="js/jquery.sticky.js"></script>
        <script src="js/custom.js"></script>
        <!-- JAVASCRIPT FILES for bootstrap 4.3 -->
        <script src="js2/bootstrap.min.js"></script>

        <script>
            // Function to get relative time string
            function getRelativeTimeString(dateStr, timeStr) {
                // Parse the input date and time
                const [day, month, year] = dateStr.split('/');
                const [hours, minutes, seconds] = timeStr.split(':');

                // Convert month name to number (jan = 0)
                const monthMap = {
                    'jan': 0, 'feb': 1, 'mar': 2, 'apr': 3, 'may': 4, 'jun': 5,
                    'jul': 6, 'aug': 7, 'sep': 8, 'oct': 9, 'nov': 10, 'dec': 11
                };

                // Create date object
                const inputDate = new Date(year, monthMap[month.toLowerCase()], parseInt(day),
                        parseInt(hours), parseInt(minutes), parseInt(seconds));
                const currentDate = new Date();

                // Calculate time difference in seconds
                const diffInSeconds = Math.floor((currentDate - inputDate) / 1000);

                // Less than 60 seconds
                if (diffInSeconds < 60) {
                    return diffInSeconds + " second" + (diffInSeconds !== 1 ? 's' : '') + " ago";
                }

                // Less than 60 minutes
                const diffInMinutes = Math.floor(diffInSeconds / 60);
                if (diffInMinutes < 60) {
                    return diffInMinutes + " minute" + (diffInMinutes !== 1 ? 's' : '') + " ago";
                }

                // Less than 24 hours
                const diffInHours = Math.floor(diffInMinutes / 60);
                if (diffInHours < 24) {
                    return diffInHours + " hour" + (diffInHours !== 1 ? 's' : '') + " ago";
                }

                // Less than 7 days
                const diffInDays = Math.floor(diffInHours / 24);
                if (diffInDays < 7) {
                    return diffInDays + " day" + (diffInDays !== 1 ? 's' : '') + " ago";
                }

                // Less than 4 weeks
                const diffInWeeks = Math.floor(diffInDays / 7);
                if (diffInWeeks < 4) {
                    return diffInWeeks + " week" + (diffInWeeks !== 1 ? 's' : '') + " ago";
                }

                // Less than 12 months
                const diffInMonths = Math.floor(diffInDays / 30.44); // Average days in a month
                if (diffInMonths < 12) {
                    return diffInMonths + " month" + (diffInMonths !== 1 ? 's' : '') + " ago";
                }

                // Years
                const diffInYears = Math.floor(diffInDays / 365.25); // Account for leap years
                if (diffInYears < 10) {
                    return diffInYears + " year" + (diffInYears !== 1 ? 's' : '') + " ago";
                }

                // Decade or more
                return 'decade ago';
            }

            // Function to update all time displays
            function updateAllTimeDisplays() {
                var timeElements = document.getElementsByClassName('time-display');
                for (var i = 0; i < timeElements.length; i++) {
                    var element = timeElements[i];
                    var dateStr = element.getAttribute('data-date');
                    var timeStr = element.getAttribute('data-time');
                    element.innerHTML = getRelativeTimeString(dateStr, timeStr);
                }
            }

            // Initialize time displays when page loads
            window.onload = function () {
                updateAllTimeDisplays();
                // Update every second
                setInterval(function () {
                    updateAllTimeDisplays();
                }, 1000);
            };
        </script>
    </body>
</html>