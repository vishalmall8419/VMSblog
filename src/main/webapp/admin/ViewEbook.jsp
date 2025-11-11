<%-- 
    Document   : viewblog
    Created on : Sep 16, 2024, 10:42:13 AM
    Author     : vmall
--%>


<%@page import="com.blog.entities.addbook"%>
<%@page import="com.blog.dao.bookdao"%>
<%@page import="java.util.Scanner"%>
<%@page import="com.blog.helper.FactoryProvider"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=0">
        <title>VMSBLOG Admin - E-Book</title>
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
            a{
                text-transform:capitalize;
            }
            a:hover{
                text-decoration: underline;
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
                var element = document.getElementById('toggleElement6c');
                element.classList.toggle('active');
            };
        </script> 
    </head>
    <body>


        <%
            bookdao bookda = new bookdao(FactoryProvider.getfactory());
            List<addbook> allbook = bookda.getallbook();

        %>

        <div class="main-wrapper">

            <%@include file="sidebar.jsp" %>
            <div class="page-wrapper " style="overflow-x: scroll;">
                <div class="content container-fluid">
                    <div class="page-header">
                        <div class="row align-items-center">
                            <div class="col">
                                <h3 class="page-title">View Ebook</h3>
                                <ul class="breadcrumb">
                                    <li class="breadcrumb-item " style="font-weight:700;">Ecommerce</li>
                                    <li class="breadcrumb-item active"> View Ebook </li>
                                </ul>
                            </div>
                            <%
                                int total = 0;
                                for (addbook pp : allbook) {
                                    total++;
                                }
                            %>
                            <span class="btn btn-info"><%=total%></span>
                            <%@include file="../component/message.jsp" %>
                        </div>
                    </div>

                    <div class="row flex-row-reverse" style="margin-right:5%;margin-bottom: 2%;">
                        <form action="ViewEbook.jsp" " method="get" class="row row-cols-lg-auto g-3 align-items-center mt-1">
                            <div class="col-12 d-flex flex-row form-control">
                                <button type="submit" style="border:none;background: transparent;display: flex;"><span class="material-symbols-outlined">search</span></button>
                                <input type="text" id="search" name="search" placeholder="Search" value="<%if (search != null) {
                                        out.print(search);
                                    }%>">
                            </div>
                        </form>
                    </div>

                    <div class="table-responsive">


                        <%                            Scanner sc = new Scanner(System.in);
                            int l = 0;
                            for (addbook pp : allbook) {
                                l++;
                            }

                            int forarray = 0;
                            int arraylen = 0;

                            for (addbook albook : allbook) {
                                int array[] = new int[l];
                                forarray++;
                                arraylen = array.length;
                            }

                            if (arraylen == 0) {

                        %>
                        <div class="d-flex justify-content-center align-items-center">

                            <p class="emptyparr">Empty E Book</p>

                        </div>

                        <%} else {%>
                        <table class="table">
                            <thead class="thead-dark">
                                <tr>
                                    <th scope="col-sm">SrNo.</th>
                                    <th scope="col-sm">Image</th>
                                    <th scope="col-sm">E_book_Name </th>
                                    <th scope="col-sm">Writer </th>
                                    <th scope="col-sm">No._of_Pages</th>
                                    <th scope="col-sm">Price </th>
                                    <th scope="col-sm">Discount </th>
                                    <th scope="col-sm">Category </th>
                                    <th scope="col-sm">Language </th>
                                    <th scope="col-sm">Publisher </th>
                                    <th scope="col-sm">Quantity </th>
                                    <th scope="col-sm">Page_Quality </th>
                                    <th scope="col-sm">About_Book</th>
                                    <th scope="col-sm">coments</th>
                                    <th scope="col-sm">Rating</th>
                                    <th scope="col-sm">Action</th>
                                    <th scope="col-sm">Edit/Detail</th>

                                </tr>
                            </thead>
                            <tbody>
                                <%                                    int a = 0;

                                    for (addbook books : allbook) {

                                        a++;
                                        if (search != null) {
                                            if (books.getAbout_Book().toLowerCase().contains(search.toLowerCase()) || books.getEbookName().toLowerCase().contains(search.toLowerCase()) || books.getEbookcategory().getCatname().toLowerCase().contains(search.toLowerCase()) || books.getLanguage().toLowerCase().contains(search.toLowerCase()) || books.getPublisher().toLowerCase().contains(search.toLowerCase()) || books.getPrice().toLowerCase().contains(search.toLowerCase()) || books.getWriter().toLowerCase().contains(search.toLowerCase())) {
                                %>
                                <tr>
                                    <th scope="row"><%=a%></th>
                            <form action="../deleteservlet" method="post">
                                <input value="viewebook" hidden name="place">
                                <input value="admin" hidden name="page">

                                <input value="<%=books.getEbookid()%>" name="bookid" hidden>
                                <td><img src="../images/gallery/bookimage/<%=books.getImage()%>" style="max-height:100px;"></td>
                                <td><%=books.getEbookName()%></td>
                                <td><%=books.getWriter()%></td>
                                <td><%=books.getNo_of_Pages()%></td>
                                <td><%=books.getPrice()%></td>
                                <td><%=books.getDiscount()%></td>
                                <td><%=books.getEbookcategory().getCatname()%></td>
                                <td><%=books.getLanguage()%></td>
                                <td><%=books.getPublisher()%></td>
                                <td><%=books.getQuantity()%></td>
                                <td><%=books.getPage_Quality()%></td>
                                <td class="onlysomeword"><%=books.getAbout_Book()%></td>
                                <td>review</td>
                                <td>rating</td>
                                <td><button type="submit" class="btn btn-warning ">delete</button></td>  
                                <td><a href="editbook.jsp?bookid=<%=books.getEbookid()%>" class="btn btn-outline-success">Edit</a></td> 
                            </form>
                            </tr>

                            <%
                                }
                            } else {%>
                            <tr>
                                <th scope="row"><%=a%></th>
                            <form action="../deleteservlet" method="post">
                                <input value="viewebook" hidden name="place">
                                <input value="admin" hidden name="page">

                                <input value="<%=books.getEbookid()%>" name="bookid" hidden>
                                <td><img src="../images/gallery/bookimage/<%=books.getImage()%>" style="max-height:100px;"></td>
                                <td><%=books.getEbookName()%></td>
                                <td><%=books.getWriter()%></td>
                                <td><%=books.getNo_of_Pages()%></td>
                                <td><%=books.getPrice()%></td>
                                <td><%=books.getDiscount()%></td>
                                <td><%=books.getEbookcategory().getCatname()%></td>
                                <td><%=books.getLanguage()%></td>
                                <td><%=books.getPublisher()%></td>
                                <td><%=books.getQuantity()%></td>
                                <td><%=books.getPage_Quality()%></td>
                                <td class="onlysomeword"><%=books.getAbout_Book()%></td>
                                <td>review</td>
                                <td>rating</td>
                                <td><button type="submit" class="btn btn-warning ">delete</button></td>  
                                <td><a href="editbook.jsp?bookid=<%=books.getEbookid()%>" class="btn btn-outline-success">Edit</a></td> 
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
                        const limitedText = words.slice(0, 15).join(' ') + `......`;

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
