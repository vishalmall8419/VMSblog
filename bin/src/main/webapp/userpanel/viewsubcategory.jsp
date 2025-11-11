<%-- 
    Document   : viewblog
    Created on : Sep 16, 2024, 10:42:13 AM
    Author     : vmall
--%>

<%@page import="com.blog.entities.addsubcategory"%>
<%@page import="com.blog.dao.subcategorydao"%>
<%@page import="java.util.Scanner"%>
<%@page import="java.util.List"%>
<%@page import="com.blog.entities.addcategory"%>
<%@page import="com.blog.helper.FactoryProvider"%>
<%@page import="com.blog.dao.categorydao"%>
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
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Protest+Guerrilla&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="../component/bootstrap-icons.css">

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
            @media only screen and (min-width: 1470px) and (max-width: 1620px) {
                .emptyparr{
                    font-size: 8em;
                }
            }
            @media only screen and (min-width: 1370px) and (max-width: 1470px) {
                .emptyparr{
                    font-size: 7em;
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



        </style>
        <script>
            function mainHead() {
                var element = document.getElementById('brandname');
                var element2 = document.getElementById('togle2');

                if (element.style.display === 'inline' || element.style.display === '' || element2.style.display === 'block' || element2.style.display === '') {
                    element.style.display = 'none';
                    element2.style.display = 'none';

                } else {
                    element.style.display = 'inline';
                    element2.style.display = 'block';

                }
            }


            window.onload = function () {
                document.getElementById('togle2').style.display = "block";
                var element = document.getElementById('toggleElement2');
                element.classList.toggle('active');
                var element = document.getElementById('toggleElement2d');
                element.classList.toggle('active');
            };
        </script> 
    </head>
    <body>


        <% subcategorydao viewallsubcategories = new subcategorydao(FactoryProvider.getfactory());
            List<addsubcategory> vasc = viewallsubcategories.getsubcategory();
        %>

        <div class="main-wrapper">

            <%@include file="sidebar.jsp" %>
            <div class="page-wrapper " style="overflow-x: scroll;">
                <div class="content container-fluid">
                    <div class="page-header">
                        <div class="row align-items-center">
                            <div class="col">
                                <h3 class="page-title">View All Sub Category</h3>
                                <ul class="breadcrumb">
                                    <li class="breadcrumb-item " style="font-weight:700;">Category</li>
                                    <li class="breadcrumb-item ">  View Sub Category</li>
                                </ul>
                            </div>
                            <%                                    int total = 0;
                                for (addsubcategory pp : vasc) {
                                    if (users.getUserId() == pp.getAddsubcategorizer().getUserId()) {
                                        total++;
                                    }
                                }
                            %>
                            <span class="btn btn-info"><%=total%></span>
                            <%@include file="../component/message.jsp" %>
                        </div>
                    </div>



                    <div class="table-responsive">


                        <%                            Scanner sc = new Scanner(System.in);
                            int l = 0;
                            for (addsubcategory pp : vasc) {
                                if (users.getUserId() == pp.getAddsubcategorizer().getUserId()) {
                                    l++;
                                }
                            }

                            int forarray = 0;
                            int arraylen = 0;

                            for (addsubcategory alsc : vasc) {
                                int array[] = new int[l];
                                forarray++;
                                arraylen = array.length;
                            }

                            if (arraylen == 0) {

                        %>
                        <div class="d-flex justify-content-center align-items-center">

                            <p class="emptyparr">Empty Sub Category</p>

                        </div>

                        <%} else {%>
                        <table class="table">
                            <thead class="thead-dark">
                                <tr>
                                    <th scope="col-sm">Sr no.</th>
                                    <th scope="col-sm">Image</th>
                                    <th scope="col-sm">Title</th>
                                    <th scope="col-sm">Category</th>
                                    <th scope="col-sm">Brief Description</th>
                                    <th scope="col-sm">Full Description</th>
                                    <th scope="col-sm">Action</th>
                                    <th scope="col-sm">Edit</th>

                                </tr>
                            </thead>
                            <tbody>
                                <%                                    int a = 0;

                                    for (addsubcategory asc : vasc) {

                                        if (users.getUserId() == asc.getAddsubcategorizer().getUserId()) {
                                            a++;

                                %>
                                <tr>
                                    <th scope="row"><%=a%></th>
                            <form action="../deleteservlet" method="post">
                                <input style="border:none;" value="<%=asc.getSubcategoryid()%>" hidden name="subcategoryid" >
                                <input hidden name="place" value="viewsubcategory">
                                <input value="user" hidden name="page">
                                <td><img src="../images/gallery/SubCategoryImage/<%=asc.getImage()%>" style="max-height: 60px;border-radius:5px; "> </td>
                                <td><%=asc.getSubcategorytitle()%></td>
                                <td><%=asc.getAddcategoryinsub().getCategoryname()%></td>
                                <td> <%=asc.getBriefdescription()%></td>
                                <td class="onlysomeword"> <%=asc.getFulldescription()%></td>


                                <td><button class="btn btn-warning ">delete</button></td>  

                                <td><a href='editsubcategory.jsp?subcatid=<%=asc.getSubcategoryid()%>' class="btn btn-outline-success ">Edit</a></td>  

                            </form>

                            </tr>

                            <%}
                                }%>

                            </tbody>
                        </table>
                        <%}%>
                    </div>

                </div>
            </div>
        </div>





        <script>
            // Function to limit text to 100 words for each div with the "content" class
            function limitTextTo100Words() {
                const contentDivs = document.getElementsByClassName('onlysomeword');

                for (let div of contentDivs) {
                    const text = div.innerText || div.textContent;
                    // Split the text into words
                    const words = text.split(' ');

                    // Check if more than 100 words
                    if (words.length > 15) {
                        // Join the first 100 words and add '...'
                        const limitedText = words.slice(0, 15).join(' ') + '...';

                        // Set the limited text
                        div.innerText = limitedText;
                    }
                }
            }

            // Call the function to limit text for all divs with the "content" class
            limitTextTo100Words();
        </script>




        <script src="assets/js/jquery-3.6.0.min.js"></script>
        <script src="assets/js/popper.min.js"></script>
        <script src="assets/plugins/bootstrap/js/bootstrap.min.js"></script>
        <script src="assets/plugins/slimscroll/jquery.slimscroll.min.js"></script>
        <script src="assets/plugins/apexchart/apexcharts.min.js"></script>
        <script src="assets/plugins/apexchart/chart-data.js"></script>
        <script src="assets/js/script.js"></script>
    </body>

</html>
