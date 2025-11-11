
<%@page import="com.blog.dao.bookdao"%>
<%@page import="com.blog.entities.addbook"%>
<%@page import="com.blog.entities.blog"%>
<%@page import="com.blog.dao.blogDao"%>
<%@page import="com.blog.entities.addsubcategory"%>
<%@page import="com.blog.entities.newslatter"%>
<%@page import="com.blog.dao.userdao"%>
<%@page import="com.blog.dao.newslatterDao"%>
<%@page import="com.blog.dao.subcategorydao"%>
<%@page import="java.util.List"%>
<%@page import="com.blog.entities.addcategory"%>
<%@page import="com.blog.helper.FactoryProvider"%>
<%@page import="com.blog.dao.categorydao"%>
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=0">
        <title>VMSBLOG Admin - Dashboard</title>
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
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <link rel="stylesheet" href="../component/bootstrap-icons.css">
        <link rel="stylesheet" href="../component/bootstrap-icons.css">

        <style>
            #main-head{
                display: block;
                font-family: "Bungee Spice", sans-serif;
            }
            .card-body{
                display: flex;
                align-items: center;
                flex-direction: column;
            }
            .card:nth-child(1){
                background: #effff2;
            }
            .card:nth-child(2){
                background: #ffeffd;
            }
            .card:nth-child(3){
                background: #f6ffdb;
            }
            .card:nth-child(4){
                background: #ffdbdb;
            }
            .card:nth-child(5){
                background: #dbffd9;
            }
            .card:nth-child(6){
                background: #d9f9ff;
            }
            .card:nth-child(7){
                background: #d9e8ff;
            }

            .card:nth-child(1) > .anker > .card-body >h1{
                color: #7cff94;
            }
            .card:nth-child(2) > .anker >.card-body >h1{
                color: #f7a1ec;
            }
            .card:nth-child(3) > .anker >.card-body >h1{
                color: #9ea38f;
            }
            .card:nth-child(4) > .anker > .card-body >h1{
                color: #fc99b5;
            }
            .card:nth-child(5) > .anker > .card-body >h1{
                color: #508256;
            }
            .card:nth-child(6) > .anker > .card-body >h1{
                color: #69c7ec;
            }
            .card:nth-child(7) > .anker > .card-body >h1{
                color: #6679c5;
            }


            .card:nth-child(1) > .anker > .card-body >i{
                color: #678885;
            }
            .card:nth-child(2) > .anker > .card-body >i{
                color: #ab7072;
            }
            .card:nth-child(3) > .anker > .card-body >i{
                color: #bf9e76;
            }
            .card:nth-child(4) > .anker > .card-body >i{
                color: #976074;
            }
            .card:nth-child(5) > .anker > .card-body >i{
                color: #6ea76b;
            }
            .card:nth-child(6) > .anker > .card-body >i{
                color: #6685a0;
            }
            .card:nth-child(7) > .anker > .card-body >i{
                color: #5496cf;
            }

            .card-body > h2{

                font-weight: 800;
                color: #976946;

            }
            .card-body > i{
                font-size: 5rem;
            }
            .card-columns{
                widows:2;
            }
        </style>
        <script>
            function mainHead() {
                var element = document.getElementById('brandname');
                var element2 = document.getElementById('togle1');

                if (element.style.display === 'inline' || element.style.display === '' || element2.style.display === 'block' || element2.style.display === '') {
                    element.style.display = 'none';
                    element2.style.display = 'none';

                } else {
                    element.style.display = 'inline';
                    element2.style.display = 'block';

                }
            }

            window.onload = function () {
                document.getElementById('togle1').style.display = "block";
                var element = document.getElementById('toggleElement1');
                element.classList.toggle('active');
                var element = document.getElementById('toggleElement1a');
                element.classList.toggle('active');
            };
        </script>   

    </head>
    <body>
        <div class="main-wrapper">

            <%@include file="sidebar.jsp" %>
            <div class="page-wrapper " style="overflow-x: scroll;">
                <div class="content container-fluid">
                    <div class="page-header">
                        <div class="row">
                            <div class="col-sm-12">
                                <h3 class="page-title">Welcome <%=users.getUsername()%></h3>
                                <ul class="breadcrumb">
                                    <li class="breadcrumb-item active">Dashboard</li>
                                </ul>
                            </div>
                        </div>
                    </div>

                    <div class="row " style="padding: 0px 3rem">

                        <!--content-->

                        <% categorydao allca = new categorydao(FactoryProvider.getfactory());
                            subcategorydao allsubca = new subcategorydao(FactoryProvider.getfactory());
                            newslatterDao allsubs = new newslatterDao(FactoryProvider.getfactory());
                            userdao alluser = new userdao(FactoryProvider.getfactory());
                            blogDao allblog = new blogDao(FactoryProvider.getfactory());
                            bookdao allbookdao = new bookdao(FactoryProvider.getfactory());

                            List<addcategory> catego = allca.getcategory();
                            List<register> allus = alluser.getusers();
                            List<blog> allblogs = allblog.getblogs();
                            List<addbook> allbooks = allbookdao.getallbook();
                            List<newslatter> allsubscriber = allsubs.getallnewslatter();
                            List<addsubcategory> allsubcat = allsubca.getsubcategory();
                        %>

                        <div class="card-columns">

                            <!--all users-->

                            <%
                                int i = 0;
                                for (register allu : allus) {
                                    i++;
                                }
                                if (i > 0) {
                            %>
                            <div class="card">
                                <a class="anker" title="View User" href="viewuser.jsp">
                                    <div class="card-body">
                                        <i class="fa-duotone fa-solid fa-user-check"></i>
                                        <h1 class="card-title">All Users</h1>
                                        <h2 class="card-text"><%=i%></h2>
                                    </div>
                                </a>
                            </div>
                            <%}%>

                            <!--all category-->

                            <%
                                int j = 0;
                                for (addcategory c : catego) {
                                    j++;
                                }
                                if (j > 0) {
                            %>

                            <div class="card">
                                <a class="anker" title="View Category" href="viewcategory.jsp">
                                    <div class="card-body">
                                        <i class="fa-duotone fa-solid fa-layer-group"></i>
                                        <h1 class="card-title">Category</h1>
                                        <h2 class="card-text"><%=j%></h2>
                                    </div>
                                </a>    
                            </div>
                            <%}%>

                            <!--all sub category-->

                            <% int k = 0;
                                for (addsubcategory subc : allsubcat) {
                                    k++;
                                }
                                if (k > 0) {
                            %>
                            <div class="card">
                                <a class="anker" title="View Sub Category" href="viewsubcategory.jsp">
                                    <div class="card-body">
                                       <i class="fa-solid fa-table-cells"></i>
                                        <h1 class="card-title">Sub Category</h1>
                                        <h2 class="card-text"><%=k%></h2>
                                    </div>
                                </a>
                            </div>
                            <%}%>

                            <!--subscribers-->

                            <%
                                int l = 0;
                                for (newslatter subscri : allsubscriber) {
                                    l++;
                                }
                                if (l > 0) {
                            %>
                            <div class="card">
                                <a class="anker" title="View Subscriber" href="viewsubscriber.jsp">
                                    <div class="card-body">
                                        <i class="fa-duotone fa-solid fa-users"></i>
                                        <h1 class="card-title">Subscribers</h1>
                                        <h2 class="card-text"><%=l%></h2>
                                    </div>
                                </a>
                            </div>
                            <%}%>

                            <!--Active users-->

                            <%
                                int m = 0;
                                for (register allu : allus) {
                                    if (allu.getType().trim().equals("user")) {
                                        if (allu.getAccountstatus().trim().equals("active")) {
                                            m++;
                                        }
                                    }
                                }
                                if (m
                                        > 0) {
                            %>
                            <div class="card">
                                <a class="anker" title="View Active User" href="viewactiveuser.jsp">
                                    <div class="card-body">
                                        <i class="fa-duotone fa-solid fa-users"></i>
                                        <h1 class="card-title">Active Users</h1>
                                        <h2 class="card-text"><%=m%></h2>
                                    </div>
                                </a>
                            </div>
                            <%}%>

                            <!--inactive users-->

                            <%
                                int n = 0;
                                for (register allu : allus) {
                                    if (allu.getType().trim().equals("user")) {
                                        if (allu.getAccountstatus().trim().equals("inactive")) {
                                            n++;
                                        }
                                    }
                                }
                                if (n
                                        > 0) {
                            %>
                            <div class="card">
                                <a class="anker" title="View Inactive User" href="viewinactiveuser.jsp">
                                    <div class="card-body">
                                        <i class="fa-duotone fa-solid fa-users"></i>
                                        <h1 class="card-title">Inactive Users</h1>
                                        <h2 class="card-text"><%=n%></h2>
                                    </div>
                                </a>
                            </div>
                            <%}%>

                            <!--all Blogs-->

                            <% int p = 0;
                                for (blog abl : allblogs) {
                                    p++;
                                }
                                if (p
                                        > 0) {
                            %>
                            <div class="card">
                                <a class="anker" title="View All Blogs" href="viewblogs.jsp">
                                    <div class="card-body">
                                        <i class="fa-duotone fa-solid fa-braille"></i>
                                        <h1 class="card-title">All Blogs</h1>
                                        <h2 class="card-text"><%=p%></h2>
                                    </div>
                                </a>
                            </div>
                            <%}%>
                            <!--all EBooks-->

                            <% int q = 0;
                                for (addbook albooks : allbooks) {
                                    q++;
                                }
                                if (q > 0) {
                            %>
                            <div class="card">
                                <a class="anker" title="View All Blogs" href="viewblogs.jsp">
                                    <div class="card-body">
                                        <i class="fa-solid fa-swatchbook"></i>
                                        <h1 class="card-title">All EBooks</h1>
                                        <h2 class="card-text"><%=q%></h2>
                                    </div>
                                </a>
                            </div>
                            <%}%>

                        </div>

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