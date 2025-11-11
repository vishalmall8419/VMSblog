
<%@page import="org.hibernate.cfg.Configuration"%>
<%@page import="com.blog.entities.addsubcategory"%>
<%@page import="com.blog.dao.subcategorydao"%>
<%@page import="com.blog.entities.addcategory"%>
<%@page import="com.blog.dao.categorydao"%>
<%@page import="java.util.Random"%>
<%@page import="java.util.List"%>
<%@page import="com.blog.entities.blog"%>
<%@page import="com.blog.dao.blogDao"%>
<%@page import="com.blog.entities.register"%>
<%@page import="com.blog.helper.FactoryProvider"%>
<%  register users = (register) session.getAttribute("current-user");%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!doctype html>
<html lang="en">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">

        <meta name="description" content="">
        <meta name="author" content="">

        <title>VMS Blog</title>

        <%
FactoryProvider.getfactory();
        %>
        
        <!-- CSS FILES -->        
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="shortcut icon" href="images/bmslogos.png" type="image/x-icon">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css?family=Lato:300,400,700&display=swap" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css?family=Pacifico&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="css/ionicons.min.css">
        <link rel="stylesheet" href="css/flaticon.css">
        <link rel="stylesheet" href="css/style.css">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@500;600;700&family=Open+Sans&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="component/bootstrap-icons.css">
        <link rel="stylesheet" href="component/bootstrap.min.css">
        <%@include file="component/templatecss.jsp"%>

        <style>



            #newsllatermodal:focus{
                outline: none;
                color: gray;
            }
            .navbar{
                padding: 0.5rem 1rem !important;
            }
            @media (min-width: 992px) {
                .modal-lg, .modal-xl {
                    max-width: none;
                }
            }
            .register-photo {
                background:#f1f7fc;
                padding:80px 0;
            }

            .register-photo .image-holder {
                display:table-cell;
                width:auto;
                background:url(images/signupformimg.avif);
                background-size:cover;
            }

            .register-photo .form-container {
                display:table;
                max-width:970px;
                width:100%;
                margin:0 auto;
                box-shadow:1px 1px 5px rgba(0,0,0,0.1);
            }

            .register-photo form {
                display:table-cell;
                width:600px;
                background-color:#ffffff;
                padding:30px 30px;
                color:#505e6c;
            }
            .wrongpass{
                display: none;
                margin: auto;
                color:red;
            }
            .customdisable{
                background: red;
                opacity: .50;
                pointer-events: none;
            }
            .customborder{
                border-color: #ddd;
            }

            .customborder:focus{
                border-color: red;
            }
            .custombordercorr:focus{
                border-color: green;
                border-bottom-width:2px;
                border-bottom-style: solid;
            }
            @media (max-width:991px) {
                .register-photo form {
                    padding:40px;
                }
            }

            .register-photo form h2 {
                font-size:24px;
                line-height:1.5;
                margin-bottom:30px;
            }

            .register-photo form .form-control {
                background:#f7f9fc;
                border:none;
                border-bottom:1px solid #dfe7f1;
                border-radius:0;
                box-shadow:none;
                outline:none;
                color:inherit;
                text-indent:6px;
                height:40px;
            }

            .register-photo form .form-check {
                font-size:13px;
                line-height:20px;
            }

            .register-photo form .btn-primary {
                background:#f4476b;
                border:none;
                border-radius:4px;
                padding:11px;
                box-shadow:none;
                margin-top:35px;
                text-shadow:none;
                outline:none !important;
            }

            .register-photo form .btn-primary:hover, .register-photo form .btn-primary:active {
                background:#eb3b60;
            }

            .register-photo form .btn-primary:active {
                transform:translateY(1px);
            }

            .register-photo form .already {
                display:block;
                text-align:center;
                font-size:14px;
                color:#6f7a85;
                opacity:0.9;
                text-decoration:none;
            }
        </style>
        <script>
            function checkpassword() {
                const pass = document.getElementById("Password").value;
                const  confpass = document.getElementById("ConfirmPassword").value;
                if (pass == "" || confpass == "") {
                    document.getElementById("wrongpassword").innerHTML = `<span class="material-symbols-outlined">dangerous</span><span>Password can not be null</span>`;
                    document.getElementById("wrongpassword").style.display = "flex";
                    document.getElementById("wrongpassword").style.color = "red";
                    document.getElementById("ConfirmPassword").classList.add("customborder");
                    document.getElementById("registerid").classList.add("customdisable");
                    document.getElementById("ConfirmPassword").classList.remove("custombordercorr");
                } else if (pass != confpass) {
                    document.getElementById("wrongpassword").innerHTML = `<span class="material-symbols-outlined">dangerous</span><span>Password is not matching</span>`;
                    document.getElementById("wrongpassword").style.display = "flex";
                    document.getElementById("wrongpassword").style.color = "red";
                    document.getElementById("ConfirmPassword").classList.add("customborder");
                    document.getElementById("registerid").classList.add("customdisable");
                    document.getElementById("ConfirmPassword").classList.remove("custombordercorr");
                } else {
                    document.getElementById("wrongpassword").innerHTML = `<span class="material-symbols-outlined">task_alt</span><span>Password is matching</span>`;
                    document.getElementById("wrongpassword").style.display = "flex";
                    document.getElementById("wrongpassword").style.color = "green";
                    document.getElementById("registerid").classList.remove("customdisable");
                    document.getElementById("ConfirmPassword").classList.remove("customborder");
                    document.getElementById("ConfirmPassword").classList.add("custombordercorr");
                }
            }

        </script>
    </head>

    <body id="top">
        <div id="preloader">


            <div class='loader' id='loader1'> 
                <div class="inner-content">
                    <img class='loader-image' src="images/bmslogos.png">
                </div>
            </div>



        </div>

        <div id="content" style="display: none;">
            <main>

                <%@include file="component/navbar.jsp" %>

                <section class="hero-section d-flex justify-content-center align-items-center" id="section_1">
                    <div class="container">
                        <div class="row">

                            <div class="col-lg-8 col-12 mx-auto">
                                <div class="d-flex align-items-center" style=" min-width: -webkit-fill-available;">
                                    <p class="text-white text-center"><%@include file="component/message.jsp" %></p>
                                </div>
                                <h1 class="text-white text-center">Discover. Learn. Enjoy</h1>
                                <h6 class="text-center">platform for creatives around the world</h6>
                                <form action="allblogs.jsp" method="post" class="custom-form mt-4 pt-2 mb-lg-0 mb-5" role="search">
                                    <div class="input-group input-group-lg">
                                        <span class="input-group-text bi-search" id="basic-addon1">

                                        </span>

                                        <input name="search" type="search"  class="form-control" id="keyword" placeholder="Design, Code, Marketing, Finance ..." aria-label="Search" required title="Search Your Deziger Topic">

                                        <button type="submit" class="form-control">Search</button>
                                    </div>
                                </form>
                            </div>

                        </div>
                    </div>
                </section>


                <section class="featured-section">
                    <div class="container">
                        <div class="row justify-content-center">

                            <div class="col-lg-4 col-12 mb-4 mb-lg-0">
                                <div class="custom-block bg-white shadow-lg">
                                    <a href="topics-detail.jsp?blogid=0">
                                        <div class="d-flex">
                                            <div>
                                                <h5 class="mb-2">Web Design</h5>

                                                <p class="mb-0">When you search for free CSS templates, you will notice that TemplateMo is one of the best websites.</p>
                                            </div>

                                            <span class="badge bg-design rounded-pill ms-auto">14</span>
                                        </div>

                                        <img src="images/topics/undraw_Remote_design_team_re_urdx.png" class="custom-block-image img-fluid" alt="">
                                    </a>
                                </div>
                            </div>

                            <div class="col-lg-6 col-12">
                                <div class="custom-block custom-block-overlay">
                                    <div class="d-flex flex-column h-100">
                                        <img src="images/businesswoman-using-tablet-analysis.jpg" class="custom-block-image img-fluid" alt="">

                                        <div class="custom-block-overlay-text d-flex">
                                            <div>
                                                <h5 class="text-white mb-2">Finance</h5>

                                                <p class="text-white">  <% out.print(FactoryProvider.getfactory());%></p>

                                                <a href="topics-detail.jsp?blogid=0" class="btn custom-btn mt-2 mt-lg-3">Learn More</a>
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
                                                </li>Design</a>
                                        </div>

                                        <div class="section-overlay"></div>
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>
                </section>


                <section class="explore-section section-padding" id="section_2">
                    <div class="container">

                        <div class="col-12 text-center">
                            <h2 class="mb-4">Browse Topics</h1>
                        </div>

                    </div>

                    <div class="container-fluid">
                        <div class="row">
                            <ul class="nav nav-tabs" id="myTab" role="tablist">

                                <!--categories-->

                                <% categorydao catdao = new categorydao(FactoryProvider.getfactory());
                                    subcategorydao subcatdao = new subcategorydao(FactoryProvider.getfactory());
                                    List<addsubcategory> allsubcat = subcatdao.getsubcategory();
                                    List<addcategory> allcateg = catdao.getcategory();
                                    int onlyfiv = 0;
                                    int onlythree = 0;
                                    for (addcategory c : allcateg) {
                                        onlyfiv++;
                                        if (onlyfiv <= 7) {
                                %>
                                <li class="nav-item" role="presentation">
                                    <button class="nav-link" onclick="asa()" id="category<%=c.getCategoryid()%><" data-bs-toggle="tab" data-bs-target="#categorypanel<%=c.getCategoryid()%>" type="button" role="tab" aria-controls="categorypanel<%=c.getCategoryname()%>" aria-selected="true"><%= c.getCategoryname()%></button>
                                </li>
                                <%}

                                    }

                                %>

                                <!--more-->

                                <li class="nav-item" role="presentations">
                                    <button class="nav-link active"  id="categorydemo" data-bs-toggle="tab" data-bs-target="#categorypaneldemo" type="button" role="tab" aria-controls="categorypaneldemo" aria-selected="true">More</button>
                                </li>

                            </ul>
                        </div>
                    </div>

                    <div class="container">
                        <div class="row">

                            <div class="col-12">




                                <div class="tab-content" id="myTabContent">


                                    <div class="tab-pane fade show active " id="categorypaneldemo" role="tabpanel" aria-labelledby="categorydemo" tabindex="0">
                                        <div class="row">
                                            <div class="col-lg-4 col-md-6 col-12 mb-4 mb-lg-0">
                                                <div class="custom-block bg-white shadow-lg">
                                                    <a href="topics-detail.jsp?blogid=0#content1">
                                                        <div class="d-flex">
                                                            <div>
                                                                <h5 class="mb-2">About : VMSBlog </h5>

                                                                <p class="mb-0">Your Go-To Source for Insightful Content : VMSBlog</p>
                                                            </div>

                                                            <span class="badge bg-design rounded-pill ms-auto">14</span>
                                                        </div>

                                                        <img src="images/topics/undraw_Remote_design_team_re_urdx.png" class="custom-block-image img-fluid" alt="">
                                                    </a>
                                                </div>
                                            </div>
                                            <div class="col-lg-4 col-md-6 col-12 mb-4 mb-lg-0">
                                                <div class="custom-block bg-white shadow-lg">
                                                    <a href="topics-detail.jsp?blogid=0#content2">
                                                        <div class="d-flex">
                                                            <div>
                                                                <h5 class="mb-2">Vision Behind VMSBlog</h5>

                                                                <p class="mb-0">to create a space where diverse topics can be explored in depth</p>
                                                            </div>

                                                            <span class="badge bg-design rounded-pill ms-auto">14</span>
                                                        </div>

                                                        <img src="images/topics/undraw_Remote_design_team_re_urdx.png" class="custom-block-image img-fluid" alt="">
                                                    </a>
                                                </div>
                                            </div>
                                            <div class="col-lg-4 col-md-6 col-12 mb-4 mb-lg-0">
                                                <div class="custom-block bg-white shadow-lg">
                                                    <a href="allcategories.jsp?sortby=all">
                                                        <div class="d-flex">
                                                            <div>
                                                                <h5 class="mb-2">All Categories</h5>

                                                                <p class="mb-0">Diverse Topics , In-Depth Articles , Engaging Community ,etc</p>
                                                            </div>


                                                            <% int allctg = 0;
                                                                for (addcategory allct : allcateg) {
                                                                    allctg++;
                                                                }

                                                            %>
                                                            <span class="badge bg-design rounded-pill ms-auto"><%=allctg%></span>
                                                        </div>

                                                        <img src="images/topics/undraw_Remote_design_team_re_urdx.png" class="custom-block-image img-fluid" alt="">
                                                    </a>
                                                </div>
                                            </div>

                                            <!--subcategory end-->
                                        </div>
                                    </div>






                                    <%for (addcategory c : allcateg) {
                                    %>
                                    <div class="tab-pane fade" id="categorypanel<%=c.getCategoryid()%>" role="tabpanel" aria-labelledby="category<%=c.getCategoryid()%>" tabindex="0">
                                        <div class="row">
                                            <%
                                                for (addsubcategory sc : allsubcat) {
                                                    if (sc.getAddcategoryinsub().getCategoryid() == c.getCategoryid()) {
                                                        onlythree++;
                                                        if (onlythree <= 3) {
                                            %>
                                            <!--substart start-->

                                            <div class="col-lg-4 col-md-6 col-12 mb-4 mb-lg-0">
                                                <div class="custom-block bg-white shadow-lg">
                                                    <a href="subcategorydetail.jsp?subcatid=<%=sc.getSubcategoryid()%>" >
                                                        <div class="d-flex">
                                                            <div>
                                                                <h5 class="mb-2"><%=sc.getSubcategorytitle()%></h5>

                                                                <p class="mb-0"><%=sc.getBriefdescription()%></p>
                                                            </div>

                                                            <span class="badge bg-design rounded-pill ms-auto">14</span>
                                                        </div>

                                                        <img src="images/topics/undraw_Remote_design_team_re_urdx.png" class="custom-block-image img-fluid" alt="">
                                                    </a>
                                                </div>
                                            </div>
                                            <%
                                                        }
                                                    }
                                                }
                                            %>
                                            <!--subcategory end-->
                                        </div>
                                    </div>
                                    <%
                                            onlythree = 0;
                                        }%>

                                </div>



                            </div>
                        </div>
                </section>


                <section class="timeline-section section-padding" id="section_3">
                    <div class="section-overlay"></div>

                    <div class="container">
                        <div class="row">

                            <div class="col-12 text-center">
                                <h2 class="text-white mb-4">How does it work?</h1>
                            </div>

                            <div class="col-lg-10 col-12 mx-auto">
                                <div class="timeline-container">
                                    <ul class="vertical-scrollable-timeline" id="vertical-scrollable-timeline">
                                        <div class="list-progress">
                                            <div class="inner"></div>
                                        </div>

                                        <li>
                                            <h4 class="text-white mb-3">Search your favourite topic</h4>

                                            <p class="text-white">Lorem ipsum dolor sit amet consectetur adipisicing elit. Reiciendis, cumque magnam? Sequi, cupiditate quibusdam alias illum sed esse ad dignissimos libero sunt, quisquam numquam aliquam? Voluptas, accusamus omnis?</p>

                                            <div class="icon-holder">
                                                <i class="bi-search"></i>
                                            </div>
                                        </li>

                                        <li>
                                            <h4 class="text-white mb-3">Bookmark &amp; Keep it for yourself</h4>

                                            <p class="text-white">Lorem ipsum dolor, sit amet consectetur adipisicing elit. Sint animi necessitatibus aperiam repudiandae nam omnis est vel quo, nihil repellat quia velit error modi earum similique odit labore. Doloremque, repudiandae?</p>

                                            <div class="icon-holder">
                                                <i class="bi-bookmark"></i>
                                            </div>
                                        </li>

                                        <li>
                                            <h4 class="text-white mb-3">Read &amp; Enjoy</h4>

                                            <p class="text-white">Lorem, ipsum dolor sit amet consectetur adipisicing elit. Animi vero quisquam, rem assumenda similique voluptas distinctio, iste est hic eveniet debitis ut ducimus beatae id? Quam culpa deleniti officiis autem?</p>

                                            <div class="icon-holder">
                                                <i class="bi-book"></i>
                                            </div>
                                        </li>
                                    </ul>
                                </div>
                            </div>

                            <div class="col-12 text-center mt-5">
                                <p class="text-white">
                                    Want to learn more?
                                    <a href="#" class="btn custom-btn custom-border-btn ms-3">Check out Youtube</a>
                                </p>
                            </div>
                        </div>
                    </div>
                </section>


                <section class="faq-section section-padding" id="section_4">
                    <div class="container">
                        <div class="row">

                            <div class="col-lg-6 col-12">
                                <h2 class="mb-4">Frequently Asked Questions</h2>
                            </div>

                            <div class="clearfix"></div>

                            <div class="col-lg-5 col-12">
                                <img src="images/faq_graphic.jpg" class="img-fluid" alt="FAQs">
                            </div>

                            <div class="col-lg-6 col-12 m-auto">
                                <div class="accordion" id="accordionExample">
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="headingOne">
                                            <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#collapseOne" aria-expanded="true" aria-controls="collapseOne">
                                                What is Topic Listing?
                                            </button>
                                        </h2>

                                        <div id="collapseOne" class="accordion-collapse collapse show" aria-labelledby="headingOne" data-bs-parent="#accordionExample">
                                            <div class="accordion-body">
                                                Topic Listing is free Bootstrap 5 CSS template. <strong>You are not allowed to redistribute this template</strong> on any other template collection website without our permission. Please contact TemplateMo for more detail. Thank you.
                                            </div>
                                        </div>
                                    </div>

                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="headingTwo">
                                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseTwo" aria-expanded="false" aria-controls="collapseTwo">
                                                How to find a topic?
                                            </button>
                                        </h2>

                                        <div id="collapseTwo" class="accordion-collapse collapse" aria-labelledby="headingTwo" data-bs-parent="#accordionExample">
                                            <div class="accordion-body">
                                                You can search on Google with <strong>keywords</strong> such as templatemo portfolio, templatemo one-page layouts, photography, digital marketing, etc.
                                            </div>
                                        </div>
                                    </div>

                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="headingThree">
                                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseThree" aria-expanded="false" aria-controls="collapseThree">
                                                Does it need to paid?
                                            </button>
                                        </h2>

                                        <div id="collapseThree" class="accordion-collapse collapse" aria-labelledby="headingThree" data-bs-parent="#accordionExample">
                                            <div class="accordion-body">
                                                You can modify any of this with custom CSS or overriding our default variables. It's also worth noting that just about any HTML can go within the <code>.accordion-body</code>, though the transition does limit overflow.
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>
                </section>


                <section class="contact-section section-padding section-bg" id="section_5">
                    <div class="container">
                        <div class="row">

                            <div class="col-lg-12 col-12 text-center">
                                <h2 class="mb-5">Get in touch</h2>
                            </div>

                            <div class="col-lg-5 col-12 mb-4 mb-lg-0">
                                <iframe class="google-map" src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d28442.719147355092!2d83.72460733240041!3d26.987795841528698!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3993f9e0d4bcbf97%3A0x40fc48b242ccfa71!2sMr.%20Vishal%20mall!5e0!3m2!1sen!2sin!4v1725603934389!5m2!1sen!2sin" width="100%" height="250" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
                            </div>

                            <div class="col-lg-3 col-md-6 col-12 mb-3 mb-lg- mb-md-0 ms-auto">
                                <h4 class="mb-3">Head office</h4>

                                <p>Medanipur , Ghughali,Mahrajganj ,Uttar Pradesh ,India - 273151   </p>

                                <hr>

                                <p class="d-flex align-items-center mb-1">
                                    <span class="me-2">Phone</span>

                                    <a href="tel: +918419073041" class="site-footer-link">
                                        84 19 07 30 41
                                    </a>
                                </p>

                                <p class="d-flex align-items-center">
                                    <span class="me-2">Email</span>

                                    <a href="mailto:vmall4237@gmail.com" class="site-footer-link">
                                        vmall4237@gmail.com
                                    </a>
                                </p>
                            </div>

                            <div class="col-lg-3 col-md-6 col-12 mx-auto">
                                <h4 class="mb-3">House</h4>

                                <p>Medanipur , Ghughali,Mahrajganj ,Uttar Pradesh ,India - 273151   </p>

                                <hr>

                                <p class="d-flex align-items-center mb-1">
                                    <span class="me-2">Phone</span>

                                    <a href="tel: +918419073042" class="site-footer-link">
                                        84 19 07 30 42
                                    </a>
                                </p>

                                <p class="d-flex align-items-center">
                                    <span class="me-2">Email</span>

                                    <a href="mailto:vmall8828@gmail.com" class="site-footer-link">
                                        vmall8828@gmail.com
                                    </a>
                                </p>
                            </div>

                        </div>
                    </div>
                </section>
            </main>

            <footer class="site-footer section-padding">
                <div class="container">
                    <div class="row">

                        <div class="col-lg-3 col-12 mb-4 pb-2">
                            <a class="navbar-brand mb-2" href="index.jsp">
                                <div style="background:url('./images/vmsblog logo hd.png') center center no-repeat;
                                     background-size: cover;
                                     width: 245px;
                                     height: 140px;"></div>
                            </a>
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

                            <p class="copyright-text mt-lg-5 mt-4">Copyright © 2048 vishalmall. All rights reserved.
                            </p>
                        </div>

                    </div>
                </div>
            </footer>

            <!-- Modal -->

            <%
                if (users
                        == null) {
                    Random ran = new Random();
                    int randomValue = ran.nextInt(1000);

                    if (randomValue % 2 == 0) {
            %>

            <div class="modal modal-lg fade" id='myModal' tabindex="-1" role="dialog" aria-labelledby="exampleModalCenterTitle" aria-hidden="true">
                <div class="modal-dialog modal-dialog-centered" role="document">
                    <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="close d-flex align-items-center justify-content-center"
                                    data-dismiss="modal" aria-label="Close">
                                <span data-bs-dismiss="modal" aria-label="Close" aria-hidden="true" class="ion-ios-close"></span>
                            </button>
                        </div>
                        <div class="row no-gutters">
                            <div class="col-sm d-flex">
                                <div class="modal-body p-5 img d-flex align-items-center"
                                     style="background-image: url(images/bg-1.jpg);">
                                </div>
                            </div>
                            <div class="col-sm d-flex">
                                <div class="modal-body p-5 color-1 d-flex">
                                    <span class="icon-2 flaticon-snowflake"></span>
                                    <div class="w-100 text text-center">
                                        <span class="subheading">Hello Sir</span>
                                        <h3 class="sale">Subscribe
                                            <span class="icon flaticon-snowflake"></span>
                                        </h3>
                                        <p class="upper">to</p>
                                        <p class="upper">Our Newslatter</p>
                                        <form action="./newslatterservlet" method="post"> 
                                            <input hidden value="indexpage" name="nspage">
                                            <div class="form-control d-flex">
                                                <input type="text" id="newsllatermodal" name="subscribeemail" style="width:100%;
                                                       border:none;" placeholder="Enter email address" required>
                                                <button type="submit" class="btn btn-danger " >Submit</button>
                                            </div>
                                        </form>
                                        <small class="form-text text-muted">Ignore if already subscribed</small>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <%} else {%>
            <div class="modal modal-xl fade" id='myModal' tabindex="-1" role="dialog" aria-labelledby="exampleModalCenterTitle" aria-hidden="true">
                <div class="modal-dialog modal-dialog-centered" role="document">
                    <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="close d-flex align-items-center justify-content-center"
                                    data-dismiss="modal" aria-label="Close">
                                <span data-bs-dismiss="modal" aria-label="Close" aria-hidden="true" class="ion-ios-close"></span>
                            </button>
                        </div>
                        <div class="row no-gutters">
                            <div class="register-photo">
                                <div class="form-container">
                                    <div class="image-holder"></div>
                                    <form action="./registerServlet" method="post" enctype="multipart/form-data"> 
                                        <input hidden name="regestrationpage" value="indexpage">
                                        <h2 class="text-center"><strong>Create</strong> an account.</h2>
                                        <div class="row">
                                            <div class="form-group col-sm">   
                                                <input type="text" class="form-control" id="Name" name="Name" placeholder="Name"  required >
                                            </div>
                                            <div class="form-group col-sm">
                                                <input type="tel" maxlength="10" class="form-control" id="MobileNo" name="MobileNo" placeholder="Mobile No"  required >
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <input type="email" class="form-control" id="email" name="email" placeholder="Email"  required >
                                        </div>
                                        <div class="form-group">
                                            <input type="file" class="form-control" id="Profileimage" name="Profileimage" placeholder="Profile Image"  required >
                                        </div>
                                        <div class="form-group">
                                            <input type="password" class="form-control" id="Password" name="Password" placeholder="Password"  required >
                                        </div>
                                        <div class="form-group">
                                            <input type="ConfirmPassword" class="form-control customborder" onkeyup="checkpassword()" id="ConfirmPassword" name="ConfirmPassword" placeholder="Confirm Password"  required >
                                        </div>
                                        <div class="form-group col-sm-12 m-3">
                                            <div class="wrongpass" id="wrongpassword"></div>
                                        </div>

                                        <div class="form-group col-sm-12  d-flex justify-content-center" >
                                            <button type="submit" id="registerid" class="btn btn-success mt-3 customdisable">Register Now</button>
                                        </div>
                                        <a href="login.jsp" class="already">You already have an account? <span style="color: green;">Login here.</span></a></form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <%}
            } else {%>


            <% blogDao albl = new blogDao(FactoryProvider.getfactory());
                List<blog> ab = albl.getblogs();
                int totle = 0;
                for (blog b : ab) {
                    if (b.getAddblogger().getUserId() == users.getUserId()) {
                        totle++;
                    }
                }
                if (totle < 1) {
            %>
            <div class="modal fade " style="height: auto;
                 bottom:3%;
                 top:auto;" id="myModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                <div class="modal-dialog me-3">
                    <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="close d-flex align-items-center justify-content-center"
                                    data-dismiss="modal" aria-label="Close">
                                <span data-bs-dismiss="modal" aria-label="Close" aria-hidden="true" class="ion-ios-close"></span>
                            </button>

                        </div>
                        <div class="row no-gutters">
                            <div class="col-sm d-flex">
                                <div class="modal-body p-5 color-1 d-flex">
                                    <span class="icon-2 flaticon-snowflake"></span>
                                    <div class="w-100 text text-center">
                                        <span class="subheading">Hello Sir it's</span>
                                        <h3 class="sale">Time
                                            <span class="icon flaticon-snowflake"></span>
                                        </h3>
                                        <p class="upper">To Add Your</p>
                                        <h2><span>1</span><sup>st</sup><sub style='font-size: 17px;'>Blog</sub></h2>
                                        <p class="upper">Blog on VMSBLOG.com</p>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm d-flex">
                                <div class="modal-body p-5 img d-flex align-items-center"
                                     style="background-image: url(images/bgimg.jpg);">
                                    <div class="text w-100">
                                        <a href="userpanel/addcategoryinblogforsubcategory.jsp" class="btn btn-primary d-block py-3">Add now</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <%} else {%>
            <div class="modal fade" style="height: auto;
                 bottom:3%;
                 top:auto;" id="myModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                <div class="modal-dialog me-3">
                    <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="close d-flex align-items-center justify-content-center"
                                    data-dismiss="modal" aria-label="Close">
                                <span data-bs-dismiss="modal" aria-label="Close" aria-hidden="true" class="ion-ios-close"></span>
                            </button>

                        </div>
                        <div class="row no-gutters">
                            <div class="col-sm d-flex">
                                <div class="modal-body p-5 color-1 d-flex">
                                    <span class="icon-2 flaticon-snowflake"></span>
                                    <div class="w-100 text text-center">
                                        <span class="subheading">Hello Sir it's</span>
                                        <h3 class="sale">Time
                                            <span class="icon flaticon-snowflake"></span>
                                        </h3>
                                        <p class="upper">To Add Your</p>
                                        <h2><span>1</span><sup style="font-size: 15px" >More</sup><sub style='font-size: 17px;'>Blog</sub></h2>
                                        <p class="upper">Blog on VMSBLOG.com</p>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm d-flex">
                                <div class="modal-body p-5 img d-flex align-items-center"
                                     style="background-image: url(images/bgimg.jpg);">
                                    <div class="text w-100">
                                        <a href="userpanel/addcategoryinblogforsubcategory.jsp" class="btn btn-primary d-block py-3">Add now</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <%}
                }%>




            <!-- Audio element for notification sound -->
            <audio id="notificationSound" src="images/sound/beep_mp3.mp3" preload="auto"></audio>

        </div>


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
        <script src="js/click-scroll.js"></script>
        <script src="js/custom.js"></script>
        <script src="js/main.js"></script>
    </body>
</html>

