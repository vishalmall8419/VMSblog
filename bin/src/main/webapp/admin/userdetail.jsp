
<%@page import="com.blog.helper.FactoryProvider"%>
<%@page import="java.util.List"%>
<%@page import="com.blog.dao.userdao"%>
<!DOCTYPE html>
<html lang="en">

    Mirrored from preschool.dreamguystech.com/html-template/student-details.jsp by HTTrack Website Copier/3.x [XR&CO'2014], Thu, 28 Oct 2021 11:11:49 GMT 
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=0">
        <title>VMSBLOG Admin - Users</title>
        <link rel="shortcut icon" href="assets/img/bmslogos.png" type="image/x-icon">
  <link rel="stylesheet" href="../component/bootstrap-icons.css">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Poppins:ital,wght@0,500;0,600;0,700;1,400&amp;display=swap">

        <link rel="stylesheet" href="assets/plugins/bootstrap/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />

        <link rel="stylesheet" href="assets/plugins/fontawesome/css/fontawesome.min.css">
        <link rel="stylesheet" href="assets/plugins/fontawesome/css/all.min.css">

        <link rel="stylesheet" href="assets/plugins/datatables/datatables.min.css">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />
        <link rel="stylesheet" href="assets/css/style.css">
    </head>
    <style>
        #main-head{
            display: block;
            font-family: "Bungee Spice", sans-serif;
        }
        .aa{
            display: none;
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
    <script>
           function mainHead() {
                var element = document.getElementById('brandname');
                var element2 = document.getElementById('togle4');
               
                if (element.style.display === 'inline' || element.style.display === '' || element2.style.display === 'block' || element2.style.display === ''  ) {
                    element.style.display = 'none';
                    element2.style.display = 'none';
                 
                } else {
                    element.style.display = 'inline';
                    element2.style.display = 'block';
                  
                }
            }


        window.onload = function () {
            document.getElementById('togle4').style.display="block";
            var element = document.getElementById('toggleElement4');
            element.classList.toggle('active');
            var element = document.getElementById('toggleElement4b');
            element.classList.toggle('active');
        };
        <%
            int activeuserid = Integer.parseInt(request.getParameter("userid"));
            userdao allusersDao = new userdao(FactoryProvider.getfactory());
            List<register> allusers = allusersDao.getusers();
            for (register userer : allusers) {
        %>
        function openeye<%=userer.getUserId()%>() {
            document.getElementById("openeye<%=userer.getUserId()%>").style.display = "none";
            document.getElementById("closeeye<%=userer.getUserId()%>").style.display = "block";
            document.getElementById("viewuserpassword<%=userer.getUserId()%>").type = "text";
        }
        function closeeye<%=userer.getUserId()%>() {
            document.getElementById("openeye<%=userer.getUserId()%>").style.display = "block";
            document.getElementById("closeeye<%=userer.getUserId()%>").style.display = "none";
            document.getElementById("viewuserpassword<%=userer.getUserId()%>").type = "password";
        }
        <%}%>
    </script>


    <body>

        <div class="main-wrapper">


            <%@include file="sidebar.jsp" %>


            <div class="page-wrapper">
                <div class="content container-fluid">
                    <div class="page-header">
                        <div class="row align-items-center">
                            <div class="col-sm">
                                <h3 class="page-title">User Detail</h3>
                                <ul class="breadcrumb">
                                    <li class="breadcrumb-item"><a href="viewuser.jsp">Users</a></li>
                                    <li class="breadcrumb-item active">User Details</li>
                                </ul>
                            </div>
                            <%@include file="../component/message.jsp" %>
                        </div>
                    </div>





                    <%                        for (register customUser : allusers) {
                            if (customUser.getUserId() == activeuserid) {
                    %>

                    <div class="row">
                        <div class="col-md-12">
                            <div class="profile-header">
                                <div class="row align-items-center">
                                    <div class="col-auto profile-image">
                                        <a href="#">
                                            <img class="rounded-circle" alt="User Image" src="../images/gallery/userImage/<%=customUser.getUserImage()%>">
                                        </a>
                                    </div>
                                    <div class="col ml-md-n2 profile-user-info">
                                        <h4 class="user-name mb-0"><%=customUser.getUsername()%></h4>
                                        <h6 class="text-muted"><%=customUser.getType()%> </h6>
                                    </div>

                                </div>
                            </div>
                            <div class="profile-menu">
                                <ul class="nav nav-tabs nav-tabs-solid">
                                    <li class="nav-item">
                                        <a class="nav-link active" data-toggle="tab" href="#per_details_tab">About</a>
                                    </li>

                                </ul>
                            </div>
                            <div class="tab-content profile-tab-cont">
                                <div class="tab-pane fade show active" id="per_details_tab">
                                    <div class="row">
                                        <div class="col-lg-9">
                                            <div class="card">
                                                <div class="card-body">
                                                    <h5 class="card-title d-flex justify-content-between">
                                                        <span>Personal Details</span>
                                                    </h5>
                                                    <div class="row">
                                                        <p class="col-sm-3 text-muted text-sm-right mb-0 mb-sm-3">User Id</p>
                                                        <p class="col-sm-9"><%=customUser.getUserId()%> </p>
                                                    </div>
                                                    <div class="row">
                                                        <p class="col-sm-3 text-muted text-sm-right mb-0 mb-sm-3">User Name</p>
                                                        <p class="col-sm-9"><%=customUser.getUsername()%> </p>
                                                    </div>
                                                    <div class="row">
                                                        <p class="col-sm-3 text-muted text-sm-right mb-0 mb-sm-3">User Email</p>
                                                        <p class="col-sm-9"><%=customUser.getUseremail()%> </p>
                                                    </div>

                                                    <div class="row">
                                                        <p class="col-sm-3 text-muted text-sm-right mb-0 mb-sm-3">Mobile</p>
                                                        <p class="col-sm-9"><%=customUser.getUsermobile()%> </p>
                                                    </div>

                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-lg-3">
                                            <div class="card">
                                                <div class="card-body">
                                                    <h5 class="card-title d-flex justify-content-center align-items-center">
                                                        <span class="text-lg-center">Account Status</span>
                                                    </h5>
                                                    <%if (customUser.getAccountstatus().equals("active")) { %>
                                                    <p class="text-lg-center" style="font-size: 20px; text-decoration:underline; color:green;"> Active</p>
                                                    <%} else {%>
                                                    <p class="text-lg-center" style="font-size: 20px; text-decoration:underline; color:red;"> Inactive</p>

                                                    <%}%>

                                                    <hr>
                                                    <form action="../registerServlet" method="post" class="d-flex justify-content-center" style="flex-direction: column;">
                                                        <input value="<%=customUser.getUserId()%>" name="userid" hidden>
                                                        <input value="changestatus" name="regestrationpage" hidden>

                                                        <select class="custom-select mt-3 btn" id="Choosecategory" name="accountstatus">
                                                            <option selected>Choose..</option>
                                                            <option value="active">Active</option>
                                                            <option value="inactive">Inactive</option>  
                                                        </select>
                                                        <button class="btn btn-outline-primary mt-2">SET</button>

                                                    </form>
                                                </div>

                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <%}
                        }%>

                </div>

                <footer>
                    <p>Copyright © 2024 Vishal Mall</p>
                </footer>

            </div>

        </div>


        <script data-cfasync="false" src="../cdn-cgi/scripts/5c5dd728/cloudflare-static/email-decode.min.js"></script><script src="assets/js/jquery-3.6.0.min.js"></script>

        <script src="assets/js/popper.min.js"></script>
        <script src="assets/plugins/bootstrap/js/bootstrap.min.js"></script>

        <script src="assets/plugins/slimscroll/jquery.slimscroll.min.js"></script>

        <script src="assets/js/script.js"></script>
    </body>

</html>