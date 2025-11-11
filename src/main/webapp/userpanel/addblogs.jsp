<%-- 
    Document   : addblogs
    Created on : Sep 2, 2024, 10:19:09 AM
    Author     : vmall
--%>



<%@page import="com.blog.entities.addsubcategory"%>
<%@page import="com.blog.dao.subcategorydao"%>
<%@page import="java.util.List"%>
<%@page import="com.blog.entities.addcategory"%>
<%@page import="com.blog.helper.FactoryProvider"%>
<%@page import="com.blog.dao.categorydao"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=0">
        <title>VMSBLOG User - Blogs</title>
        <link rel="shortcut icon" href="assets/img/bmslogos.png" type="image/x-icon">
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Bungee+Spice&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Poppins:ital,wght@0,500;0,600;0,700;1,400&amp;display=swap">
        <link rel="stylesheet" href="assets/plugins/bootstrap/css/bootstrap.min.css">
        <link rel="stylesheet" href="assets/plugins/fontawesome/css/fontawesome.min.css">
        <link rel="stylesheet" href="assets/plugins/fontawesome/css/all.min.css">
        <link rel="stylesheet" href="assets/css/style.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <link rel="stylesheet" href="../component/bootstrap-icons.css">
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
             
                if (element.style.display === 'inline' || element.style.display === '' || element2.style.display === 'block' || element2.style.display === ''  ) {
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
                var element = document.getElementById('toggleElement3a');
                element.classList.toggle('active');
            };
        </script>

<%   int category = Integer.parseInt(request.getParameter("categoryid"));%>


    </head>
    <body>
        <div class="main-wrapper">

            <%@include file="sidebar.jsp" %>



            <div class="page-wrapper">
                <div class="content container-fluid">
                    <div class="page-header">
                        <div class="row align-items-center">
                            <div class="col">
                                <h3 class="page-title">Add Blogs</h3>
                                <ul class="breadcrumb">
                                    <li class="breadcrumb-item" style="font-weight:700;" >Blogs</li>
                                    <li class="breadcrumb-item active">Add Blogs</li>
                                </ul>
                            </div>
                            <%@include file="../component/message.jsp" %>
                        </div>
                    </div>

                    <form action="../addblogsservlet" method="post" enctype="multipart/form-data"> 
                        <input hidden value='addblogpage' name='blogpage'>
                        <input hidden value='<%=users.getUserId()%>' name='Bloggerid'>
                        <input hidden value='<%=category%>' name='categoryid'>
                        <div class="row">
                            <div class="form-group col-sm">
                                <label for="BlogTitle">Blog Title</label>
                                <input type="text" class="form-control" id="BlogTitle" name="BlogTitle" placeholder="Blog Title"  required >
                            </div>
                        </div>
                        <div class="row">
                            <div class="form-group col-sm">
                                <label for="BlogBriefDescription">Brief Description</label>
                                <input type="text" class="form-control" maxlength="1490" id="BlogBriefDescription" name="BlogBriefDescription" placeholder="Brief Description"  required >
                            </div>
                        </div>
                        <div class="row">
                            <div class="form-group col-sm">
                                <label for="BlogImage">Related Image </label>
                                <input type="file" class="form-control" id="BlogImage" name="blogimage"   required >
                            </div>
                        </div>

                        <div class="row">
                            <div class="form-group col-sm">
                                <label for="Choosesubcategory" >Select Sub Category</label>
                                <div class="input-group mb-3">
                                    <div class="input-group-prepend">
                                        <label class="input-group-text" for="Choosesubcategory">Options</label>
                                    </div>
                                    <select class="custom-select" id="Choosesubcategory" name="subcategoryid">
                                        <datalist>
                                            <option selected>Choose...</option>
                                            <%
                                             
                                                subcategorydao subcatda = new subcategorydao(FactoryProvider.getfactory());
                                                List<addsubcategory> allsubcategor = subcatda.getsubcategory();
                                                for (addsubcategory subca : allsubcategor) {
                                                    if (subca.getAddcategoryinsub().getCategoryid() == category) {
                                            %> 
                                            <option name="subcategoryid" value="<%=subca.getSubcategoryid()%>"><%=subca.getSubcategorytitle()%></option>
                                            <%}
                                                }%>
                                        </datalist>
                                    </select>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="blogFullDescription">Full Description</label>
                            <textarea class="form-control" id="blogFullDescription" maxlength="9990" name="blogFullDescription" rows="5" required ></textarea>
                        </div>
                        <div class="text-center pb-5">
                            <button type="submit" id="register_student"  class="disabled btn btn-outline-info mt-4 btn-lg">Add Blog</button>
                        </div>

                    </form>


                </div>
            </div>
        </div>
        <script src="assets/js/jquery-3.6.0.min.js"></script>
        <script src="assets/js/popper.min.js"></script>
        <script src="assets/plugins/bootstrap/js/bootstrap.min.js"></script>
        <script src="assets/plugins/slimscroll/jquery.slimscroll.min.js"></script>
        <script src="assets/js/script.js"></script>
    </body>
</html>
