

<%@page import="com.blog.dao.userdao"%>
<%@page import="com.blog.helper.FactoryProvider"%>
<%@page import="com.blog.entities.cart"%>
<%@page import="java.util.List"%>
<%@page import="com.blog.dao.cartdao"%>
<%@page import="com.blog.entities.register"%>
<%  register users = (register) session.getAttribute("current-user");

    if (users == null) {
        session.setAttribute("message", "You are not logged in yet");
        response.sendRedirect("../login.jsp");
        return;
    } else {
        userdao getstatus = new userdao(FactoryProvider.getfactory());
        List<register> allusersforstatues = getstatus.getusers();

        for (register alluserid : allusersforstatues) {
            register blockbystatus = getstatus.getuserbyid(alluserid.getUserId());
            if (users.getUserId() == blockbystatus.getUserId()) {
                if (blockbystatus.getAccountstatus().trim().equals("inactive")) {
                    session.setAttribute("accountStatus", "Your account is temporarly in active ");
                    session.setAttribute("tocontect", "Please contect to our executive");
                    response.sendRedirect("../inactiveUser.jsp");
                }
            }

        }
    }
%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>

        <title>VMS-EBook - Cart</title>
        <link href="https://maxcdn.bootstrapcdn.com/font-awesome/4.3.0/css/font-awesome.min.css" rel="stylesheet">
        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta name="format-detection" content="telephone=no">
        <meta name="apple-mobile-web-app-capable" content="yes">
        <meta name="author" content="">
        <meta name="keywords" content="">
        <meta name="description" content="">
        <link rel="shortcut icon" href="images/bmslogos.png" type="image/x-icon">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-4bw+/aepP/YC94hEpVNVgiZdgIC5+VKNBQNGCHeKRQN+PtmoHDEXuppvnDJzQIu9" crossorigin="anonymous">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-4bw+/aepP/YC94hEpVNVgiZdgIC5+VKNBQNGCHeKRQN+PtmoHDEXuppvnDJzQIu9" crossorigin="anonymous">
        <link rel="shortcut icon" href="images/bmslogos.png" type="image/x-icon">
        <link rel="stylesheet" type="text/css" href="css/normalize.css">
        <link rel="stylesheet" type="text/css" href="icomoon/icomoon.css">
        <link rel="stylesheet" type="text/css" href="css/vendor.css">
        <link rel="stylesheet" type="text/css" href="style.css">

        <style>
            .menu-toggle {
                white-space: nowrap !important;
            }
            body{
                margin-top:20px;
                background:#eee;
                overflow: auto !important;
            }
            h1, h2, h3 ,h4,h5,h6{
                margin:  0 !important;
                text-transform: none;
            }
            pre, blockquote, dl, figure, table, p, ul, ol, form {
                margin-bottom: 0px;
            }
            .btn.btn-white {
                background: none;

            }

            hr {
                margin-top: 20px;
                margin-bottom: 20px;

            }
            .small, small {
                font-size: 85%;
                line-height: normal !important;
            }

            p {
                margin: 0 0 10px;
            }
            h3 {
                font-size: 16px;
            }
            a.btn{
                background: blueviolet;
            }
            a.btn ,.btn-primary{
                text-transform: uppercase;
                font-size: 14px;
                font-weight: 100;
                padding: 6px !important;
                border-radius: 5px !important;
            }
            .btn{
                height: auto;
            }
            .btn-primary {
                background: green;
            }
            .text-navy {
                color: #1ab394;
            }
            .cart-product-imitation {
                text-align: center;
                padding-top: 30px !important;
                height: 80px;
                width: 80px;
                background-color: #f8f8f9;
            }
            .product-imitation.xl {
                padding: 120px 0 !important;
            }
            .product-desc {
                padding: 20px !important;
                position: relative;
            }
            .ecommerce .tag-list {
                padding: 0 !important;
            }
            .ecommerce .fa-star {
                color: #d1dade;
            }
            .ecommerce .fa-star.active {
                color: #f8ac59;
            }
            .ecommerce .note-editor {
                border: 1px solid #e7eaec;
            }
            table.shoping-cart-table {
                margin-bottom: 0 !important;
            }
            table.shoping-cart-table tr td {
                border: none;
                text-align: right;
            }
            table.shoping-cart-table tr td.desc,
            table.shoping-cart-table tr td:first-child {
                text-align: left;
            }
            table.shoping-cart-table tr td:last-child {
                width: 80px;
            }
            .ibox {
                clear: both;
                margin-bottom: 25px !important;
                margin-top: 0;
                padding: 0 !important;
            }
            .ibox.collapsed .ibox-content {
                display: none;
            }
            .ibox:after,
            .ibox:before {
                display: table;
            }
            .ibox-title {
                -moz-border-bottom-colors: none;
                -moz-border-left-colors: none;
                -moz-border-right-colors: none;
                -moz-border-top-colors: none;
                background-color: #ffffff;
                border-color: #e7eaec;
                border-image: none;
                border-style: solid solid none;
                border-width: 3px 0 0;
                color: inherit;
                margin-bottom: 0 !important;
                padding: 14px 15px 7px !important;
                min-height: 48px;
            }
            .ibox-content {
                background-color: #ffffff;
                color: inherit;
                padding: 15px 20px 20px 20px !important;
                border-color: #e7eaec;
                border-image: none;
                border-style: solid solid none;
                border-width: 1px 0;
            }
            .ibox-footer {
                color: inherit;
                border-top: 1px solid #e7eaec;
                font-size: 90%;
                background: #ffffff;
                padding: 10px 15px !important;
            }
            .price-hide{
                display: none;
                flex-direction: column;
            }
            .emptycart{
                font-size: 154px;
                font-family: fantasy;
                color: beige;
            }

            @media screen and (max-width:1409px){
                
                .emptycart{
                    font-size: 140px;
                }
            }
            @media screen and (max-width:1200px){
                
                .emptycart{
                    font-size: 100px;
                }
            }
            @media screen and (max-width:1000px){
                
                .emptycart{
                    font-size: 80px;
                }
            }
            @media screen and (max-width:517px){
                
                .emptycart{
                    font-size: 60px;
                }
            }
            @media screen and (max-width:408px){
                
                .emptycart{
                    font-size: 40px;
                }
            }
            @media screen and (max-width:197px){
                
                .emptycart{
                    font-size: 20px;
                }
            }
            @media screen and (max-width:439px){
                .price-hide{
                    display: flex;

                }
                .desc{
                    display: none;
                }
                tr{
                    flex-wrap: wrap;
                    display: flex;
                    justify-content: center;

                }
                td{
                    text-align:center !important;

                }
            }
            .modal {
                position: fixed;
                bottom: auto;
                right: 20px;
                max-width: 300px; /* Set a max width for the modal */
            }
            body{
                overflow: auto !important;
            }

            body ::-webkit-scrollbar{
                display: none !important;
            }
            .modal-backdrop {
                background: transparent;
                opacity: 0;
            }
        </style>
        <script>
            // Automatically show the message modal after the page loads if there is a message

            <%  String message = (String) session.getAttribute("message");%>
            window.onload = function () {
            <% if (message != null) { %>


                //                 Get the modal element
                var messageModalElement = document.getElementById('messageModal');

//                         Create the modal instance
                var messageModal = new bootstrap.Modal(messageModalElement);

                messageModal.show();

//                           Hide the modal when clicking anywhere in the window
                window.addEventListener('click', function (event) {
                    if (messageModalElement.contains(event.target) === false) {
                        messageModal.hide();
                    }
                });

//                      Automatically hide the modal after 5 seconds
                setTimeout(function () {
                    messageModal.hide();
                }, 500000);
            <% } %>
            };

            function generateSecurePassword() {
                const lower = 'abcdefghijklmnopqrstuvwxyz';
                const upper = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
                const digits = '0123456789';
                const allCharacters = lower + upper + digits;

                // Get the current date and time as a string
                const now = new Date();
                const timePart = now.toTimeString().replace(/:/g, '').slice(0, 6); // HHMMSS
                const datePart = now.toISOString().slice(0, 10).replace(/-/g, ''); // YYYYMMDD

                // Create a base string using the time and date
                const uniqueBase = datePart + timePart;

                // Generate random characters to fill the rest of the password
                let password = '';

                // Add random characters until we reach 16 characters
                while (password.length < 16 - uniqueBase.length) {
                    const randomIndex = Math.floor(Math.random() * allCharacters.length);
                    password += allCharacters[randomIndex];
                }

                // Combine the unique base and random characters
                password += uniqueBase;

                // Shuffle the password to mix everything together
                password = password.split('').sort(() => Math.random() - 0.5).join('');

                // Return the first 16 characters
                return password.slice(0, 16);

            }

// Example usage
            window.onload = function () {
                const password = generateSecurePassword();
                console.log(password);
                document.getElementById('orderid1').value = password;
                document.getElementById('orderid2').value = password;
            };
        </script>

    </head>
    <body>


        <div id="header-wrap">

            <div class="top-content">
                <div class="container-fluid">
                    <div class="row">
                        <div class="col-md-6">
                            <div class="social-links">
                                <ul>
                                    <li>
                                        <a href="#"><i class="icon icon-facebook"></i></a>
                                    </li>
                                    <li>
                                        <a href="#"><i class="icon icon-twitter"></i></a>
                                    </li>
                                    <li>
                                        <a href="https://www.youtube.com/@vmclip3.028"><i class="icon icon-youtube-play"></i></a>
                                    </li>
                                    <li>
                                        <a href="./../index.jsp"><i class="fa-solid fa-blog"></i></a>
                                    </li>
                                </ul>
                            </div><!--social-links-->
                        </div>
                        <%
                            cartdao cartdao = new cartdao(FactoryProvider.getfactory());
                            List<cart> allcartitem = cartdao.getcartitems();
                            int totalcartitem = 0;
                            for (cart crtitm : allcartitem) {
                                if (users != null) {
                                    if (users.getUserId() == crtitm.getBuyer().getUserId()) {
                                        totalcartitem++;
                                    }
                                }
                            }
                        %>
                        <div class="col-md-6">
                            <div class="right-element">
                                <a href="../admin/index.jsp" class="user-account for-buy"><i
                                        class="icon icon-user"></i><span>Account</span></a>
                                <a href="cart.jsp" class="cart for-buy"><i class="icon icon-clipboard"></i><span>Cart:(<%=totalcartitem%>)</span></a>

                                <div class="action-menu">

                                    <div class="search-bar">
                                        <a href="#" class="search-button search-toggle" data-selector="#header-wrap">
                                            <i class="icon icon-search"></i>
                                        </a>
                                        <form role="search" method="get" class="search-box">
                                            <input class="search-field text search-input" placeholder="Search"
                                                   type="search">
                                        </form>
                                    </div>
                                </div>

                            </div><!--top-right-->
                        </div>

                    </div>
                </div>
            </div><!--top-content-->
        </div>
        <header id="header" style="padding: 17px 0; min-width: -webkit-fill-available;z-index: 9; position:sticky; top:-0.02px;margin:0px 0px 5% 0px !important;">
            <div class="container-fluid">
                <div class="row">

                    <div class="col-md-2">
                        <div class="main-logo">
                            <a href="index.jsp"><h1 class="m-0 p-0" style="line-height: 1;">My Cart</h1></a>
                        </div>

                    </div>

                    <div class="col-md-10">

                        <nav id="navbar">
                            <div class="main-menu stellarnav">
                                <ul class="menu-list">
                                    <li class="menu-item active"><a href="#home">Home</a></li>                                     
                                </ul>

                                <div class="hamburger">
                                    <span class="bar"></span>
                                    <span class="bar"></span>
                                    <span class="bar"></span>
                                </div>

                            </div>
                        </nav>

                    </div>

                </div>
            </div>
        </header>


        <div class="container" style="margin: auto !important;">
            <div class="wrapper wrapper-content animated fadeInRight">
                <div class="row">
                    <div class="col-md-9">
                        <div class="ibox">
                            <div class="ibox-title">
                                <span class="pull-right">(<strong><%=totalcartitem%></strong>) items</span>
                                <h5>Items in your cart</h5>
                            </div>
                            <%
                                if (totalcartitem <= 0) {
                            %>
                            <div class="ibox-content">
                                <div class="table-responsive">
                                    <table class="table shoping-cart-table " >
                                        <h1 class="d-flex justify-content-center emptycart">Cart Is Empty</h1>
                                    </table>
                                </div>
                            </div>
                            <%}
                                float totaldiscountprice = 0;
                                int totalprice = 0;
                                float totalcartvalue = 0;
                                for (cart crtitm : allcartitem) {
                                    if (users != null) {
                                        if (users.getUserId() == crtitm.getBuyer().getUserId()) {
                                            float finalPrice = Float.parseFloat(String.format("%.2f", Float.parseFloat(crtitm.getBookincart().getPrice()) - (Float.parseFloat(crtitm.getBookincart().getPrice()) * Float.parseFloat(crtitm.getBookincart().getDiscount()) / 100)));
                                            float discount = Float.parseFloat(String.format("%.2f", (Float.parseFloat(crtitm.getBookincart().getPrice()) * Float.parseFloat(crtitm.getBookincart().getDiscount()) / 100)));

                                            totaldiscountprice += discount;
                                            totalcartvalue += finalPrice;
                                            totalprice += Integer.parseInt(crtitm.getBookincart().getPrice());


                            %>
                            <div class="ibox-content">
                                <div class="table-responsive">
                                    <table class="table shoping-cart-table">
                                        <tbody>
                                            <tr>
                                                <td width="90">
                                                    <div class="cart-product-imitation" style="padding-top: 0px !important;">
                                                        <img  src="../images/gallery/bookimage/<%=crtitm.getBookincart().getImage()%>">
                                                    </div>
                                                </td>
                                                <td class="price-hide">
                                                    <h3>
                                                        <a href="bookdetail.jsp?bookid=<%=crtitm.getBookincart().getEbookid()%>" class="text-navy" style="word-wrap: break-word;">
                                                            <%=crtitm.getBookincart().getEbookName()%>
                                                        </a>
                                                    </h3>
                                                    <span>  ₹<%=finalPrice%>

                                                        <s class="small text-muted">₹<%=crtitm.getBookincart().getPrice()%></s><sup style="color: green;" ><%=crtitm.getBookincart().getDiscount()%>%</sup>
                                                    </span>
                                                    <form action="../cartservlet" method="post">
                                                        <input hidden name="action" value="delete">
                                                        <input hidden name="cartbookid" value="<%=crtitm.getCartid()%>">
                                                        <% if (Integer.parseInt(crtitm.getBookincart().getQuantity()) <= 0) {%>
                                                        <dt style="color:red;">Out Of Stock</dt>
                                                        <%}%>
                                                        <button type="submit" class="text-muted h-auto" style="background: transparent;font-size:14px;margin: 0px;padding: 0px;font-weight: 500;text-transform: none;"><i class="fa fa-trash"></i> Remove item</button>
                                                    </form>
                                                </td>
                                                <td class="desc">
                                                    <h3>
                                                        <a href="bookdetail.jsp?bookid=<%=crtitm.getBookincart().getEbookid()%>" class="text-navy">
                                                            <%=crtitm.getBookincart().getEbookName()%>
                                                        </a>
                                                    </h3>
                                                    <p class="small">
                                                        <%=crtitm.getBookincart().getAbout_Book()%>

                                                    </p>
                                                    <dl class="small m-b-none">
                                                        <dt>Writer Name</dt>
                                                        <dd><%=crtitm.getBookincart().getWriter()%></dd>
                                                    </dl>

                                                    <div class="m-t-sm">
                                                        <form action="../cartservlet" method="post">
                                                            <input hidden name="action" value="delete">
                                                            <input hidden name="cartbookid" value="<%=crtitm.getCartid()%>">
                                                            <% if (Integer.parseInt(crtitm.getBookincart().getQuantity()) <= 0) {%>
                                                            <dt style="color:red;">Out Of Stock</dt>
                                                            <%}%>
                                                            <button type="submit" class="text-muted h-auto" style="background: transparent;font-size:14px;margin: 0px;padding: 0px;font-weight: 500;text-transform: none;"><i class="fa fa-trash"></i> Remove item</button>
                                                        </form>
                                                    </div>
                                                </td>

                                                <td class="desc">
                                                    <%=finalPrice%>

                                                    <s class="small text-muted">₹<%=crtitm.getBookincart().getPrice()%></s><sup style="color: green;" ><%=crtitm.getBookincart().getDiscount()%>%</sup>
                                                </td>

                                            </tr>
                                        </tbody>
                                    </table>
                                </div>

                            </div>


                            <%}
                                    }
                                }%>

                            <%
//                                out of stock checkout button

                                boolean isAnyBookOutOfStock = false;
                                for (cart crtitm : allcartitem) {
                                    if (users != null) {
                                        if (users.getUserId() == crtitm.getBuyer().getUserId()) {
                                            if (Integer.parseInt(crtitm.getBookincart().getQuantity()) <= 0) {
                                                isAnyBookOutOfStock = true;
                                                break; // No need to check further if one is out of stock
                                            }
                                        }
                                    }
                                }
                            %>
                            <div class="ibox-content">
                                <form action="payment.jsp" method="post"> 
                                    <input hidden  name="bookprice" value="<%=totalprice%>">
                                    <input hidden name="discountprice" value="<%=totaldiscountprice%>">
                                    <input hidden name="pasdadasdbajdsadkbc" value="<%=Float.parseFloat(String.format("%.2f", totalcartvalue))%>">
                                    <input hidden name="ljksdlasdjlaksdjalskd" value="<%=users.getUserId()%>">
                                    <input hidden name="adsasdasdmalsdk" id="orderid1">
                                    <% if (isAnyBookOutOfStock) { %> 
                                    <button class="btn btn-primary pull-right cheakoutButton" style="opacity: 0.3; background: #ff6666;" onclick="outofstock()" type="button"><i class="fa fa fa-shopping-cart"></i> Checkout</button>
                                    <% } else {%>
                                    <button class="btn btn-primary pull-right cheakoutButton"><i class="fa fa fa-shopping-cart"></i> Checkout</button>
                                    <%}%>
                                </form>
                                <a href="index.jsp" class="btn btn-white"><i class="fa fa-arrow-left"></i> Continue shopping</a>

                            </div>
                        </div>

                    </div>
                    <div class="col-md-3">
                        <div class="ibox">
                            <div class="ibox-title">
                                <h5>Cart Summary</h5>
                            </div>
                            <div class="ibox-content">
                                <span>
                                    Total
                                </span>
                                <h2 class="font-bold">
                                    ₹<%=Float.parseFloat(String.format("%.2f", totalcartvalue))%>
                                </h2>

                                <hr>
                                <span class="text-muted small">
                                    *For United States, France and Germany applicable sales tax will be applied
                                </span>
                                <div class="m-t-sm">
                                    <div class="btn-group">
                                        <form action="payment.jsp" method="post"> 
                                            <input hidden  name="bookprice" value="<%=totalprice%>">
                                            <input hidden name="discountprice" value="<%=totaldiscountprice%>">
                                            <input hidden name="adsasdasdmalsdk" id="orderid2">
                                            <input hidden name="pasdadasdbajdsadkbc" value="<%=Float.parseFloat(String.format("%.2f", totalcartvalue))%>">
                                            <input hidden name="ljksdlasdjlaksdjalskd" value="<%=users.getUserId()%>">
                                            <% if (isAnyBookOutOfStock) { %> 
                                            <button class="btn btn-primary pull-right cheakoutButton" style="opacity: 0.3;background: #ff6666;" onclick="outofstock()" type="button"><i class="fa fa fa-shopping-cart"></i> Checkout</button>
                                            <%} else {%>
                                            <button class="btn btn-primary pull-right cheakoutButton"><i class="fa fa fa-shopping-cart"></i> Checkout</button>
                                            <%}%>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="ibox">
                            <div class="ibox-title">
                                <h5>Support</h5>
                            </div>
                            <div class="ibox-content text-center">
                                <h3><i class="fa fa-phone"></i> +43 100 783 001</h3>
                                <span class="small">
                                    Please contact with us if you have any questions. We are avalible 24h.
                                </span>
                            </div>
                        </div>

                        <div class="ibox">
                            <div class="ibox-content">

                                <p class="font-bold">
                                    Other products you may be interested
                                </p>
                                <hr>
                                <div>
                                    <a href="#" class="product-name"> Product 1</a>
                                    <div class="small m-t-xs">
                                        Many desktop publishing packages and web page editors now.
                                    </div>
                                    <div class="m-t text-righ">

                                        <a href="#" class="btn btn-xs btn-outline btn-primary">Info <i class="fa fa-long-arrow-right"></i> </a>
                                    </div>
                                </div>
                                <hr>
                                <div>
                                    <a href="#" class="product-name"> Product 2</a>
                                    <div class="small m-t-xs">
                                        Many desktop publishing packages and web page editors now.
                                    </div>
                                    <div class="m-t text-righ">

                                        <a href="#" class="btn btn-xs btn-outline btn-primary">Info <i class="fa fa-long-arrow-right"></i> </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <% if (message != null) {%>
        <div class="modal fade" style="height: auto;bottom:3%; top:auto;left:auto;" id="messageModal" tabindex="-1" aria-labelledby="messageModalLabel" aria-hidden="true">
            <div class="modal-dialog">

                <div class="modal-content" style="background:#ffa5a561;">
                    <div class="modal-header">
                        <h5 class="modal-title" id="messageModalLabel">Message</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body" style="color: red;">
                        <%= message%>
                        <% if (users == null) { %>
                        <div class="row d-flex justify-content-around mb-1">
                            <a href="../login.jsp" class="btn btn-primary btn-sm col-sm-5">Login</a>
                            <a href="../registration.jsp" class="btn btn-primary btn-sm col-sm-5">Register</a>
                        </div>
                        <%}%>
                    </div>

                </div>
            </div>
        </div>
        <%    session.removeAttribute("message");
            }%>

        <script>
            function outofstock() {
                Swal.fire({
                    icon: 'warning',
                    title: 'Out of Stock',
                    text: 'Unfortunately, one or more items in your cart are currently out of stock. Please remove the unavailable items or check back later!',
                    confirmButtonText: 'OK',
                    backdrop: true,
                    toast: false,
                    timer: 5000 // Optional: auto close after 5 seconds
                });
            }

// Call the function when needed
            outofstock();
        </script>

        <script src="js/jquery-1.11.0.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.bundle.min.js" integrity="sha384-HwwvtgBNo3bZJJLYd8oVXjrBZt8cqVSpeBNS5n7C8IVInixGAoxmnlMuBnhbgrkm"
        crossorigin="anonymous"></script>
        <script src="js/plugins.js"></script>
        <script src="js/script.js"></script>

    </body>

</html>
