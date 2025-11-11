<%-- 
    Document   : editblog
    Created on : Sep 17, 2024, 9:28:39 AM
    Author     : vmall
--%>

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
        <title> VMSBLOG Admin - Blogs</title>
        <link rel="shortcut icon" href="assets/img/bmslogos.png" type="image/x-icon">
  <link rel="stylesheet" href="../component/bootstrap-icons.css">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Poppins:ital,wght@0,500;0,600;0,700;1,400&amp;display=swap">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <link rel="stylesheet" href="assets/plugins/bootstrap/css/bootstrap.min.css">

        <link rel="stylesheet" href="assets/plugins/fontawesome/css/fontawesome.min.css">
        <link rel="stylesheet" href="assets/plugins/fontawesome/css/all.min.css">

        <link rel="stylesheet" href="assets/css/style.css">
        <style>
            #main-head{
                display: block;
                font-family: "Bungee Spice", sans-serif;
            }
            label{
                font-size: 19px;
                font-weight: 600;
                color:black;
            }
            p{
                color:gray;
            }
        </style>
        <script>
              function mainHead() {
                var element = document.getElementById('brandname');
                var element2 = document.getElementById('togle3');
              
                if (element.style.display === 'inline' || element.style.display === '' || element2.style.display === 'block' || element2.style.display === ''  ) {
                    element.style.display = 'none';
                    element2.style.display = 'none';
                 
                } else {
                    element.style.display = 'inline';
                    element2.style.display = 'block';
                  
                }
            }


            window.onload = function () {
                document.getElementById('togle3').style.display="block";
                var element = document.getElementById('toggleElement3');
                element.classList.toggle('active');
                var element = document.getElementById('toggleElement3b');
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
                                <h3 class="page-title">Blog Detail</h3>
                                <ul class="breadcrumb">
                                    <li class="breadcrumb-item" style="font-weight:700;">Blogs</li>
                                    <li class="breadcrumb-item" ><a href="viewblogs.jsp">View Blogs</a></li>
                                    <li class="breadcrumb-item active">Blog Detail</li>
                                </ul>
                            </div>
                            <%@include file="../component/message.jsp" %>
                        </div>
                    </div>


                    <%  int editbyblogid = Integer.parseInt(request.getParameter("blogid"));
                        blogDao blogs = new blogDao(FactoryProvider.getfactory());
                        blog blogbyid = blogs.getblogbyid(editbyblogid);
                    %>

                    <div class="row">
                        <div class="col-sm-12">
                            <div class="card">
                                <div class="card-body">

                                    <div class="row">
                                        <div class="row col-12 text-right ">
                                            <div class="col-12" style="flex-direction: column;">
                                                <span>Date :<%=blogbyid.getBlogdate()%></span>
                                            </div>
                                            <div class="col-12" style="flex-direction: column;">
                                                <span>Time : <%=blogbyid.getBlogtime()%></span>
                                            </div>
                                        </div>

                                        <div class="col-12">
                                            <h4 class="form-title" style="color:#ff0000; "><span>Blog Detail</span></h4>
                                        </div>
                                        <div class="col-12 col-sm-6">
                                            <div class="form-group">
                                                <label>Blog Title</label>
                                                <p><%=blogbyid.getBlogtitle()%></p>
                                            </div>
                                        </div>
                                        <div class="col-12 col-sm-6">
                                            <div class="form-group">
                                                <label>Blogger </label>
                                                <p><a href="userdetail.jsp?userid=<%=blogbyid.getAddblogger().getUserId()%>" style="text-transform: capitalize;"><%=blogbyid.getAddblogger().getUsername()%></p>
                                            </div>
                                        </div>
                                        <div class="col-12 col-sm-12">
                                            <div class="form-group">
                                                <label>Blog Brief Description</label>
                                                <p>
                                                    <%=blogbyid.getBlogbriefdescription().trim()%>
                                                </p>
                                            </div>
                                        </div>
                                        <div class="col-12 col-sm-12">
                                            <div class="form-group">
                                                <label>Blog Full Description</label>
                                                <p>                
                                                    <%=blogbyid.getBlogfulldescription().trim()%>
                                                </p>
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
