<!DOCTYPE html>
<html lang="en">
    <!-- Mirrored from preschool.dreamguystech.com/html-template/profile.jsp by HTTrack Website Copier/3.x [XR&CO'2014], Thu, 28 Oct 2021 11:11:38 GMT -->
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=0">
        <title>VMSBLOG Admin - Profile</title>
        <link rel="shortcut icon" href="assets/img/bmslogos.png" type="image/x-icon">
  <link rel="stylesheet" href="../component/bootstrap-icons.css">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Poppins:ital,wght@0,500;0,600;0,700;1,400&amp;display=swap">
        <link rel="stylesheet" href="assets/plugins/bootstrap/css/bootstrap.min.css">
        <link rel="stylesheet" href="assets/plugins/fontawesome/css/fontawesome.min.css">
        <link rel="stylesheet" href="assets/plugins/fontawesome/css/all.min.css">
        <link rel="stylesheet" href="assets/css/style.css">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />


        <style>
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
            p{
                cursor: default !important;
            }
            div{
                cursor: default !important;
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
              function myFunction() {
                var x = document.getElementById("id_passwordp");
                if (x.type === "password") {
                    x.type = "text";
                    document.getElementById("i2").style.display = "block";
                    document.getElementById("i1").style.display = "none";
                } else {
                    x.type = "password";
                    document.getElementById("i1").style.display = "block";
                    document.getElementById("i2").style.display = "none";
                }
            }
        </script>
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
    </head>
    <body>
        <div class="main-wrapper">




            <%@include file="sidebar.jsp" %>



            <div class="page-wrapper">
                <div class="content container-fluid">
                    <div class="page-header">
                        <div class="row align-items-center">
                            <div class="col">
                                <h3 class="page-title">Profile</h3>
                                <ul class="breadcrumb">
                                    <li class="breadcrumb-item"><a href="index.jsp">Dashboard</a></li>
                                    <li class="breadcrumb-item active">Profile</li>
                                </ul>
                            </div>
                            <%@include file="../component/message.jsp" %>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-12">
                            <div class="profile-header">
                                <div class="row align-items-center">
                                    <div class="col-auto profile-image">
                                         <a class="edit-link" style="color:red" data-toggle="tab" href="#edit_image_tab">
                                             <img class="rounded-circle" alt="User Image" style="height:120px;" src="../images/gallery/userImage/<%=users.getUserImage()%>" title="Click to change image">
                                        </a>
                                    </div>
                                    <div class="col ml-md-n2 profile-user-info">
                                        <h4 class="user-name mb-0"><%=users.getUsername()%></h4>
                                        <h6 class="text-muted"><%=users.getType()%> </h6>
                                    </div>
                                    <div class="col-auto profile-btn">
                                        <a href="#" class="btn btn-primary">
                                            Rate
                                        </a>
                                    </div>
                                </div>
                            </div>
                            <div class="profile-menu">
                                <ul class="nav nav-tabs nav-tabs-solid">
                                    <li class="nav-item">
                                        <a class="nav-link active" data-toggle="tab" href="#per_details_tab">About</a>
                                    </li>
                                    <li class="nav-item">
                                        <a class="nav-link" data-toggle="tab" href="#password_tab">Password</a>
                                    </li>
                                    <li class="nav-item">
                                        <a class="nav-link" data-toggle="tab" href="#edit_detail_tab">Edit</a>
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
                                                        <a class="edit-link" data-toggle="tab" href="#edit_detail_tab"><i class="far fa-edit mr-1"></i>Edit</a>
                                                    </h5>
                                                    <div class="row">
                                                        <p class="col-sm-3 text-muted text-sm-right mb-0 mb-sm-3">User Name</p>
                                                        <p class="col-sm-9"><%=users.getUsername()%> </p>
                                                    </div>
                                                    <div class="row">
                                                        <p class="col-sm-3 text-muted text-sm-right mb-0 mb-sm-3">User Email</p>
                                                        <p class="col-sm-9"><%=users.getUseremail()%> </p>
                                                    </div>

                                                    <div class="row d-flex" style="align-items: center;">
                                                        <p class="col-sm-3 text-muted text-sm-right mb-0 mb-sm-3">Password</p>
                                                        <p class="col-sm-5 form-control d-flex" style="padding: auto; flex-direction: row;" >
                                                            <input type="password" readonly name="user_password" class="col-sm-10" style="border: none;margin:0px;padding: 0px;pointer-events: none;" value="<%=users.getUserPassword()%>"  id="id_passwordp">
                                                            <span class="col-sm d-flex justify-content-end">
                                                                <span id="i1" onclick="myFunction()" class="material-symbols-outlined">  visibility </span>
                                                                <span id="i2" onclick="myFunction()" class="material-symbols-outlined aa">visibility_off</span>
                                                            </span>

                                                        </p>



                                                    </div>
                                                    <div class="row">
                                                        <p class="col-sm-3 text-muted text-sm-right mb-0 mb-sm-3">Mobile</p>
                                                        <p class="col-sm-9"><%=users.getUsermobile()%> </p>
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
                                                    <%if (users.getAccountstatus().equals("active")) { %>
                                                    <p class="text-lg-center" style="font-size: 20px; text-decoration:underline; color:green;"> Active</p>
                                                    <%} else {%>
                                                    <p class="text-lg-center" style="font-size: 20px; text-decoration:underline; color:red;"> Inactive</p>

                                                    <%}%>                            

                                                </div>
                                            </div>

                                        </div>
                                    </div>
                                </div>

                                <!--change password-->

                                <div id="password_tab" class="tab-pane fade">
                                    <div class="card">
                                        <div class="card-body">
                                            <h5 class="card-title">Change Password</h5>
                                            <div class="row">
                                                <div class="col-md-10 col-lg-6">
                                                    <form action="../registerServlet" method="post">
                                                        <!--hidden things-->
                                                        <input value="<%=users.getUserId()%>" name="userid" hidden>
                                                        <input value="changeuserpassword" name="regestrationpage" hidden>
                                                        <input value="active" name="accountstatus" hidden>

                                                        <!--visible things-->

                                                        <div class="form-group">
                                                            <label>Old Password</label>
                                                            <input type="password" name="oldpassword" class="form-control">
                                                        </div>
                                                        <div class="form-group">
                                                            <label for="Password">Password</label>
                                                            <input type="password" class="form-control" id="Password" name="Password" placeholder="Password"  required >
                                                        </div>
                                                        <div class="form-group">
                                                            <label for="ConfirmPassword">Confirm Password</label>
                                                            <input type="ConfirmPassword" class="form-control customborder" onkeyup="checkpassword()" id="ConfirmPassword" name="ConfirmPassword" placeholder="Confirm Password"  required >
                                                        </div>
                                                        <div class="form-group">
                                                            <div class="wrongpass" id="wrongpassword"></div>
                                                        </div>
                                                        <button class="btn btn-primary customdisable" id="registerid" type="submit">Save Changes</button>
                                                    </form>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>


                                <!--edit detail-->


                                <div id="edit_detail_tab" class="tab-pane fade">
                                    <div class="card">
                                        <div class="card-body">
                                            <h5 class="card-title d-flex justify-content-between" >
                                                <span>Edit Details</span>
                                                <a class="edit-link" style="color:red" data-toggle="tab" href="#edit_image_tab"><i class="far fa-edit mr-1"></i>Change Image</a>
                                            </h5>
                                            <div class="row">
                                                <div class="col-md-12">
                                                    <form action="../registerServlet" method="post">
                                                        <!--hidden things-->
                                                        <input value="<%=users.getUserId()%>" name="userid" hidden>
                                                        <input value="changeuserdetail" name="regestrationpage" hidden>
                                                        <!--visible things-->

                                                        <div class="row">
                                                            <div class="form-group col-sm">
                                                                <label>Name</label>
                                                                <input type="text" name="Name" value="<%=users.getUsername()%>" class="form-control">
                                                            </div>
                                                            <div class="form-group col-sm">
                                                                <label>Email</label>
                                                                <input type="email" name="email" value="<%=users.getUseremail() %>" class="form-control">
                                                            </div>
                                                        </div>
                                                        <div class="row">
                                                            <div class="form-group col-sm">
                                                                <label>Mobile No</label>
                                                                <input type="tel" maxlength="10" value="<%=users.getUsermobile()%>" name="MobileNo" class="form-control">
                                                            </div>
                                                        </div>

                                                        <div class="form-group">
                                                            <label>Old Password</label>
                                                            <input type="password" name="oldpassword" class="form-control">
                                                        </div>

                                                        <button class="btn btn-primary" type="submit">Save Changes</button>
                                                    </form>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>



                                <!--change image -->


                                <div id="edit_image_tab" class="tab-pane fade">
                                    <div class="card">
                                        <div class="card-body">
                                            <h5 class="card-title d-flex justify-content-between">
                                                <span>Change Image</span>

                                            </h5>
                                            <div class="row">
                                                <div class="col-md-10 col-lg-6">
                                                    <form action="../registerServlet" method="post" enctype="multipart/form-data">
                                                        <!--hidden things-->
                                                        <input value="<%=users.getUserId()%>" name="userid" hidden>
                                                        <input value="changeuserimage" name="regestrationpage" hidden>

                                                        <!--visible things-->

                                                        <div class="form-group">
                                                            <label>Choose Image</label>
                                                            <input type="file" name="Profileimage" accept=".jpg,.png ,.webp ,.jpeg" class="form-control">
                                                        </div>
                                                        <div class="form-group">
                                                            <label>Old Password</label>
                                                            <input type="password" name="oldpassword" class="form-control">
                                                        </div>
                                                      
                                                        <button class="btn btn-primary" type="submit">Save Changes</button>
                                                    </form>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>





                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <script data-cfasync="false" src="../cdn-cgi/scripts/5c5dd728/cloudflare-static/email-decode.min.js"></script><script src="assets/js/jquery-3.6.0.min.js"></script>
        <script src="assets/js/popper.min.js"></script>
        <script src="assets/plugins/bootstrap/js/bootstrap.min.js"></script>
        <script src="assets/plugins/slimscroll/jquery.slimscroll.min.js"></script>
        <script src="assets/js/script.js"></script>
    </body>
    <!-- Mirrored from preschool.dreamguystech.com/html-template/profile.jsp by HTTrack Website Copier/3.x [XR&CO'2014], Thu, 28 Oct 2021 11:11:39 GMT -->
</html>