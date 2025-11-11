<%-- 
    Document   : editblog
    Created on : Sep 17, 2024, 9:28:39 AM
    Author     : vmall
--%>

<%@page import="com.blog.entities.addcontent"%>
<%@page import="com.blog.dao.contentdao"%>
<%@page import="com.blog.entities.blog"%>
<%@page import="com.blog.helper.FactoryProvider"%>
<%@page import="com.blog.dao.blogDao"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

    <!-- Mirrored from preschool.dreamguystech.com/html-template/edit-subject.jsp by HTTrack Website Copier/3.x [XR&CO'2014], Thu, 28 Oct 2021 11:11:50 GMT -->
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=0">
        <title> VMSBLOG User - Blogs Content</title>
        <link rel="shortcut icon" href="assets/img/bmslogos.png" type="image/x-icon">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Poppins:ital,wght@0,500;0,600;0,700;1,400&amp;display=swap">
        <link rel="stylesheet" href="../component/bootstrap-icons.css">
        <link rel="stylesheet" href="assets/plugins/bootstrap/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />
        <link rel="stylesheet" href="assets/plugins/fontawesome/css/fontawesome.min.css">
        <link rel="stylesheet" href="assets/plugins/fontawesome/css/all.min.css">

        <link rel="stylesheet" href="assets/css/style.css">
        <style>
            #main-head{
                display: block;
                font-family: "Bungee Spice", sans-serif;
            }
        </style>
        <script>
            function mainHead() {
                var element = document.getElementById('brandname');
                var element2 = document.getElementById('togle3');

                if (element.style.display === 'inline' || element.style.display === '' || element2.style.display === 'block' || element2.style.display === '') {
                    element.style.display = 'none';
                    element2.style.display = 'none';

                } else {
                    element.style.display = 'inline';
                    element2.style.display = 'block';

                }
            }


            window.onload = function () {
                document.getElementById('togle3').style.display = "block";
                var element = document.getElementById('toggleElement3');
                element.classList.toggle('active');
                var element = document.getElementById('toggleElement3d');
                element.classList.toggle('active');
            };
        </script> 

    </head>
    <body>

        <div class="main-wrapper">


            <%@include file="sidebar.jsp" %>


            <div class="page-wrapper">
                <div class="content container-fluid">

                    <div class="page-header">
                        <div class="row align-items-center">
                            <div class="col">
                                <h3 class="page-title">Edit Content</h3>
                                <ul class="breadcrumb">
                                    <li class="breadcrumb-item" style="font-weight:700;">Blogs</li>
                                    <li class="breadcrumb-item" ><a href="viewblogs.jsp">View Content</a></li>
                                    <li class="breadcrumb-item active">Edit Content</li>
                                </ul>
                            </div>
                            <%@include file="../component/message.jsp" %>
                        </div>
                    </div>


                    <%                        int editbycontentid = Integer.parseInt(request.getParameter("contentid"));
                        contentdao contentd = new contentdao(FactoryProvider.getfactory());
                        addcontent content = contentd.getcontentbyid(editbycontentid);
                    %>

                    <div class="row">
                        <div class="col-sm-12">
                            <div class="card">
                                <div class="card-body">
                                    <form action="../addcontentservlet" method="post">
                                        <!--hidden things-->
                                        <input hidden value='editcontent' name='contentpage'>
                                        <input hidden value='<%=content.getContentId()%>' name='contentid'>
                                        <input hidden value='<%=content.getAddcontentinblog().getBlogId()%>' name='blogid'>

                                        <!--visible thing-->

                                        <div class="row">
                                            <div class="col-12">
                                                <h5 class="form-title"><span>Content Detail</span></h5>
                                            </div>
                                            <div class="row col-12">
                                                <div class="col-sm">
                                                    <div class="form-group">
                                                        <label>Heading</label>
                                                        <input type="text" class="form-control" maxlength="490" value="<%=content.getContentHeading()%>" name='contenheading'>
                                                    </div>
                                                </div>
                                                <div class="col-sm d-flex justify-content-end">
                                                    <div class="form-group">
                                                        <a href="addcontentimage.jsp?contentid=<%=content.getContentId()%>" id="addphoto" style="margin: 0px;padding: 0px;">
                                                            <label class="d-flex" for="addphoto" style="cursor: pointer;">
                                                            <span class="material-symbols-outlined" style="margin: 0px 2px;color:black;cursor: pointer;">
                                                                add_a_photo
                                                            </span> 
                                                            <span>Add/Change Image</span>
                                                        </label>
                                                            <small  class="text-dark">this is to Add or change content image</small>
                                                        </a>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-12 col-sm-12">
                                                <div class="form-group">
                                                    <label>Description</label>
                                                    <textarea class='col-sm' style="border-radius:3px;min-height:20rem ;" maxlength="9990" name='ContentDescription'>
                                                        <%=content.getContentdescription()%>
                                                    </textarea>
                                                </div>
                                            </div>

                                            <div class="col-12">
                                                <button type="submit" class="btn btn-primary">Submit</button>
                                            </div>
                                        </div>

                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>




        <script src="assets/js/jquery-3.6.0.min.js"></script>
        <script src="assets/js/popper.min.js"></script>
        <script src="assets/plugins/bootstrap/js/bootstrap.min.js"></script>
        <script src="assets/plugins/slimscroll/jquery.slimscroll.min.js"></script>
        <script src="assets/plugins/apexchart/apexcharts.min.js"></script>
        <script src="assets/plugins/apexchart/chart-data.js"></script>
        <script src="assets/js/script.js"></script>
    </body>

</html>
