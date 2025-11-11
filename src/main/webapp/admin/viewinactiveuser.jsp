<%@page import="com.blog.helper.FactoryProvider"%>
<%@page import="com.blog.dao.userdao"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Scanner"%>
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=0">
        <title>VMSBLOG Admin - Users</title>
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
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />
        <link rel="stylesheet" href="../component/bootstrap-icons.css">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />

        <style>
            #main-head{
                display: block;
                font-family: "Bungee Spice", sans-serif;
            }
            .emptyparr{
                font-family:'Protest Guerrilla', sans-serif;
                font-weight: 400;
                color: #acd7d7ab ;
            }
            td{
                cursor: default;
            }
            a{
                color: black;
            }
            a:hover{
                text-decoration: underline !important;
            }
            @media only screen and (min-width: 1470px) and (max-width: 1620px) {
                .emptyparr{
                    font-size: 10em;
                }
            }
            @media only screen and (min-width: 1370px) and (max-width: 1470px) {
                .emptyparr{
                    font-size: 9em;
                }
            }
            @media only screen and (min-width: 1270px) and (max-width: 1370px) {
                .emptyparr{
                    font-size: 8em;
                }
            }
            @media only screen and (min-width: 1170px) and (max-width: 1270px) {
                .emptyparr{
                    font-size: 7.3em;
                }
            }
            @media only screen and (min-width: 1070px) and (max-width: 1170px) {
                .emptyparr{
                    font-size: 6.33em;
                }
            }
            @media only screen and (min-width: 330px) and (max-width: 1070px) {
                .emptyparr{
                    font-size: 5em;
                }
            }
            @media only screen and (min-width: 260px) and (max-width: 330px) {
                .emptyparr{
                    font-size: 3.7em;
                }
            }
            @media only screen and (min-width: 160px) and (max-width: 260px) {
                .emptyparr{
                    font-size: 2.5em;
                }
            }
            @media only screen and (min-width: 110px) and (max-width: 160px) {
                .emptyparr{
                    font-size: 1.5em;
                }
            }
            @media only screen and (min-width: 50px) and (max-width: 110px) {
                .emptyparr{
                    font-size: 1em;
                }
            }
            .firstcapital{
                text-transform: capitalize;
            }


            #search{
                border: 0px !important;
                width: 100% !important;
            }
            #search:focus{
                border: 0px !important;
            }
            #search:hover{
                border: 0px !important;
            }
        </style>
        <% String search = request.getParameter("search");%>

        <script>
            function mainHead() {
                var element = document.getElementById('brandname');
                var element2 = document.getElementById('togle4');

                if (element.style.display === 'inline' || element.style.display === '' || element2.style.display === 'block' || element2.style.display === '') {
                    element.style.display = 'none';
                    element2.style.display = 'none';

                } else {
                    element.style.display = 'inline';
                    element2.style.display = 'block';

                }
            }


            window.onload = function () {
                document.getElementById('togle4').style.display = "block";
                var element = document.getElementById('toggleElement4');
                element.classList.toggle('active');
                var element = document.getElementById('toggleElement4d');
                element.classList.toggle('active');
            };

            <% userdao viewalluser = new userdao(FactoryProvider.getfactory());
                List<register> vauser = viewalluser.getusers();
            %>


        </script> 
    </head>
    <body>



        <div class="main-wrapper">

            <%@include file="sidebar.jsp" %>
            <div class="page-wrapper " style="overflow-x: scroll;">
                <div class="content container-fluid">
                    <div class="page-header">
                        <div class="row align-items-center">
                            <div class="col">
                                <h3 class="page-title">View Inactive Users</h3>
                                <ul class="breadcrumb">
                                    <li class="breadcrumb-item" style="font-weight:700;">Users</li>
                                    <li class="breadcrumb-item ">  View Inactive Users</li>
                                </ul>
                            </div>
                            <%
                                int total = 0;
                                for (register alblog : vauser) {
                                    if (alblog.getType().trim().equals("user")) {
                                        if (alblog.getAccountstatus().trim().equals("inactive")) {
                                            total++;
                                        }
                                    }
                                }
                            %>
                            <span class="btn btn-info"><%=total%></span>
                            <%@include file="../component/message.jsp" %>
                        </div>
                    </div>

                    <div class="row flex-row-reverse" style="margin-right:5%;margin-bottom: 2%;">
                        <form action="viewinactiveuser.jsp" method="get" class="row row-cols-lg-auto g-3 align-items-center mt-1">
                            <div class="col-12 d-flex flex-row form-control">
                                <button type="submit" style="border:none;background: transparent;display: flex;"><span class="material-symbols-outlined">search</span></button>
                                <input type="text" id="search" name="search" placeholder="Search" value="<%if (search != null) {
                                        out.print(search);
                                    }%>">
                            </div>
                        </form>
                    </div>
                    <div class="table-responsive">


                        <!--table.-->




                        <div class="table-responsive">


                            <%                                Scanner sc = new Scanner(System.in);
                                int l = 0;
                                for (register pp : vauser) {
                                    l++;
                                }

                                int forarray = 0;
                                int arraylen = 0;

                                for (register alblog : vauser) {
                                    if (alblog.getType().trim().equals("user")) {
                                        if (alblog.getAccountstatus().trim().equals("inactive")) {
                                            int array[] = new int[l];
                                            forarray++;
                                            arraylen = array.length;
                                        }
                                    }
                                }

                                if (arraylen == 0) {

                            %>
                            <div class="d-flex justify-content-center align-items-center">

                                <p class="emptyparr">Empty User</p>
                            </div>

                            <%} else {%>
                            <table class="table">
                                <thead class="thead-dark">
                                    <tr>
                                        <th scope="col-sm">Sr no.</th>
                                        <th scope="col-sm">Image</th>
                                        <th scope="col-sm">Name</th>
                                        <th scope="col-sm">Email</th>
                                        <th scope="col-sm">Mobile No</th>
                                        <th scope="col-sm">Status</th>
                                        <th scope="col-sm">Action</th>
                                        <th scope="col-sm">Detail</th>

                                    </tr>
                                </thead>
                                <tbody>
                                    <%                                    int a = 0;

                                        for (register auser : vauser) {
                                            if (auser.getType().equals("user")) {
                                                if (auser.getAccountstatus().trim().equals("inactive")) {
                                                    a++;
                                                    if (search != null) {
                                                        if (auser.getUsername().toLowerCase().contains(search.toLowerCase()) || auser.getUsermobile().toLowerCase().contains(search.toLowerCase()) || auser.getUseremail().toLowerCase().contains(search.toLowerCase())) {


                                    %>
                                    <tr>
                                        <th scope="row"><%=a%></th>
                                <form action="../deleteservlet" method="post">
                                    <input value="admin" name="page" hidden>
                                    <input style="border:none;" value="<%=auser.getUserId()%>" hidden name="userid" >
                                    <input hidden name="place" value="viewuser">
                                    <td><img src="../images/gallery/userImage/<%=auser.getUserImage()%>"  style="max-height: 60px;border-radius:5px; "> </td>
                                    <td class="firstcapital"><a href="userdetail.jsp?userid=<%=auser.getUserId()%>"><%=auser.getUsername()%> </a></td>
                                    <td><%=auser.getUseremail()%></td>
                                    <td><%=auser.getUsermobile()%></td>
                                    <td class="firstcapital"><%=auser.getAccountstatus()%></td>
                                    <td><button class="btn btn-warning ">delete</button></td>                                     
                                    <td><a href="userdetail.jsp?userid=<%=auser.getUserId()%>" class="btn btn-outline-info ">Detail</a></td>                                     
                                </form>
                                </tr>

                                <%}
                                } else {%>        <tr>
                                    <th scope="row"><%=a%></th>
                                <form action="../deleteservlet" method="post">
                                    <input value="admin" name="page" hidden>
                                    <input style="border:none;" value="<%=auser.getUserId()%>" hidden name="userid" >
                                    <input hidden name="place" value="viewuser">
                                    <td><img src="../images/gallery/userImage/<%=auser.getUserImage()%>"  style="max-height: 60px;border-radius:5px; "> </td>
                                    <td class="firstcapital"><a href="userdetail.jsp?userid=<%=auser.getUserId()%>"><%=auser.getUsername()%> </a></td>
                                    <td><%=auser.getUseremail()%></td>
                                    <td><%=auser.getUsermobile()%></td>
                                    <td class="firstcapital"><%=auser.getAccountstatus()%></td>
                                    <td><button class="btn btn-warning ">delete</button></td>                                     
                                    <td><a href="userdetail.jsp?userid=<%=auser.getUserId()%>" class="btn btn-outline-info ">Detail</a></td>                                     
                                </form>
                                </tr><%}
                                            }
                                        }
                                    }%>

                                </tbody>
                            </table>
                            <%}%>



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
