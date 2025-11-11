<%-- 
    Document   : addblogs
    Created on : Sep 2, 2024, 10:19:09 AM
    Author     : vmall
--%>

<%@page import="com.blog.entities.addbook"%>
<%@page import="com.blog.dao.bookdao"%>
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
                                <h3 class="page-title">Edit E-Book</h3>
                                <ul class="breadcrumb">
                                    <li class="breadcrumb-item" style="font-weight:700;" >Ecommerce</li>
                                    <li class="breadcrumb-item active">View E-Book</li>
                                    <li class="breadcrumb-item active">Edit E-Book</li>
                                </ul>
                            </div>
                            <%@include file="../component/message.jsp" %>
                        </div>
                    </div>
                    <%  int bookid = Integer.parseInt(request.getParameter("bookid"));

                        bookcatdao bcdao = new bookcatdao(FactoryProvider.getfactory());
                        List<addebookcat> cat = bcdao.getallbookcategory();
                        bookdao bookdao = new bookdao(FactoryProvider.getfactory());
                        addbook bookbyid = bookdao.getbookbyid(bookid);

                    %>
                    <form action="../addbookservlet" method="post"> 
                        <input hidden value='editebook' name='page'>
                        <input hidden value='<%=users.getUsername()%>' name='sellername'>
                        <input hidden value='<%=bookbyid.getEbookid()%>' name='bookid'>

                        <div class="form-group col-sm-12">
                            <label for="EBookName">E-Book Name</label>
                            <input type="text" class="form-control" value="<%=bookbyid.getEbookName()%>" id="EBookName" name="EBookName" placeholder="E-Book Name" >
                        </div>
                        <div class="form-group col-sm-12">
                            <label for="WriterName">Writer Name</label>
                            <input type="text" class="form-control" value="<%=bookbyid.getWriter()%>" id="WriterName" name="WriterName" placeholder="Writer Name" >
                        </div>
                        <div class="form-group col-sm-12">
                            <label for="NoofPages">No. of Pages</label>
                            <input type="text" class="form-control" id="NoofPages" value="<%=bookbyid.getNo_of_Pages()%>" name="NoofPages" placeholder="No. of Pages ">
                        </div>

                        <div class="form-group col-sm-12">
                            <label for="Price">Price</label>
                            <input type="text" class="form-control" id="Price" value="<%=bookbyid.getPrice()%>" name="Price" placeholder="Price" >
                        </div>
                        <div class="form-group col-sm-12">
                            <label for="Discount">Discount</label>
                            <input type="text" class="form-control" id="Discount" value="<%=bookbyid.getDiscount()%>" name="Discount" placeholder="Discount"   >
                        </div>
                        <div class="form-group col-sm-12">
                            <label for="Category">Category</label>
                            <select id="Category" class="form-control" name="Category" required>
                                <option selected value="<%=bookbyid.getEbookcategory().getCatid()%>"><%=bookbyid.getEbookcategory().getCatname()%></option>
                                <% for (addebookcat bc : cat) {%>
                                <option value="<%=bc.getCatid()%>"><%=bc.getCatname()%></option>
                                <%}%>
                            </select>
                        </div>
                        <div class="form-group col-sm-12">
                            <label for="Language">Language</label>
                            <input type="text" class="form-control" value="<%=bookbyid.getLanguage()%>" id="Language" name="Language" placeholder="Language"   >
                        </div>
                        <div class="form-group col-sm-12">
                            <label for="Publisher">Publisher</label>
                            <input type="text" class="form-control" value="<%=bookbyid.getPublisher()%>" id="Publisher" name="Publisher" placeholder="Publisher"   >
                        </div>
                        <div class="form-group col-sm-12">
                            <label for="Quantity">Quantity</label>
                            <input type="number" class="form-control" value="<%=bookbyid.getQuantity()%>" id="Quantity" name="Quantity" placeholder="Quantity"   >
                        </div>
                        <div class="form-group col-sm-12">
                            <label for="PageQuality">Page Quality</label>
                            <input type="text" class="form-control" id="PageQuality" value="<%=bookbyid.getPage_Quality()%>" name="PageQuality" placeholder="Page Quality" >
                        </div>                          
                        <div class="form-group col-sm-12">
                            <label for="AboutThisBook">About This Book</label>
                            <textarea " class="form-control" id="AboutThisBook" name="AboutThisBook" placeholder="About This Book" rows="5"  required ><%=bookbyid.getAbout_Book()%></textarea>
                        </div> 
                        <div class="form-group col-sm-12 mt-3 mb-5 text-center">
                            <button type="submit" class="btn btn-info">Edit Book</button>
                        </div> 

                </div>
                </form>


            </div>
        </div>
    </div>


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
    <script src="assets/js/jquery-3.6.0.min.js"></script>
    <script src="assets/js/popper.min.js"></script>
    <script src="assets/plugins/bootstrap/js/bootstrap.min.js"></script>
    <script src="assets/plugins/slimscroll/jquery.slimscroll.min.js"></script>
    <script src="assets/js/script.js"></script>
</body>
</html>
