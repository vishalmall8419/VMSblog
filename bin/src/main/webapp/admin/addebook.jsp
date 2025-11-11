<%-- 
    Document   : addblogs
    Created on : Sep 2, 2024, 10:19:09 AM
    Author     : vmall
--%>

<%@page import="com.blog.entities.addebookcat"%>
<%@page import="com.blog.dao.bookcatdao"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=0">
        <title>VMSBLOG Admin - E Book</title>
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
                var element2 = document.getElementById('togle6');
                if (element.style.display === 'inline' || element.style.display === '' || element2.style.display === 'block' || element2.style.display === '') {
                    element.style.display = 'none';
                    element2.style.display = 'none';

                } else {
                    element.style.display = 'inline';
                    element2.style.display = 'block';

                }
            }


            window.onload = function () {
                document.getElementById('togle6').style.display = "block";
                var element = document.getElementById('toggleElement6');
                element.classList.toggle('active');
                var element = document.getElementById('toggleElement6b');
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
                                <h3 class="page-title">Add E-Book</h3>
                                <ul class="breadcrumb">
                                    <li class="breadcrumb-item" style="font-weight:700;" >Ecommerce</li>
                                    <li class="breadcrumb-item active">Add E-Book</li>
                                </ul>
                            </div>
                            <%@include file="../component/message.jsp" %>
                        </div>
                    </div>
                    <%     bookcatdao bcdao = new bookcatdao(FactoryProvider.getfactory());
                        List<addebookcat> cat = bcdao.getallbookcategory();

                    %>
                    <form action="../addbookservlet" method="post" enctype="multipart/form-data"> 
                        <input hidden value='addebook' name='page'>
                        <input hidden value='<%=users.getUserId()%>' name='seller'>
                        <div class="row">
                            <div class="row col-sm-12">
                                <div class="row col-sm-8">

                                    <div class="form-group col-sm-12">
                                        <label for="EBookName">E-Book Name</label>
                                        <input type="text" class="form-control" id="EBookName" name="EBookName" placeholder="E-Book Name"  required >
                                    </div>
                                    <div class="form-group col-sm-12">
                                        <label for="WriterName">Writer Name</label>
                                        <input type="text" class="form-control" id="WriterName" name="WriterName" placeholder="Writer Name"  required >
                                    </div>
                                    <div class="form-group col-sm-12">
                                        <label for="NoofPages">No. of Pages</label>
                                        <input type="number" class="form-control" id="NoofPages" name="NoofPages" placeholder="No. of Pages "  required >
                                    </div>
                                </div>
                                <div class="form-group col-sm-4 d-flex" style="flex-direction: column;">
                                    <label for="BookImage">Book Image</label>
                                    <input type="file" class="form-control-file" accept=".png" hidden id="BookImage" name="BookImage" placeholder="Book Image"  required >
                                    <label for="BookImage"> <img style="max-width:250px;" id="preview" for="BookImage" src="../images/selectimage.webp" alt="Image Preview"></label>
                                </div>
                            </div>
                            <div class="form-group col-sm-12">
                                <label for="pdf">Book PDF</label>
                                <input type="file" accept=".pdf" class="form-control" id="pdf" name="pdf" placeholder="pdf"  required >
                            </div>
                            <div class="form-group col-sm-12">
                                <label for="Price">Price</label>
                                <input type="number" class="form-control" id="Price" name="Price" placeholder="Price"  required >
                            </div>
                            <div class="form-group col-sm-12">
                                <label for="Discount">Discount</label>
                                <input type="number" class="form-control" id="Discount" name="Discount" placeholder="Discount Percentage"  required >
                            </div>
                            <div class="form-group col-sm-12">
                                <label for="Category">Category</label>
                                <select id="Category" class="form-control" name="Category" required>
                                    <option selected>Choose....</option>
                                    <% for (addebookcat bc : cat) {%>
                                    <option value="<%=bc.getCatid()%>"><%=bc.getCatname()%></option>
                                    <%}%>
                                </select>
                            </div>
                            <div class="form-group col-sm-12">
                                <label for="Language">Language</label>
                                <input type="text" class="form-control" id="Language" name="Language" placeholder="Language"  required >
                            </div>
                            <div class="form-group col-sm-12">
                                <label for="Publisher">Publisher</label>
                                <input type="text" class="form-control" id="Publisher" name="Publisher" placeholder="Publisher"  required >
                            </div>
                            <div class="form-group col-sm-12">
                                <label for="Quantity">Quantity</label>
                                <input type="number" class="form-control" id="Quantity" name="Quantity" placeholder="Quantity"  required >
                            </div>
                            <div class="form-group col-sm-12">
                                <label for="PageQuality">Page Quality</label>
                                <input type="text" class="form-control" id="PageQuality" name="PageQuality" placeholder="Page Quality"  required >
                            </div>                          
                            <div class="form-group col-sm-12">
                                <label for="AboutThisBook">About This Book</label>
                                <textarea " class="form-control" id="AboutThisBook" name="AboutThisBook" placeholder="About This Book" rows="5"  required ></textarea>
                            </div> 
                            <div class="form-group col-sm-12 mt-3 mb-5 text-center">
                                <button type="submit" class="btn btn-info">Add Book</button>
                            </div> 

                        </div>
                    </form>


                </div>
            </div>
        </div>

        <script src="assets/js/jquery-3.6.0.min.js"></script>

        <script>
            const fileInput = document.getElementById('BookImage');
            const preview = document.getElementById('preview');

            fileInput.addEventListener('change', function (event) {
                const file = event.target.files[0];
                if (file) {
                    const reader = new FileReader();
                    reader.onload = function (e) {
                        preview.src = e.target.result;
                        preview.style.display = 'block'; // Show the image
                    };
                    reader.readAsDataURL(file);
                }
            });

        </script>

        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <script src="assets/js/popper.min.js"></script>
        <script src="assets/plugins/bootstrap/js/bootstrap.min.js"></script>
        <script src="assets/plugins/slimscroll/jquery.slimscroll.min.js"></script>
        <script src="assets/js/script.js"></script>
    </body>
</html>
