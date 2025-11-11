<%-- 
    Document   : addsubcategory
    Created on : Sep 1, 2024, 6:54:10 PM
    Author     : vmall
--%>


<%@page import="com.blog.dao.categorydao"%>
<%@page import="java.util.List"%>
<%@page import="com.blog.entities.addcategory"%>
<%@page import="com.blog.helper.FactoryProvider"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=0">
        <title>VMSBLOG User - Category</title>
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
                var element2 = document.getElementById('togle2');
               
                if (element.style.display === 'inline' || element.style.display === '' || element2.style.display === 'block' || element2.style.display === ''  ) {
                    element.style.display = 'none';
                    element2.style.display = 'none';
                 
                } else {
                    element.style.display = 'inline';
                    element2.style.display = 'block';
                  
                }
            }


            window.onload = function () {
                  document.getElementById('togle2').style.display="block";
                var element = document.getElementById('toggleElement2');
                element.classList.toggle('active');
                var element = document.getElementById('toggleElement2b');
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
                                <h3 class="page-title">Add Sub Category</h3>
                                <ul class="breadcrumb">
                                    <li class="breadcrumb-item" style="font-weight:700;">Category</li>
                                    <li class="breadcrumb-item active">Add Sub Category</li>
                                </ul>
                            </div>
                            <%@include file="../component/message.jsp" %>
                        </div>
                    </div>

                    <!--start writing content from here-->










                    <form action="../addsubcategoryservlets" method="post" enctype="multipart/form-data"> 
                         <input hidden value='addsubcatpage' name='subcatpage'>
                         <input hidden value='<%=users.getUserId()%>' name='subcategorizer'>
                        <div class="row">
                            <div class="form-group col-sm">
                                <label for="Title">Sub-category Title</label>
                                <input type="text" maxlength="490" class="form-control" id="Title" name="Title" placeholder="Category Name"  required >
                            </div>
                        </div>
                        <div class="row">
                            <div class="form-group col-sm">
                                <label for="BriefDescription">Brief Description</label>
                                <input type="text" maxlength="490" class="form-control" id="BriefDescription" name="BriefDescription" placeholder="Brief Description"  required >
                            </div>
                        </div>
                        <div class="row">
                            <div class="form-group col-sm">
                                <label for="Image">Related Image </label>
                                <input type="file" class="form-control" id="Image" name="Image"   required >
                            </div>
                        </div>
                        <div class="row">
                            <div class="form-group col-sm">
                                <label for="Choosecategory" >Select Category</label>

                                <div class="input-group mb-3">
                                    <div class="input-group-prepend">
                                        <label class="input-group-text" for="Choosecategory">Options</label>
                                    </div>
                                    <select class="custom-select" id="Choosecategory" name="categoryid">
                                        <option selected>Choose...</option>
                                        <%                                           categorydao catdao = new categorydao(FactoryProvider.getfactory());
                                            List<addcategory> allCategory = catdao.getcategory();
                                            for (addcategory cat : allCategory) {
                                        %>

                                        <option value="<%=cat.getCategoryid()%>"><%=cat.getCategoryname()%></option>
                                        <%}%>

                                    </select>
                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="FullDescription">Full Description</label>
                            <textarea maxlength="9990" class="form-control" id="FullDescription" name="FullDescription" rows="5" required ></textarea>
                        </div>
                        <div class="text-center pb-5">
                            <button type="submit" id="register_student"  class="disabled btn btn-outline-info mt-4 btn-lg">Add Sub-Category</button>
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