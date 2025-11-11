<%-- 
    Document   : registration
    Created on : Sep 3, 2024, 11:47:18 AM
    Author     : vmall
--%>

<%@page import="com.blog.helper.FactoryProvider"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!doctype html>
<html lang="en">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">

        <meta name="description" content="">
        <meta name="author" content="">

        <title>VMS Blog : Registration</title>

        <!-- CSS FILES -->        
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@500;600;700&family=Open+Sans&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="component/bootstrap-icons.css">
        <link rel="stylesheet" href="component/bootstrap.min.css">
        <link rel="shortcut icon" href="images/bmslogos.png" type="image/x-icon">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />


        <%@include file="component/templatecss.jsp"%>
        <style>
            .close {
                border: none;
                background: transparent;
                float: right;
                font-size: 1.5rem;
                font-weight: 700;
                line-height: 1;
                color: #000;
                text-shadow: 0 1px 0 #fff;
                opacity: .5;
            }
        </style>

        <style>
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



        <nav class="navbar navbar-expand-lg"  style="background-image: linear-gradient(15deg, #13547a 0%, #80d0c7 100%); padding: 0.2rem 1rem !important;">
            <div class="container">
                <a class="navbar-brand" href="index.jsp">
                    <div style="background:url('./images/vmsblog logo hd.png') center center no-repeat;background-size: cover;width: 185px; height: 72px;"></div>
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav1" aria-controls="navbarNav1" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>

                <div class="collapse navbar-collapse" id="navbarNav1">
                    <ul class="navbar-nav ms-lg-5 me-lg-auto ">
                        <li class="nav-item dropdown d-lg-none ms-auto me-4" >
                            <a class="nav-link dropdown-toggle" href="#" id="navbarLightDropdownMenuLink" role="button" data-bs-toggle="dropdown" aria-expanded="false">Pages</a>

                            <ul class="dropdown-menu dropdown-menu-light" aria-labelledby="navbarLightDropdownMenuLink">
                                <li><a class="dropdown-item d-lg-none ms-auto me-4" href="./login.jsp">Login</a></li>
                            </ul>
                        </li>
                    </ul>

                    <div class="d-none d-lg-block">
                        <div class="nav-item dropdown ">
                            <a class="nav-link navbar-icon bi-person smoothscroll" href="#" id="navbarLightDropdownMenuLink" role="button" data-bs-toggle="dropdown" aria-expanded="false"></a>

                            <ul class="dropdown-menu dropdown-menu-light " style="margin-left: -8px; margin-top: 10px;" aria-labelledby="navbarLightDropdownMenuLink">
                                <li><a class="dropdown-item" href="./login.jsp">Login</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </nav>



        <!--registration page-->




        <section class="hero-section d-flex justify-content-center align-items-center" style="    flex-direction: column;" id="section_1">
            <%@include file="component/message.jsp" %>
            <div class="container" >
                <div class="row">

                    <div class="col-lg-8 col-12 mx-auto text-center">
                        <h1 class="text-white text-center">REGISTER NOW</h1>
                        <h6 class="text-center"> Jump into the world of blogging </h6>

                    </div>

                </div>
            </div>
        </section>


        <section class="featured-section text-white">
            <div class="container">
                <div class="row justify-content-center">



                    <div class="col-lg-8 col-12">
                        <div class="custom-block custom-block-overlay">
                            <div class="d-flex flex-column" style="height: 710px;">
                                <img src="images/businesswoman-using-tablet-analysis.jpg" class="custom-block-image img-fluid" alt="">
                                <div class="custom-block-overlay-text d-flex">
                                    <div class="col-sm-12">
                                        <form action="./registerServlet" method="post" enctype="multipart/form-data"> 
                                            <input hidden name="regestrationpage" value="registeruserpage">

                                            <div class="form-group col-sm-12 m-3">
                                                <label for="Name">Name</label>
                                                <input type="text" class="form-control" id="Name" name="Name" placeholder="Name"  required >
                                            </div>
                                            <div class="form-group col-sm-12 m-3">
                                                <label for="email">Email</label>
                                                <input type="email" class="form-control" id="email" name="email" placeholder="Email"  required >
                                            </div>
                                            <div class="form-group col-sm-12 m-3">
                                                <label for="MobileNo">Mobile No</label>
                                                <input type="tel" maxlength="10" class="form-control" id="MobileNo" name="MobileNo" placeholder="Mobile No"  required >
                                            </div>
                                            <div class="form-group col-sm-12 m-3">
                                                <label for="Profileimage">Profile Image</label>
                                                <input type="file" class="form-control" id="Profileimage" name="Profileimage" placeholder="Profile Image"  required >
                                            </div>
                                            <div class="form-group col-sm-12 m-3">
                                                <label for="Password">Password</label>
                                                <input type="password" class="form-control" id="Password" name="Password" placeholder="Password"  required >
                                            </div>
                                            <div class="form-group col-sm-12 m-3">
                                                <label for="ConfirmPassword">Confirm Password</label>
                                                <input type="ConfirmPassword" class="form-control customborder" onkeyup="checkpassword()" id="ConfirmPassword" name="ConfirmPassword" placeholder="Confirm Password"  required >
                                            </div>
                                            <div class="form-group col-sm-12 m-3">
                                                <div class="wrongpass" id="wrongpassword"></div>
                                            </div>

                                            <div class="form-group col-sm-12  d-flex justify-content-center mb-5" >
                                                <button type="submit" id="registerid" class="btn btn-success mt-3 mb-5 customdisable">Register Now</button>
                                            </div>

                                        </form>
                                    </div>


                                </div>
                                <div class="section-overlay">

                                </div>
                            </div>
                        </div>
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
                        <iframe class="google-map" src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d2595.065641062665!2d-122.4230416990949!3d37.80335401520422!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x80858127459fabad%3A0x808ba520e5e9edb7!2sFrancisco%20Park!5e1!3m2!1sen!2sth!4v1684340239744!5m2!1sen!2sth" width="100%" height="250" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
                    </div>

                    <div class="col-lg-3 col-md-6 col-12 mb-3 mb-lg- mb-md-0 ms-auto">
                        <h4 class="mb-3">Head office</h4>

                        <p>Bay St &amp;, Larkin St, San Francisco, CA 94109, United States</p>

                        <hr>

                        <p class="d-flex align-items-center mb-1">
                            <span class="me-2">Phone</span>

                            <a href="tel: 305-240-9671" class="site-footer-link">
                                305-240-9671
                            </a>
                        </p>

                        <p class="d-flex align-items-center">
                            <span class="me-2">Email</span>

                            <a href="mailto:info@company.com" class="site-footer-link">
                                info@company.com
                            </a>
                        </p>
                    </div>

                    <div class="col-lg-3 col-md-6 col-12 mx-auto">
                        <h4 class="mb-3">Dubai office</h4>

                        <p>Burj Park, Downtown Dubai, United Arab Emirates</p>

                        <hr>

                        <p class="d-flex align-items-center mb-1">
                            <span class="me-2">Phone</span>

                            <a href="tel: 110-220-3400" class="site-footer-link">
                                110-220-3400
                            </a>
                        </p>

                        <p class="d-flex align-items-center">
                            <span class="me-2">Email</span>

                            <a href="mailto:info@company.com" class="site-footer-link">
                                info@company.com
                            </a>
                        </p>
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
        <script src="https://code.jquery.com/jquery-3.2.1.slim.min.js" integrity="sha384-KJ3o2DKtIkvYIK3UENzmM7KCkRr/rE9/Qpg6aAZGJwFDMVNA/GpGFF93hXpG5KkN" crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js" integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q" crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/js/bootstrap.min.js" integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl" crossorigin="anonymous"></script>
    </body>
</html>
