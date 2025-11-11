<%@page import="com.blog.entities.addsubcategory"%>
<%@page import="com.blog.dao.subcategorydao"%>
<%@page import="com.blog.entities.addcategory"%>
<%@page import="com.blog.helper.FactoryProvider"%>
<%@page import="com.blog.dao.categorydao"%>
<!DOCTYPE html>
<html lang="en">

    <!-- Mirrored from preschool.dreamguystech.com/html-template/edit-subject.jsp by HTTrack Website Copier/3.x [XR&CO'2014], Thu, 28 Oct 2021 11:11:50 GMT -->
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=0">
        <title> VMSBLOG Admin - Category</title>
        <link rel="shortcut icon" href="assets/img/bmslogos.png" type="image/x-icon">

        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Poppins:ital,wght@0,500;0,600;0,700;1,400&amp;display=swap">
  <link rel="stylesheet" href="../component/bootstrap-icons.css">
        <link rel="stylesheet" href="assets/plugins/bootstrap/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />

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
                var element2 = document.getElementById('toglepp');
              
                if (element.style.display === 'inline' || element.style.display === '' || element2.style.display === 'block' || element2.style.display === ''  ) {
                    element.style.display = 'none';
                    element2.style.display = 'none';
                 
                } else {
                    element.style.display = 'inline';
                    element2.style.display = 'block';
                  
                }
            }


            window.onload = function () {
                document.getElementById('toglepp').style.display="block";
                var element = document.getElementById('toggleElementpp');
                element.classList.toggle('active');
                var element = document.getElementById('toggleElementppb');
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
                                <h3 class="page-title">Sub Category Detail</h3>
                                <ul class="breadcrumb">
                                    <li class="breadcrumb-item">Category</li>
                                    <li class="breadcrumb-item"><a href="viewsubcategory.jsp">View Sub Category</a></li>
                                    <li class="breadcrumb-item active">Sub Category Detail</li>
                                </ul>
                            </div>
                            <%@include file="../component/message.jsp" %>
                        </div>
                    </div>
                    <% int editbysubcatid = Integer.parseInt(request.getParameter("subcatid"));
                        subcategorydao detailsubcat = new subcategorydao(FactoryProvider.getfactory());
                        addsubcategory editsubcat = detailsubcat.getsubcategorybyid(editbysubcatid);

                    %>
                    <div class="row">
                        <div class="col-sm-12">
                            <div class="card">
                                <div class="card-body">
                                    <form action="../addsubcategoryservlets" method="post">
                                        <!--hidden things-->

                                        <input hidden value='<%=editsubcat.getSubcategoryid()%>' name='editsubcatid'>
                                        <input hidden value='editsubcatpage' name='subcatpage'>
                                        <input hidden value='<%=users.getUserId()%>' name='subcategorizer'>
                                        <input type="text" value="<%=editsubcat.getImage()%>" name='Image' hidden/>
                                        <input value="<%=editsubcat.getAddcategoryinsub().getCategoryid()%>" name='categoryid' hidden>

                                        <!--visible things-->

                                        <div class="row">
                                            <div class="col-12">
                                                <h5 class="form-title"><span>Sub Category Information</span></h5>
                                            </div>
                                            <div class="col-12 col-sm-6">
                                                <div class="form-group">
                                                    <label>Sub Category Title</label>
                                                    <p><%=editsubcat.getSubcategorytitle()%></p>
                                                </div>
                                            </div>
                                            <div class="col-12 col-sm-6">
                                                <div class="form-group">
                                                    <label>Sub Category Creator</label>
                                                    <p><a href="userdetail.jsp?userid=<%=editsubcat.getAddsubcategorizer().getUserId()%>" style="text-transform: capitalize;"><%=editsubcat.getAddsubcategorizer().getUsername()%></a></p>
                                                </div>
                                            </div>
                                            <div class="col-12 col-sm-12">
                                                <div class="form-group">
                                                    <label>Sub Category Brief Description</label>
                                                    <p><%=editsubcat.getBriefdescription()%></p>
                                                </div>
                                            </div>
                                            <div class="col-12 col-sm-12">
                                                <div class="form-group">
                                                    <label>Sub Category Full Description</label>
                                                    <P> <%=editsubcat.getFulldescription()%></P>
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

        <script src="assets/js/script.js"></script>
    </body>

    <!-- Mirrored from preschool.dreamguystech.com/html-template/edit-subject.jsp by HTTrack Website Copier/3.x [XR&CO'2014], Thu, 28 Oct 2021 11:11:50 GMT -->
</html>