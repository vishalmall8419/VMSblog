<%-- 
    Document   : rateandreview
    Created on : Oct 26, 2024, 11:24:38 AM
    Author     : vmall
--%>

<%@page import="com.blog.dao.userdao"%>
<%@page import="com.blog.entities.addbook"%>
<%@page import="com.blog.dao.bookdao"%>
<%@page import="com.blog.entities.orders"%>
<%@page import="com.blog.dao.orderdao"%>
<%  register usersrr = (register) session.getAttribute("current-user");

    if (usersrr == null) {
        session.setAttribute("message", "You are not logged in yet");
        response.sendRedirect("../login.jsp");
        return;
    } else {
        userdao getstatus = new userdao(FactoryProvider.getfactory());
        List<register> allusersforstatues = getstatus.getusers();

        for (register alluserid : allusersforstatues) {
            register blockbystatus = getstatus.getuserbyid(alluserid.getUserId());
            if (usersrr.getUserId() == blockbystatus.getUserId()) {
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
<html lang="en">

    <head>
        <title>VMS-EBook : Rate Book</title>
        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta name="format-detection" content="telephone=no">
        <meta name="apple-mobile-web-app-capable" content="yes">
        <meta name="author" content="">
        <meta name="keywords" content="">
        <meta name="description" content="">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-4bw+/aepP/YC94hEpVNVgiZdgIC5+VKNBQNGCHeKRQN+PtmoHDEXuppvnDJzQIu9" crossorigin="anonymous">
        <link rel="stylesheet" type="text/css" href="css/normalize.css">
        <link rel="stylesheet" type="text/css" href="icomoon/icomoon.css">
        <link rel="stylesheet" type="text/css" href="css/vendor.css">
        <link rel="stylesheet" type="text/css" href="style.css">

        <style>
            .menu-toggle {
                white-space: nowrap !important;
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
            li{
                list-style: none !important;
            }
            p{
                padding: 0px;
                margin: 0px;
                font-size: 14px;
            }
            body ::-webkit-scrollbar{
                display: none !important;
            }
            .modal-backdrop {
                background: transparent;
                opacity: 0;
            }
            .banner-image{
                max-width: 500px;
            }

            @media screen and (max-width: 810px) {
                .banner-image {
                    max-width: 100%; /* Ensure it fills available space */
                }
            }

            .col-sm-8 {
                width: 72.766667%;
            }

            @media (max-width: 1461px) {
                .col-sm-8 {
                    width: 72.766667%;
                }
            }

            @media (min-width: 1412px) and (max-width: 1461px) {
                .col-sm-8 {
                    width: 72.066667%;
                }
            }

            @media (min-width: 1213px) and (max-width: 1412px) {
                .col-sm-8 {
                    width: 71.566667%;
                }
            }

            @media (min-width: 1016px) and (max-width: 1213px) {
                .col-sm-8 {
                    width: 70.866667%;
                }
            }

            @media (min-width: 813px) and (max-width: 1016px) {
                .col-sm-8 {
                    width: 69.766667%;
                }
            }

            @media (min-width: 651px) and (max-width: 813px) {
                .col-sm-8 {
                    width: 68.36667%;
                }
            }

            @media (min-width: 576px) and (max-width: 651px) {
                .col-sm-8 {
                    width: 67.36667%;
                }
            }

            @media (max-width: 576px) {
                .col-sm-8 {
                    width: 100%; /* Full width on small screens */
                }
            }


            #reviewText{
                padding: 0px;
            }
            ::placeholder {
                font-size: 13px;
            }
            #header {
                background: #f1f3f6
            }

            .headingsection {
                background: white;
                margin: 10px;
                box-shadow: 1px 2px 7px rgba(128, 128, 128, 0.31);
                padding: 10px;
            }

            .rating-badge {
                background: green;
                color: white;
                border-radius: 7px;
                padding: 3px 5px;
                margin-left: 5px; /* Add some space between text and badge */
            }

            .rating-count {
                padding-left: 4px;
            }

            .product-image img {
                height: 100px;
                border-radius: 5px; /* Optional: Add some rounded corners */
                object-fit: cover; /* Optional: Maintain aspect ratio */
            }

            @media (max-width: 768px) {
                .headingsection {
                    margin: 5px;
                }

                .product-image img {
                    height: 80px; /* Smaller image for smaller screens */
                }

                h1 {
                    font-size: 1.5em; /* Adjust heading size */
                }

                .rating-badge {
                    padding: 2px 4px; /* Adjust padding for smaller screens */
                }
            }

            @media (max-width: 576px) {
                .row {
                    flex-direction: column; /* Stack items vertically on very small screens */
                    align-items: flex-start; /* Align items to start */
                }

                .product-info {
                    margin-bottom: 10px; /* Add some space below product info */
                }

                h1 {
                    font-size: 1.2em; /* Further adjust heading size */
                }

                .product-image img {
                    height: 70px; /* Even smaller image for extra small screens */
                }
            }
        </style>

    </head>
    <body style="background: #f1f3f6;">
        <%@include file="components/navbar.jsp"%>
          <%String bookidstring = request.getParameter("bookid");
                int bookid = 0;
                if (bookidstring != null) {
                    bookid = Integer.parseInt(bookidstring);
                }
                bookdao boodao = new bookdao(FactoryProvider.getfactory());
                addbook bookbyid = boodao.getbookbyid(bookid);
            %>
        <div class="container-fluid">
            <div class="headingsection">
                <div class="container">
                    <ul class="row col-sm d-flex align-items-center p-2 m-0">
                        <li class="col-sm">
                            <h1>Rating & Reviews</h1>
                        </li>
                        <li class="col-sm d-flex flex-row justify-content-end align-items-center">
                            <div class="product-info" style="margin-right: 3%;">
                                <dt style="text-transform: capitalize; "><%=bookbyid.getEbookName()%></dt>
                                <span class="rating-badge">4.3 <i class="fas fa-star"></i></span>
                                <span class="rating-count"> (20)</span>
                            </div>
                            <div class="product-image">
                                <img src="../images/gallery/bookimage/<%=bookbyid.getImage()%>" alt="Product Image">
                            </div>
                        </li>
                    </ul>
                </div>
            </div>
          

            <div  class="ratingsection">
                <ul class="row col-sm d-flex m-0 align-items-start" >
                    <li class="col-sm-3" style="background: white;margin:5px 5px 10px 10px;box-shadow: 1px 2px 7px #8080804f; ">
                        <div style=" padding-top: 16px;">
                            <dt style="font-size: 19px; color: black;">What makes a good review</dt> 
                            <hr style="margin : 10px 5px 0px 5px  !important;">
                        </div>
                        <div style=" padding-top: 4;">
                            <dt style="font-size: 16px;
                                color: black;
                                font-weight:500 ">Have you used this product ?</dt> 
                            <p>Your review should be about your experience with the product. </p>
                            <hr style="margin : 15px 5px 10px 5px !important;">
                        </div>
                        <div style=" padding-top: 4px;">
                            <dt style="font-size: 16px;
                                color: black;
                                font-weight:500 ">Why review a product ?</dt> 
                            <p>Your valuable feedback will help fellow shoppers decide..! </p>
                            <hr style="margin : 15px 5px 10px 5px !important;">
                        </div>
                        <div style=" padding-top: 4px;">
                            <dt style="font-size: 16px;
                                color: black;
                                font-weight:500 ">How to review a product ?</dt> 
                            <p>Your review should include facts. An honest opinion is always appreciated. If you have an issue with the product or service please contact us from <a href="#" style="color: #009efb;" >help center</a></p>
                            <hr style="margin : 15px 5px 10px 5px !important;">
                        </div>
                    </li>
                    <li class="col-sm-8" style="background: white;margin:5px 10px 10px 5px ;box-shadow: 1px 2px 7px #8080804f;">
                        <%
                            String useridstring = request.getParameter("userid");
                            if (useridstring == null) {%>
                        <div class="d-flex justify-content-center align-items-center flex-column p-4"  >
                            <img style="width: 50%;" src="images/nologin.png" alt=""/>
                            <span style="font-weight:600;color: #FFCC72;font-size: 18px; ">You are not logged in  <a href="../login.jsp">login</a> first </span>
                        </div>

                        <%} else {
                            int userid = Integer.parseInt(useridstring);

                            orderdao orddao = new orderdao(FactoryProvider.getfactory());
                            orders order = orddao.getorderbyuseridandbookid(userid, bookid);
                            if (order == null) {
                        %>

                        <!--if not purches-->



                        <div class="d-flex justify-content-center align-items-center flex-column p-4"  >
                            <img style="width: 50%;" src="images/notpurches2.png" alt=""/>
                            <span style="font-weight:600;color: #FFCC72;font-size: 20px; ">Have not purchase this book</span>
                        </div>

                        <%} else {%>

                        <!--if purchased-->
                        <div>
                            <form action="../rateservlet" method="post" id="reviewForm">
                                <input name="bookrateandreview" hidden value="<%=bookbyid.getEbookid()%>">
                                <input name="rater" hidden value="<%=userid%>">
                                <div style=" padding-top: 16px;">
                                    <div style="display: flex;justify-content: space-between;">
                                        <dt style="font-size: 19px; color: black;">Rate this book</dt>
                                        <label id="ratingempty" style="font-size: 13px; font-weight: 200; margin: 0px;display: none;">Rating can't be empty</label>
                                    </div>
                                    <div id="ratingStars" style="font-size: 2em;">
                                        <input hidden id="rating" name="rating" required>
                                        <i class="fas fa-star star" data-value="1" style="color: #ccc; cursor: pointer;"></i>
                                        <i class="fas fa-star star" data-value="2" style="color: #ccc; cursor: pointer;"></i>
                                        <i class="fas fa-star star" data-value="3" style="color: #ccc; cursor: pointer;"></i>
                                        <i class="fas fa-star star" data-value="4" style="color: #ccc; cursor: pointer;"></i>
                                        <i class="fas fa-star star" data-value="5" style="color: #ccc; cursor: pointer;"></i>
                                    </div>
                                </div>
                                <hr style="margin : 10px 5px 0px 5px  !important;background: #626262;height: 1px;border: 0px;">

                                <div style="padding-top: 16px;">
                                    <dt style="font-size: 19px; color: black;">Review this book</dt> 
                                    <div style="border: 1px solid #d2d2d2; padding: 10px 4px;">
                                        <div style="display: flex; justify-content: space-between;">
                                            <label for="reviewText" style="font-size: 13px; font-weight: 200; margin: 0px;">description</label>
                                            <label id="reviewTextempty" style="font-size: 13px; font-weight: 200; margin: 0px; color: red; display: none;">description can't be empty</label>
                                        </div>
                                        <textarea id="reviewText" name="review" rows="4" style="border: 0; width: -webkit-fill-available; resize: none; margin-bottom: 0;" required placeholder="Description..."></textarea>
                                    </div>
                                </div>

                                <div style="border:1px solid #d2d2d2;border-top: 0px; padding: 10px 4px;">
                                    <div style="display: flex;justify-content: space-between;">
                                        <label id="reviewTexttitle" style="font-size: 13px; font-weight: 200; margin: 0px;">Title(Optional)</label>
                                    </div>
                                    <input type='text' name='title' onfocus="foc()" onblur="focout()" style="border:0px; padding: 0px;width:-webkit-fill-available;margin-bottom: 0px;" placeholder="Review title...">
                                </div>
                                <div class="d-flex justify-content-end">
                                    <button type="submit" class="btn btn-large" style="background: #fb641b; color: #FFF;font-weight: 600;padding: 0px 8%;">Submit</button>
                                </div>
                            </form>
                        </div>
                        <%}
                            }%>
                    </li>
                </ul>
            </div>


        </div>


        <script src="js/jquery-1.11.0.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

        <script>
                                        function foc() {
                                            document.getElementById("reviewTexttitle").style.color = "blue";
                                        }

                                        function focout() {
                                            document.getElementById("reviewTexttitle").style.color = "";
                                        }

                                        document.addEventListener("DOMContentLoaded", function () {
                                            const reviewText = document.getElementById('reviewText');
                                            const reviewTextEmptyLabel = document.getElementById('reviewTextempty');

                                            function validateReviewText() {
                                                const reviewValue = reviewText.value.trim(); // Use trim() to ignore whitespace

                                                // Show or hide the error message based on textarea content
                                                if (reviewValue === "") {
                                                    reviewTextEmptyLabel.style.display = "block"; // Show the error message
                                                } else {
                                                    reviewTextEmptyLabel.style.display = "none"; // Hide the error message if not empty
                                                }
                                            }

                                            // Add event listener for input changes
                                            reviewText.addEventListener("input", validateReviewText);
                                        });
                                        const reviewText = document.getElementById('reviewText');

                                        function reviewTextemptyfunction() {
                                            // Get the value of the textarea
                                            const reviewValue = reviewText.value.trim(); // Use trim() to ignore whitespace

                                            // Check if the textarea is empty
                                            if (reviewValue === " ") {
                                                document.getElementById("reviewTextempty").style.color = "red";
                                            } else {
                                                document.getElementById("reviewTextempty").style.color = ""; // Reset color if not empty
                                            }
                                        }

                                        const ratingStars = document.querySelectorAll('.star');
                                        const ratingInput = document.getElementById('rating');

                                        // Star rating logic
                                        ratingStars.forEach(star => {
                                            star.addEventListener('click', function () {
                                                const ratingValue = this.getAttribute('data-value');
                                                ratingInput.value = ratingValue;
                                                highlightStars(ratingValue);
                                            });

                                            // Change star color on hover
                                            star.addEventListener('mouseover', function () {
                                                highlightStars(this.getAttribute('data-value'));
                                            });

                                            star.addEventListener('mouseout', function () {
                                                highlightStars(ratingInput.value); // Show the current rating after hover
                                                if (ratingInput.value === "" || ratingInput.value === "0" || ratingInput.value === null) {
                                                    document.getElementById("ratingempty").style.color = "red";
                                                    document.getElementById("ratingempty").style.display = "block";
                                                } else {
                                                    document.getElementById("ratingempty").style.color = "gray";
                                                    document.getElementById("ratingempty").style.display = "none";
                                                }
                                            });
                                        });

                                        // Highlight stars based on rating value
                                        function highlightStars(ratingValue) {
                                            ratingStars.forEach(star => {
                                                const starValue = star.getAttribute('data-value');
                                                star.style.color = starValue <= ratingValue ? getStarColor(ratingValue) : '#ccc'; // Highlight selected stars
                                            });
                                        }

                                        // Function to determine star color based on the selected value
                                        function getStarColor(value) {
                                            switch (value) {
                                                case '1':
                                                    return '#dc3545'; // Red
                                                case '2':
                                                    return '#ffc107'; // Yellow
                                                case '3':
                                                    return '#17a2b8'; // Cyan
                                                case '4':
                                                    return '#007bff'; // Blue
                                                case '5':
                                                    return '#28a745'; // Green
                                                default:
                                                    return '#ccc'; // Default grey
                                            }
                                        }

                                        // Reset stars to default state
                                        function resetStars() {
                                            ratingStars.forEach(star => {
                                                star.style.color = '#ccc'; // Reset star color
                                            });
                                            ratingInput.value = ''; // Clear rating input
                                        }
        </script>



        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.bundle.min.js"   integrity="sha384-HwwvtgBNo3bZJJLYd8oVXjrBZt8cqVSpeBNS5n7C8IVInixGAoxmnlMuBnhbgrkm" crossorigin="anonymous"></script>
        <script src="js/plugins.js"></script>
        <script src="js/script.js"></script>
        <script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/mdb-ui-kit/8.0.0/mdb.umd.min.js" ></script>

    </body>
</html>
