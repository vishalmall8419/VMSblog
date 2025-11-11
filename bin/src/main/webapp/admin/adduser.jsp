<%-- 
    Document   : adduser
    Created on : Sep 16, 2024, 8:23:13 PM
    Author     : vmall
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=0">
        <title>VMSBLOG Admin - User</title>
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
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Protest+Guerrilla&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
  <link rel="stylesheet" href="../component/bootstrap-icons.css">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />

        <style>
            #main-head{
                display: block;
                font-family: "Bungee Spice", sans-serif;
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
                var element = document.getElementById('toggleElement4a');
                element.classList.toggle('active');
            };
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
    <body>
        <div class="main-wrapper">

            <%@include file="sidebar.jsp" %>



            <div class="page-wrapper">
                <div class="content container-fluid">
                    <div class="page-header">
                        <div class="row align-items-center">
                            <div class="col">
                                <h3 class="page-title">Add User</h3>
                                <ul class="breadcrumb">
                                    <li class="breadcrumb-item" style="font-weight:700;">Users</li>
                                    <li class="breadcrumb-item active">Add User</li>
                                </ul>
                            </div>
                            <%@include file="../component/message.jsp" %>
                        </div>
                    </div>

                    <div >
                        <form action="../registerServlet" method="post" enctype="multipart/form-data"> 
                            <input hidden name="regestrationpage" value="adduserpage">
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
