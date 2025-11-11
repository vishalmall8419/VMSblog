<%-- 
    Document   : addcategoryinblogforsubcategory
    Created on : Sep 20, 2024, 10:41:58 AM
    Author     : vmall
--%>

<%@page import="com.blog.dao.blogDao"%>
<%@page import="com.blog.entities.blog"%>
<%@page import="com.blog.entities.addsubcategory"%>
<%@page import="com.blog.dao.subcategorydao"%>
<%@page import="com.blog.entities.addcategory"%>
<%@page import="com.blog.dao.categorydao"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=0">
        <title>VMSBLOG User - Blog Content</title>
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
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Jacques+Francois+Shadow&display=swap" rel="stylesheet"><!-- comment -->
        <style>
            #main-head{
                display: block;
                font-family: "Bungee Spice", sans-serif;
            }
            .customdisable{
                background: red;
                opacity: .50;
                pointer-events: none;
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
                var element = document.getElementById('toggleElement3c');
                element.classList.toggle('active');
            };
            function getvalue() {
                const catid = document.getElementById("Choosecategory").value;
                if (catid == "Choose Category......") {
                    document.getElementById("customcatid").classList.add("customdisable");
                    document.getElementById("passwordHelpBlock1").style.display = "block";

                } else if (catid != null) {
                    document.getElementById("customcatid").classList.remove("customdisable");
                    document.getElementById("passwordHelpBlock1").style.display = "none";
                } else {
                    document.getElementById("customcatid").classList.add("customdisable");
                    document.getElementById("passwordHelpBlock1").style.display = "block";
                }
            }
        </script>

        <% int catid = Integer.parseInt(request.getParameter("categoryid"));%>


    </head>
    <body>
        <div class="main-wrapper">

            <%@include file="sidebar.jsp" %>



            <div class="page-wrapper">
                <div class="content container-fluid">
                    <div class="page-header">
                        <div class="row align-items-center">
                            <div class="col">
                                <h3 class="page-title">Add Content</h3>
                                <ul class="breadcrumb">
                                    <li class="breadcrumb-item" style="font-weight:700;" >Blogs</li>
                                    <li class="breadcrumb-item">Category</li>
                                    <li class="breadcrumb-item active">Sub Category</li>

                                </ul>
                            </div>
                            <%@include file="../component/message.jsp" %>
                        </div>
                    </div>
                    <div class='text-center'>
                        <h1 class="mt-5" style="font-family: 'Jacques Francois Shadow', serif;">Add Sub Category</h1>
                        <small id="passwordHelpBlock" class="form-text text-success ">
                            Sub Category is also important for adding content in blog
                        </small>
                    </div>
                    <!--start writing content from here-->
                    <form action="addcontent.jsp" method="get">
                        <div class="row mt-5" style="margin:0 20%; ">
                            <div class="form-group col-sm">
                                <label for="Choosecategory" >Select Sub Category</label>
                                <div class="row d-flex justify-content-center">
                                    <div class="input-group mb-3 ">

                                        <div class="input-group-prepend">
                                            <label class="input-group-text " for="Choosecategory">Options</label>
                                        </div>

                                        <select class="custom-select " id="Choosecategory" name="subcategoryid" onblur="getvalue()">
                                            <option selected>Choose Category......</option>
                                            <%                                                subcategorydao subcatda = new subcategorydao(FactoryProvider.getfactory());
                                                List<addsubcategory> allsubcategor = subcatda.getsubcategory();
                                                blogDao bd = new blogDao(FactoryProvider.getfactory());
                                                List<blog> allbl = bd.getblogs();
                                                for (addsubcategory subca : allsubcategor) {
                                                    if (subca.getAddcategoryinsub().getCategoryid() == catid) {
                                                        for (blog bl : allbl) {
                                                            if (bl.getAddblogger().getUserId() == users.getUserId()) {
                                                                if (bl.getAddsubcategoryinblog().getSubcategoryid() == subca.getSubcategoryid()) {

                                            %> 
                                            <option value="<%=subca.getSubcategoryid()%>"><%=subca.getSubcategorytitle()%></option>
                                            <%}}}}
                                                }%>

                                        </select>
                                    </div>
                                    <small id="passwordHelpBlock1" class="form-text text-danger ">
                                        Must Choose Sub category first to add your content in the blog
                                    </small>
                                </div>
                            </div>
                        </div>
                        <div class="text-center pb-5">
                            <button type="submit" id='customcatid'  class="btn btn-primary mt-4 btn-lg customdisable">Add Category</button>
                        </div>
                    </form> 

                </div>
            </div>

            <script src="assets/js/jquery-3.6.0.min.js"></script>
            <script src="assets/js/popper.min.js"></script>
            <script src="assets/plugins/bootstrap/js/bootstrap.min.js"></script>
            <script src="assets/plugins/slimscroll/jquery.slimscroll.min.js"></script>
            <script src="assets/js/script.js"></script>
    </body>
</html>
