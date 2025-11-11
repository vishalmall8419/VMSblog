<%-- 
    Document   : bookdetail
    Created on : Sep 24, 2024, 10:09:51 PM
    Author     : vmall
--%>

<%@page import="com.blog.entities.reviewreply"%>
<%@page import="com.blog.dao.reviewreplydao"%>
<%@page import="com.blog.entities.bookrateandreview"%>
<%@page import="com.blog.dao.rateandreviewdao"%>
<%@page import="com.blog.entities.addbook"%>
<%@page import="com.blog.dao.bookdao"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>

        <title>VMS EBook : Detail</title>
        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta name="format-detection" content="telephone=no">
        <meta name="apple-mobile-web-app-capable" content="yes">
        <meta name="author" content="">
        <meta name="keywords" content="">
        <meta name="description" content="">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <!-- Font Awesome -->
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css?family=Roboto:300,400,500,700&display=swap" rel="stylesheet"  />
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Lilita+One&display=swap" rel="stylesheet">
        <!-- MDB -->
        <link href="https://cdnjs.cloudflare.com/ajax/libs/mdb-ui-kit/8.0.0/mdb.min.css" rel="stylesheet"/>
        <link rel="stylesheet" type="text/css" href="css/normalize.css">
        <link rel="stylesheet" type="text/css" href="icomoon/icomoon.css">
        <link rel="stylesheet" type="text/css" href="css/vendor.css">
        <link rel="stylesheet" type="text/css" href="style.css">
        <style>
            *::first-letter{
                text-transform: capitalize;
            }
            .menu-toggle {
                white-space: nowrap !important;
            }
            .icon-hover:hover {
                border-color: #3b71ca !important;
                background-color: white !important;
                color: #3b71ca !important;
            }

            .icon-hover:hover i {
                color: #3b71ca !important;
            }

            .progress-bar {
                font-weight: bold;
                color: white;
            }
            .bg-five {
                background-color: #28a745;
            }  /* Green */
            .bg-four {
                background-color: #17a2b8;
            }   /* Teal */
            .bg-three {
                background-color: #ffc107;
            }  /* Yellow */
            .bg-two {
                background-color: #dc3545;
            }    /* Red */
            .bg-one {
                background-color: #6c757d;
            }    /* Gray */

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
            .horigent{
                position: relative;
                top: -9px;
                left: -2px;
                width: 20px;
                height: 20px;
                border: 2px solid #ccc;
                border-top: 0px;
                border-right: 0px;
                border-radius: 0px;
                border-bottom-left-radius: 55.6%;
            }
            <%      String books = request.getParameter("bookid");
                if (books != null) {
                    int bookidcss = Integer.parseInt(books);
                    bookdao bookdaocss = new bookdao(FactoryProvider.getfactory());
                    addbook bookbyidcss = bookdaocss.getbookbyid(bookidcss);
            %>
            <%if (Integer.parseInt(bookbyidcss.getQuantity()) <= 0) {%>
            .cartbtn:hover{
                background: red !important;
            }
            <%} else {%>
            .cartbtn:hover{
                background: green !important;
            }
            <%}
                }
            %>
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
            <% }%>
            };
            //random order id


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

                // Calculate how many random characters are needed
                const remainingLength = 16 - uniqueBase.length;

                // Add random characters until we reach the required length
                for (let i = 0; i < remainingLength; i++) {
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
            function generatepassword() {

                const password = generateSecurePassword();
                document.getElementById('orderid1').value = password;

            }
            ;

        </script>
    </head>
    <body>

        <%@include file="components/navbar.jsp"%>
        <!-- content -->
        <%            int bookid = 0;
            if (books != null) {
                bookid = Integer.parseInt(books);
                bookdao bookdao = new bookdao(FactoryProvider.getfactory());
                addbook bookbyid = bookdao.getbookbyid(bookid);
                float finalPrice = Float.parseFloat(String.format("%.2f", Float.parseFloat(bookbyid.getPrice()) - (Float.parseFloat(bookbyid.getPrice()) * Float.parseFloat(bookbyid.getDiscount()) / 100)));
                float discountprice = Float.parseFloat(String.format("%.2f", (Float.parseFloat(bookbyid.getPrice()) * Float.parseFloat(bookbyid.getDiscount()) / 100)));
        %>



        <!--rating division-->
        <%
            rateandreviewdao randrdao = new rateandreviewdao(FactoryProvider.getfactory());
            List<bookrateandreview> allrateandreview = randrdao.getrateandreview();
            int totalrating = 0;
        %>

        <%
            int onestar = 0;
            int twostar = 0;
            int threestar = 0;
            int fourstar = 0;
            int fivestar = 0;
            totalrating = 0;
            int onestarpercent = 0;
            int twostarpercent = 0;
            int threestarpercent = 0;
            int fourstarpercent = 0;
            int fivestarpercent = 0;

            for (bookrateandreview breakingrate : allrateandreview) {
                if (breakingrate.getBookrateandreview().getEbookid() == bookid) {
                    totalrating++;

                    if (breakingrate.getRate() == 5) {
                        fivestar++;
                    } else if (breakingrate.getRate() == 4) {
                        fourstar++;
                    } else if (breakingrate.getRate() == 3) {
                        threestar++;
                    } else if (breakingrate.getRate() == 2) {
                        twostar++;
                    } else if (breakingrate.getRate() == 1) {
                        onestar++;
                    }
                }
            }

            double averageRating = 0;
            if (totalrating > 0) {
                onestarpercent = (onestar * 100) / totalrating;
                twostarpercent = (twostar * 100) / totalrating;
                threestarpercent = (threestar * 100) / totalrating;
                fourstarpercent = (fourstar * 100) / totalrating;
                fivestarpercent = (fivestar * 100) / totalrating;

                averageRating = (double) ((fivestar * 5) + (fourstar * 4) + (threestar * 3) + (twostar * 2) + onestar) / totalrating;
            }

            int fullStars = (int) averageRating;
            double fractionalStar = averageRating - fullStars;
        %>

        <section class="py-5">
            <div class="container">
                <div class="row gx-5">
                    <aside class="col-lg-6">
                        <div class="border rounded-4 mb-3 d-flex justify-content-center" style="width: fit-content;">
                            <a data-fslightbox="mygalley" class="rounded-4" target="_blank" data-type="image" href="../images/gallery/bookimage/<%=bookbyid.getImage()%>">
                                <img style="max-width: 100%; max-height: 100vh; margin: auto;" class="rounded-4 fit" src="../images/gallery/bookimage/<%=bookbyid.getImage()%>" />
                            </a>
                        </div>
                        <div class="d-flex justify-content-center mb-3">
                            <a data-fslightbox="mygalley" class="border mx-1 rounded-2" target="_blank" data-type="image" href="../images/gallery/bookimage/<%=bookbyid.getImage()%>" class="item-thumb">
                                <img width="60" height="60" class="rounded-2" src="../images/gallery/bookimage/<%=bookbyid.getImage()%>" />
                            </a>
                        </div>
                        <!-- thumbs-wrap.// -->
                        <!-- gallery-wrap .end// -->
                    </aside>
                    <main class="col-lg-6">
                        <div class="ps-lg-3">
                            <h4 class="title text-dark" style="text-transform: capitalize; ">
                                <%=bookbyid.getEbookName()%>
                            </h4>


                        


                            <div class="d-flex flex-row my-3">
                                <div class="text-warning mb-1 me-2">
                                 

                                    <%
                                        for (int i = 0; i < fullStars; i++) {
                                            out.print("<i class='fa fa-solid fa-star'></i>");
                                        }
                                        if (fractionalStar >= 0.1) {
                                            out.print("<i class='fa fa-solid fa-star-half-stroke'></i>");
                                        }
                                        for (int i = fullStars + (fractionalStar >= 0.1 ? 1 : 0); i < 5; i++) {
                                            out.print("<i class='fa fa-regular fa-star'></i>");
                                        }
                                    %>
                                    (<%= String.format("%.1f", averageRating)%>)

                                 
                                </div>

                              

                                <span class="text-muted"><i class="fas fa-shopping-basket fa-sm mx-1"></i><%=bookbyid.getQuantity()%> orders</span>
                                <%if (Integer.parseInt(bookbyid.getQuantity()) <= 0) {%>
                                <span class="text-danger ms-2">Out of stock</span>
                                <%} else {%>
                                <span class="text-success ms-2">In stock</span>
                                <%}%>
                            </div>

                            <div class="mb-3">
                                <span class="h5" style="color: green;"><span style="font-size:18px;">₹<%=finalPrice%> </span> <s style="color: gray;">₹<%=bookbyid.getPrice()%></s><sup><%=bookbyid.getDiscount()%>% Off</sup></span>
                                <span class="text-muted">/per book</span>
                            </div>

                            <p class="onlysomeword">
                                <%=bookbyid.getAbout_Book()%>
                            </p>

                            <div class="row">
                                <dt class="col-3">Language:</dt>
                                <dd class="col-9"><%=bookbyid.getLanguage()%></dd>

                                <dt class="col-3">Writer</dt>
                                <dd class="col-9"><%=bookbyid.getWriter()%></dd>

                                <dt class="col-3">Publisher</dt>
                                <dd class="col-9"><%=bookbyid.getPublisher()%></dd>

                            </div>

                            <hr />

                            <div class="d-flex ">
                                <form action="payment.jsp" method="post" style="display: inline-flex;margin: 0px 6px; "> 
                                    <input hidden  name="pasdadasdbajdsadkbc" value="<%=finalPrice%>">
                                    <input hidden  name="bookprice" value="<%=bookbyid.getPrice()%>">
                                    <input hidden  name="bookidbybook" value="<%=bookbyid.getEbookid()%>">
                                    <input hidden  name="buybutton" value="buybutton">
                                    <% if (users != null) {%>
                                    <input hidden name="ljksdlasdjlaksdjalskd" value="<%=users.getUserId()%>">
                                    <%} else {%>
                                    <input hidden name="ljksdlasdjlaksdjalskd" value="0">
                                    <%}%>
                                    <input hidden name="discountprice" value="<%=discountprice%>">
                                    <input hidden name="adsasdasdmalsdk" id="orderid1">
                                    <button <%if (Integer.parseInt(bookbyid.getQuantity()) <= 0) {%>type="button"<%} else {%>type="submit"<%}%> class=" add-to-cart btn h-auto cartbtn btn-warning shadow-0" style="border-radius: 0;padding: 0.75em 1.5em;font-size: 15px;line-height: normal;color: #fff; margin: 15px 0px 0px 0px;font-weight: bold;" <%if (Integer.parseInt(bookbyid.getQuantity()) <= 0) {%>onclick="outofstock()"<%} else {%>onmouseover="generatepassword()"<%}%>> Buy now </button>
                                </form>

                                <form action="../cartservlet" method="post" style="display: inline-flex;margin: 0px 6px; ">
                                    <input hidden value="<%=bookbyid.getEbookid()%>" name="bookid">
                                    <input hidden name="action" value="add">
                                    <input hidden name="addformdetail" value="addformdetail">
                                    <% if (users != null) {%>
                                    <input hidden value="<%=users.getUserId()%>" name="buyer">
                                    <%} else {%>
                                    <input hidden value="0" name="buyer">
                                    <%}%>
                                    <button <%if (Integer.parseInt(bookbyid.getQuantity()) <= 0) {%>type="button"<%} else {%>type="submit"<%}%>  class="add-to-cart cartbtn btn btn-primary shadow-0 h-auto" style=" border-radius: 0;padding: 0.75em 1.5em;font-size: 15px;line-height: normal;color: #fff; margin: 15px 0px 0px 0px;font-weight: bold; background: var(--accent-color);" data-product-tile="add-to-cart" <%if (Integer.parseInt(bookbyid.getQuantity()) <= 0) {%>onclick="outofstock()"<%}%>><i class="me-1 fa fa-shopping-basket"></i>Add to Cart</button>
                                </form>
                                <a href="#" class="btn btn-light border border-secondary py-2 icon-hover px-3"> <i class="me-1 fa fa-heart fa-lg"></i> Save </a>
                            </div>
                        </div>
                    </main>
                </div>
            </div>
        </section>
        <!-- content -->

        <section class="bg-light border-top py-4">
            <div class="container">
                <div class="row gx-4">
                    <div class="col-lg-8 mb-4">
                        <div class="border rounded-2 px-3 py-2 bg-white">
                            <!-- Pills navs -->
                            <ul class="nav nav-pills nav-justified mb-3" id="ex1" role="tablist">
                                <li class="nav-item d-flex" role="presentation">
                                    <a class="nav-link d-flex align-items-center justify-content-center w-100 active" id="ex1-tab-1" data-mdb-toggle="pill" href="#ex1-pills-1" role="tab" aria-controls="ex1-pills-1" aria-selected="true">Specification</a>
                                </li>
                            </ul>
                            <!-- Pills navs -->

                            <!-- Pills content -->
                            <div class="tab-content" id="ex1-content">
                                <div class="tab-pane fade show active" id="ex1-pills-1" role="tabpanel" aria-labelledby="ex1-tab-1">
                                    <p>
                                        <%=bookbyid.getAbout_Book()%>
                                    </p>

                                    <div class="row">
                                        <dt class="col-3">Language:</dt>
                                        <dd class="col-9"><%=bookbyid.getLanguage()%></dd>

                                        <dt class="col-3">Writer</dt>
                                        <dd class="col-9"><a href="../allblogs.jsp?search=<%=bookbyid.getWriter()%>"><%=bookbyid.getWriter()%></a></dd>

                                        <dt class="col-3">Publisher</dt>
                                        <dd class="col-9"><%=bookbyid.getPublisher()%></dd>

                                        <dt class="col-3">No of pages</dt>
                                        <dd class="col-9"><%=bookbyid.getNo_of_Pages()%> Pages</dd>

                                        <dt class="col-3">Page Quality</dt>
                                        <dd class="col-9"><%=bookbyid.getPage_Quality()%></dd>

                                        <dt class="col-3">Seller Name</dt>
                                        <dd class="col-9"><a href="sellerdetail.jsp?sellerid=<%=bookbyid.getSeller().getUserId()%>"><%=bookbyid.getSeller().getUsername()%></a></dd>

                                    </div>


                                </div>
                            </div>
                            <!-- Pills content -->

                        </div>
                    </div>

                    <div class="col-lg-4">
                        <div class="px-0 border rounded-2 shadow-0">
                            <div class="card">
                                <div class="card-body">
                                    <h5 class="card-title">Similar items</h5>
                                    <div class="d-flex mb-3">
                                        <a href="#" class="me-3">
                                            <img src="https://mdbcdn.b-cdn.net/img/bootstrap-ecommerce/items/8.webp" style="min-width: 96px; height: 96px;" class="img-md img-thumbnail" />
                                        </a>
                                        <div class="info">
                                            <a href="#" class="nav-link mb-1">
                                                Rucksack Backpack Large <br />
                                                Line Mounts
                                            </a>
                                            <strong class="text-dark"> $38.90</strong>
                                        </div>
                                    </div>

                                    <div class="d-flex mb-3">
                                        <a href="#" class="me-3">
                                            <img src="https://mdbcdn.b-cdn.net/img/bootstrap-ecommerce/items/9.webp" style="min-width: 96px; height: 96px;" class="img-md img-thumbnail" />
                                        </a>
                                        <div class="info">
                                            <a href="#" class="nav-link mb-1">
                                                Summer New Men's Denim <br />
                                                Jeans Shorts
                                            </a>
                                            <strong class="text-dark"> $29.50</strong>
                                        </div>
                                    </div>

                                    <div class="d-flex mb-3">
                                        <a href="#" class="me-3">
                                            <img src="https://mdbcdn.b-cdn.net/img/bootstrap-ecommerce/items/10.webp" style="min-width: 96px; height: 96px;" class="img-md img-thumbnail" />
                                        </a>
                                        <div class="info">
                                            <a href="#" class="nav-link mb-1"> T-shirts with multiple colors, for men and lady </a>
                                            <strong class="text-dark"> $120.00</strong>
                                        </div>
                                    </div>

                                    <div class="d-flex">
                                        <a href="#" class="me-3">
                                            <img src="https://mdbcdn.b-cdn.net/img/bootstrap-ecommerce/items/11.webp" style="min-width: 96px; height: 96px;" class="img-md img-thumbnail" />
                                        </a>
                                        <div class="info">
                                            <a href="#" class="nav-link mb-1"> Blazer Suit Dress Jacket for Men, Blue color </a>
                                            <strong class="text-dark"> $339.90</strong>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!--rating section-->


            <div class="container my-5" style="max-width: 1000px; background-color: #f8f9fa; padding: 20px; margin: 30px auto;">
                <h2 class="text-center" style="color: #333; font-size: 2em;">Rattings & Reviews</h2>

                <div class="d-flex justify-content-center mb-4" style="flex-wrap: wrap;">






                    <div class="average-rating" style="text-align: center; flex: 1; height: 200px; margin: 10px;">
                        <div style="width: 100%; padding: 15px; border: 1px solid #ccc; border-radius: 8px; background-color: #dfd3d312; height: 100%;">
                            <h4 style="color: #555;">Average Rating: <br>
                                <span class="text-warning" style="font-size: 1.5em;">
                                    <%
                                        for (int i = 0; i < fullStars; i++) {
                                            out.print("<i class='fa fa-solid fa-star'></i>");
                                        }
                                        if (fractionalStar >= 0.1) {
                                            out.print("<i class='fa fa-solid fa-star-half-stroke'></i>");
                                        }
                                        for (int i = fullStars + (fractionalStar >= 0.1 ? 1 : 0); i < 5; i++) {
                                            out.print("<i class='fa fa-regular fa-star'></i>");
                                        }
                                    %>
                                    (<%= String.format("%.1f", averageRating)%>)
                                </span>
                            </h4>
                            <h6 style="color: #777;">Total Reviews: <%= totalrating%></h6>
                        </div>
                    </div>

                    <div class="rating-breakdown" style="text-align: center; flex: 1; height: 200px; margin: 10px;">
                        <div style="height: 100%;">
                            <h5 style="color: #333;">Rating Breakdown</h5>

                            <div class="progress mb-2" style="height: 20px;">
                                <div class="progress-bar bg-five" style="width: <%= fivestarpercent%>%; background-color: #28a745; border-radius: 5px;">5 ⭐ (<%= fivestar%>)</div>
                            </div>

                            <div class="progress mb-2" style="height: 20px;">
                                <div class="progress-bar bg-four" style="width: <%= fourstarpercent%>%; background-color: #ffc107; border-radius: 5px;">4 ⭐ (<%= fourstar%>)</div>
                            </div>

                            <div class="progress mb-2" style="height: 20px;">
                                <div class="progress-bar bg-three" style="width: <%= threestarpercent%>%; background-color: #17a2b8; border-radius: 5px;">3 ⭐ (<%= threestar%>)</div>
                            </div>

                            <div class="progress mb-2" style="height: 20px;">
                                <div class="progress-bar bg-two" style="width: <%= twostarpercent%>%; background-color: #dc3545; border-radius: 5px;">2 ⭐ (<%= twostar%>)</div>
                            </div>

                            <div class="progress mb-2" style="height: 20px;">
                                <div class="progress-bar bg-one" style="width: <%= onestarpercent%>%; border-radius: 5px;">1 ⭐ (<%= onestar%>)</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>


            <div class="container my-5" style="background-color: #f8f9fa; padding: 20px; margin: 0 auto;"> 
                <h2 class="text-center" style="color: #333; font-size: 2em;">Recent Reviews</h2>
                <div class="row" style="display: flex; flex-direction: column; align-items: center;">

                    <%
                        for (bookrateandreview allrate : allrateandreview) {
                            if (allrate.getBookrateandreview().getEbookid() == bookid) {
                    %>

                    <div style="width: 100%; margin-bottom: 20px; padding: 15px; border: 1px solid #ccc; border-radius: 8px; background-color: #fff; position: relative;">
                        <div class="row" style="display: flex; align-items: center;">
                            <div class="col-sm-2">
                                <div style="display: flex; flex-direction: column; align-items: center;">
                                    <a href="#" style="display: flex; flex-direction: column; align-items: center;">
                                        <img src="../images/gallery/userImage/<%=allrate.getRater().getUserImage()%>" alt="<%=allrate.getRater().getUsername()%>" style="width: 50px; height: 50px; border-radius: 50%; margin-bottom: 10px;">
                                        <h5 style="color: #333; margin: 0;"><%=allrate.getRater().getUsername()%></h5>
                                    </a>
                                    <small style="margin: 0;"><%=allrate.getRatedate()%></small>
                                    <small style="margin: 0;">
                                        <span class="time-display" data-date="<%=allrate.getRatedate()%>" data-time="<%=allrate.getRatetime()%>"></span>
                                    </small>
                                </div>
                            </div>
                            <div class="col-sm-10" style="margin-top: 10px;">
                                <p style="font-size: 1.2em; display: inline;">
                                    <% for (int i = 0; i < allrate.getRate(); i++) { %>
                                    <i class="fas fa-star text-warning"></i>
                                    <% } %>
                                </p>
                                <% if (allrate.getRate() == 5) {%>
                                <h4 style="color: #28a745; font-family: 'Lilita One', sans-serif;">
                                    <% if (allrate.getTitle() == null || allrate.getTitle().trim().isEmpty()) { %>
                                    excellent!
                                    <%} else {%>
                                    <%=allrate.getTitle()%>
                                    <%}%>
                                </h4>
                                <% } else if (allrate.getRate() == 4) {%>
                                <h4 style="color: #ffc107; font-family: 'Lilita One', sans-serif;">
                                    <% if (allrate.getTitle() == null || allrate.getTitle().trim().isEmpty()) { %>
                                    Very Good!
                                    <%} else {%>
                                    <%=allrate.getTitle()%>
                                    <%}%>

                                </h4>
                                <% } else if (allrate.getRate() == 3) {%>
                                <h4 style="color: #17a2b8; font-family: 'Lilita One', sans-serif;">

                                    <% if (allrate.getTitle() == null || allrate.getTitle().trim().isEmpty()) { %>
                                    Good
                                    <%} else {%>
                                    <%=allrate.getTitle()%>
                                    <%}%>

                                </h4>
                                <% } else if (allrate.getRate() == 2) {%>
                                <h4 style="color: #ffc107; font-family: 'Lilita One', sans-serif;">
                                    <% if (allrate.getTitle() == null || allrate.getTitle().trim().isEmpty()) { %>
                                    Fair
                                    <%} else {%>
                                    <%=allrate.getTitle()%>
                                    <%}%>
                                </h4>
                                <% } else if (allrate.getRate() == 1) {%>
                                <h4 style="color: #dc3545; font-family: 'Lilita One', sans-serif;">
                                    <% if (allrate.getTitle() == null || allrate.getTitle().trim().isEmpty()) { %>
                                    Bad
                                    <%} else {%>
                                    <%=allrate.getTitle()%>
                                    <%}%>
                                </h4>
                                <% }%>
                                <p style="color: #555; margin: 0px !important;">" <%=allrate.getReview()%> "</p>

                                <!-- Section for replies -->
                                <div class="reply-section" style="display: none; margin-top: 0px; left: 30px; padding-top: 10px; position: relative;">
                                    <!-- Vertical line -->
                                    <div style="position: absolute; top: 0; left: -2px; width: 2px;height: 98%; background-color: #ccc;"></div>
                                    <!-- Reply items -->
                                    <div style="display: flex; align-items: center;flex-direction: column;">
                                        <%
                                            reviewreplydao rrdao = new reviewreplydao(FactoryProvider.getfactory());
                                            List<reviewreply> allreply = rrdao.getreviewreply();

                                            for (reviewreply alrep : allreply) {
                                                if (allrate.getRater().getUserId() == alrep.getReviewerid().getUserId() && allrate.getBookrateandreview().getEbookid() == alrep.getBookrateandreviewreply().getEbookid()) {

                                        %>

                                        <div style="display: flex; align-items: center;margin-top: 10px;">
                                            <!-- Horizontal line -->
                                            <div class="horigent"></div>

                                            <div style="color: #555;display: flex;align-items: center;line-height: 1.6;">

                                                <img src="../images/gallery/userImage/<%=alrep.getReplyerid().getUserImage()%>" style="height: 40px;width: 40px;border-radius: 100%; " alt="" >
                                                <span>
                                                    <p style="margin: 0px;font-size:15px;margin-left: 2px;"><%=alrep.getReply()%></p>
                                                    <p style="margin: 0px;font-size:10px;margin-left: 2px;color:gray;">
                                                        <span class="time-display" data-date="<%=alrep.getReplydate()%>" data-time="<%=alrep.getReplytime()%>"></span>                                                        
                                                    </p>
                                                </span>
                                            </div>
                                        </div>
                                        <%}
                                            }%>

                                    </div>
                                </div>

                                <!-- Reply input section (initially hidden) -->

                                <form action="../reviewreplyservlet" method="post"  class="reply-input-section" style="display: none; margin-top: 10px;position: fixed;bottom: 10px;width: -webkit-fill-available;justify-content: center;z-index: 9;right: 10%;left: 10%;border: 2px solid #ccc; border-radius: 40px;">
                                    <input value="<%=bookid%>" name="bookid" hidden>
                                    <input value="<%=allrate.getRater().getUserId()%>" name="reviewerid" hidden>
                                    <%
                                        if (users == null) {
                                    %>
                                    <input value="0" name="replyerid" hidden>
                                    <% } else {%>
                                    <input value="<%=users.getUserId()%>" name="replyerid" hidden>
                                    <%}%>

                                    <textarea placeholder="Write your reply..." style="width: 100%;     padding: 17px 0px 0px 31px;margin: 0px;resize: none; border: 0px; border-radius: 40px 0px 0px 40px;" rows="1" name="replydata"></textarea>
                                    <button type="submit" style="margin: 0px !important;height:auto;background: white;border-radius: 0px 40px 40px 0px;" ><i class="fa-solid fa-paper-plane" style="font-size:30px;color: #00ccff; "></i></button>
                                </form>

                                <div>
                                    <button class="toggle-reply-input" style="position: absolute; bottom: 10px; right: 10px; height: auto; margin: 0; padding: 4px 6px; font-size: 13px; background: none; color: #6c757d; border: none; cursor: pointer;">Reply</button>
                                    <button class="toggle-replies" style="position: absolute; bottom: 10px; right: 90px; height: auto; margin: 0; padding: 4px 6px; font-size: 13px; background: none; color: #6c757d; border: none; cursor: pointer;">View Replies</button>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Separator Line -->
                    <div style="width: 100%; height: 1px; background-color: #ddd; margin: 15px 0;"></div>

                    <%
                            }
                        }
                    %>
                </div>

                <div class="text-center mb-3">
                    <a href="#" class="btn btn-outline-secondary" style="margin-right: 10px;">View All Reviews</a>
                    <% if (users == null) {%>
                    <a href="rateandreview.jsp?bookid=<%=bookbyid.getEbookid()%>" onclick="notlogin()" class="btn btn-primary">Leave a Review</a>
                    <% } else {%>
                    <a href="rateandreview.jsp?bookid=<%=bookbyid.getEbookid()%>&userid=<%=users.getUserId()%>" class="btn btn-primary">Leave a Review</a>
                    <% } %>
                </div>
            </div>


        </section>

        <footer id="footer">
            <div class="container">
                <div class="row">

                    <div class="col-md-4">

                        <div class="footer-item">
                            <div class="company-brand">
                                <img src="images/main-logo.png" alt="logo" class="footer-logo">
                                <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sagittis sed ptibus liberolectus
                                    nonet psryroin. Amet sed lorem posuere sit iaculis amet, ac urna. Adipiscing fames
                                    semper erat ac in suspendisse iaculis.</p>
                            </div>
                        </div>

                    </div>

                    <div class="col-md-2">

                        <div class="footer-menu">
                            <h5>About Us</h5>
                            <ul class="menu-list">
                                <li class="menu-item">
                                    <a href="#">vision</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">articles </a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">careers</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">service terms</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">donate</a>
                                </li>
                            </ul>
                        </div>

                    </div>
                    <div class="col-md-2">

                        <div class="footer-menu">
                            <h5>Discover</h5>
                            <ul class="menu-list">
                                <li class="menu-item">
                                    <a href="#">Home</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">Books</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">Authors</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">Subjects</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">Advanced Search</a>
                                </li>
                            </ul>
                        </div>

                    </div>
                    <div class="col-md-2">

                        <div class="footer-menu">
                            <h5>My account</h5>
                            <ul class="menu-list">
                                <li class="menu-item">
                                    <a href="#">Sign In</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">View Cart</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">My Wishtlist</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">Track My Order</a>
                                </li>
                            </ul>
                        </div>

                    </div>
                    <div class="col-md-2">

                        <div class="footer-menu">
                            <h5>Help</h5>
                            <ul class="menu-list">
                                <li class="menu-item">
                                    <a href="#">Help center</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">Report a problem</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">Suggesting edits</a>
                                </li>
                                <li class="menu-item">
                                    <a href="#">Contact us</a>
                                </li>
                            </ul>
                        </div>

                    </div>

                </div>
                <!-- / row -->

            </div>
        </footer>
        <div id="footer-bottom">
            <div class="container">
                <div class="row">
                    <div class="col-md-12">

                        <div class="copyright">
                            <div class="row">

                                <div class="col-md-6">
                                    <p>© 2022 All rights reserved. Free HTML Template by <a
                                            href="https://www.templatesjungle.com/" target="_blank">TemplatesJungle</a></p>
                                </div>

                                <div class="col-md-6">
                                    <div class="social-links align-right">
                                        <ul>
                                            <li>
                                                <a href="#"><i class="icon icon-facebook"></i></a>
                                            </li>
                                            <li>
                                                <a href="#"><i class="icon icon-twitter"></i></a>
                                            </li>
                                            <li>
                                                <a href="#"><i class="icon icon-youtube-play"></i></a>
                                            </li>
                                            <li>
                                                <a href="#"><i class="icon icon-behance-square"></i></a>
                                            </li>
                                        </ul>
                                    </div>
                                </div>

                            </div>
                        </div><!--grid-->

                    </div><!--footer-bottom-content-->
                </div>
            </div>
        </div>









        <%} else {%>
        <h1>Sorry You can not access this page because you are coming directly by link </h1>
        <%}%>



        <%

            if (message != null) {%>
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


        <script src="js/jquery-1.11.0.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/moment.js/2.29.1/moment.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/date-fns/2.28.0/date-fns.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/lodash.js/4.17.21/lodash.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

        <script>

                        // Function to limit text to 100 words for each div with the "content" class
                        function limitTextTo100Words() {
                            const contentDivs = document.getElementsByClassName('onlysomeword');

                            for (let div of contentDivs) {
                                const text = div.innerText || div.textContent;
                                // Split the text into words
                                const words = text.split(' ');

                                // Check if more than 100 words
                                if (words.length > 50) {
                                    // Join the first 100 words and add '...'
                                    const limitedText = words.slice(0, 50).join(' ') + `......`;

                                    // Set the limited text
                                    div.innerText = limitedText;
                                }
                            }
                        }

                        // Call the function to limit text for all divs with the "content" class
                        limitTextTo100Words();


                        function outofstock() {
                            Swal.fire({
                                icon: 'warning',
                                title: 'Out of Stock',
                                text: 'Sorry, this item is currently out of stock. Please check back later!',
                                confirmButtonText: 'OK',
                                backdrop: true,
                                toast: false,
                                timer: 5000 // Optional: auto close after 5 seconds
                            });
                        }

                        function notlogin() {
                            Swal.fire({
                                icon: 'warning',
                                title: 'Not logged in',
                                text: 'Sorry, You are not logged in. Please login first..!',
                                confirmButtonText: 'OK',
                                backdrop: true,
                                toast: false,
                                timer: 5000 // Optional: auto close after 5 seconds
                            });
                        }



                        //date and time calculator




        </script>




        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.bundle.min.js"   integrity="sha384-HwwvtgBNo3bZJJLYd8oVXjrBZt8cqVSpeBNS5n7C8IVInixGAoxmnlMuBnhbgrkm" crossorigin="anonymous"></script>
        <script src="js/plugins.js"></script>
        <script src="js/script.js"></script>
        <script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/mdb-ui-kit/8.0.0/mdb.umd.min.js" ></script>
        <script>
                        // Function to get relative time string
                        function getRelativeTimeString(dateStr, timeStr) {
                            // Parse the input date and time
                            const [day, month, year] = dateStr.split('/');
                            const [hours, minutes, seconds] = timeStr.split(':');

                            // Convert month name to number (jan = 0)
                            const monthMap = {
                                'jan': 0, 'feb': 1, 'mar': 2, 'apr': 3, 'may': 4, 'jun': 5,
                                'jul': 6, 'aug': 7, 'sep': 8, 'oct': 9, 'nov': 10, 'dec': 11
                            };

                            // Create date object
                            const inputDate = new Date(year, monthMap[month.toLowerCase()], parseInt(day),
                                    parseInt(hours), parseInt(minutes), parseInt(seconds));
                            const currentDate = new Date();

                            // Calculate time difference in seconds
                            const diffInSeconds = Math.floor((currentDate - inputDate) / 1000);

                            // Less than 60 seconds
                            if (diffInSeconds < 60) {
                                return diffInSeconds + " second" + (diffInSeconds !== 1 ? 's' : '') + " ago";
                            }

                            // Less than 60 minutes
                            const diffInMinutes = Math.floor(diffInSeconds / 60);
                            if (diffInMinutes < 60) {
                                return diffInMinutes + " minute" + (diffInMinutes !== 1 ? 's' : '') + " ago";
                            }

                            // Less than 24 hours
                            const diffInHours = Math.floor(diffInMinutes / 60);
                            if (diffInHours < 24) {
                                return diffInHours + " hour" + (diffInHours !== 1 ? 's' : '') + " ago";
                            }

                            // Less than 7 days
                            const diffInDays = Math.floor(diffInHours / 24);
                            if (diffInDays < 7) {
                                return diffInDays + " day" + (diffInDays !== 1 ? 's' : '') + " ago";
                            }

                            // Less than 4 weeks
                            const diffInWeeks = Math.floor(diffInDays / 7);
                            if (diffInWeeks < 4) {
                                return diffInWeeks + " week" + (diffInWeeks !== 1 ? 's' : '') + " ago";
                            }

                            // Less than 12 months
                            const diffInMonths = Math.floor(diffInDays / 30.44); // Average days in a month
                            if (diffInMonths < 12) {
                                return diffInMonths + " month" + (diffInMonths !== 1 ? 's' : '') + " ago";
                            }

                            // Years
                            const diffInYears = Math.floor(diffInDays / 365.25); // Account for leap years
                            if (diffInYears < 10) {
                                return diffInYears + " year" + (diffInYears !== 1 ? 's' : '') + " ago";
                            }

                            // Decade or more
                            return 'decade ago';
                        }

                        // Function to update all time displays
                        function updateAllTimeDisplays() {
                            var timeElements = document.getElementsByClassName('time-display');
                            for (var i = 0; i < timeElements.length; i++) {
                                var element = timeElements[i];
                                var dateStr = element.getAttribute('data-date');
                                var timeStr = element.getAttribute('data-time');
                                element.innerHTML = getRelativeTimeString(dateStr, timeStr);
                            }
                        }

                        // Initialize time displays when page loads
                        window.onload = function () {
                            updateAllTimeDisplays();
                            // Update every second
                            setInterval(function () {
                                updateAllTimeDisplays();
                            }, 1000);
                        };
        </script>
        <script>
            // JavaScript to toggle reply input and replies visibility
            document.querySelectorAll('.toggle-reply-input').forEach((button) => {
                button.addEventListener('click', function () {
                    const replyInputSection = this.closest('.col-sm-10').querySelector('.reply-input-section');
                    replyInputSection.style.display = replyInputSection.style.display === 'none' ? 'flex' : 'none';
                });
            });

            document.querySelectorAll('.toggle-replies').forEach((button) => {
                button.addEventListener('click', function () {
                    const replySection = this.closest('.col-sm-10').querySelector('.reply-section');
                    replySection.style.display = replySection.style.display === 'none' ? 'flex' : 'none';
                });
            });
        </script>

    </body>
</html>
