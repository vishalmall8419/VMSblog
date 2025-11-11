

<%@page import="com.blog.helper.randomgenerator"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>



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
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>VMS EBook : Payment</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous"> 
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css"> 
        <link rel="shortcut icon" href="images/bmslogos.png" type="image/x-icon">
        <style>
            body{
                background-color: #eeeeee;
            }
            body::-webkit-scrollbar{
                display: none;
            }

            .green{
                color: rgb(15, 207, 143);
                font-weight: 680;
            }
            .tooltiptext {
                display: none; /* Hide tooltip by default */
                max-width: 200px;
                border-radius: 15px;
                background: linear-gradient(145deg, #e6e6e6, #ffffff);
                box-shadow:  15px 15px 18px #e0e0e0,
                    -15px -15px 18px #ffffff;
                color: black;
                text-align: center;
                border-radius: 5px;
                padding: 5px;
                position: absolute;
                z-index: 1;
                bottom: 120%; /* Position above the icon */
                left: 50%;
                margin-left: -60px; /* Center the tooltip */
                opacity: 0;
                transition: opacity 0.3s;
            }



            @media(max-width:567px){
                .mobile{
                    padding-top: 40px;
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
            .menu-toggle {
                white-space: nowrap !important;
            }
        </style>
        <script>
            // Automatically show the message modal after the page loads if there is a message

            <%
                String orderid = request.getParameter("adsasdasdmalsdk");
                String payment_id = request.getParameter("pinidsdsasdkhasdadas");%>
            window.onload = function () {
            <% if (payment_id != null) { %>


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
            ;
        </script>
    </head>
    <body>
        <%
            String amountString = request.getParameter("pasdadasdbajdsadkbc");
            int amountToPaid = 0; // Changed to int

            if (amountString != null) {
                try {
                    float parsedAmount = Float.parseFloat(amountString);
                    amountToPaid = (int) Math.ceil(parsedAmount); // Rounding up and casting to int
                } catch (NumberFormatException e) {
                    // Handle the exception if the string cannot be parsed to a float
                    e.printStackTrace(); // or handle it in a way that fits your application
                }
            }
            float discountprice = Float.parseFloat(request.getParameter("discountprice"));
            discountprice = Float.parseFloat(String.format("%.2f", discountprice));
            int bookprice = Integer.parseInt(request.getParameter("bookprice"));
            int userid = Integer.parseInt(request.getParameter("ljksdlasdjlaksdjalskd"));


        %>
        <div class="container rounded bg-white mt-5 mb-5">
            <div class="row d-flex justify-content-center pb-5">
                <div class="col-sm-5 col-md-5 ml-1">
                    <div class="py-4 d-flex flex-row">
                        <h5><span class="fa fa-check-square-o"></span><b>VMS EBOOK</b> | </h5><span class="pl-2">Pay</span>
                    </div>
                    <h4 class="green">₹<%=bookprice%>.00</h4>
                    <h4>EBook Prices</h4>
                    <p >   This is your orderID : <a href="#orderid"><%=orderid%></a></p>

                    <div class="d-flex pt-2">
                        <div><p><b>Secure Your eBook Purchase</b></p></div>
                    </div>
                    <p>Thank you for choosing to buy our eBook! We want to assure you that we do not charge any extra fees for your purchase. The price you see is the price you pay—no hidden costs, no surprises.</p>
                    <hr>
                    <div class="pt-2">
                        <div class="d-flex">
                            <div><p><b> Payment Information</b></p></div>
                        </div>
                        <ul>
                            <li><strong>No Hidden Fees:</strong> The price you see is the price you pay—no extra charges!</li>
                            <li><strong>Instant Access:</strong> Get immediate access to your purchase as soon as you complete your payment.</li>
                            <li><strong>Secure Payments:</strong> Your payment information is protected with advanced security measures.</li>
                            <li><strong>User-Friendly Format:</strong> Enjoy your e-book on any device with our easy-to-read formats.</li>
                        </ul>

                        <div>


                            <%

                                String buybutton = request.getParameter("buybutton");
                                String bookidbybook = request.getParameter("bookidbybook");


                                if (payment_id != null) {
                                    if (buybutton.trim().equals("buybutton")) {

                            %>

                            <form action="../orderservlet" method="post">
                                <input hidden name="bookid" value="<%=bookidbybook%>" >
                                <input hidden name="buybutton" value="<%=buybutton%>" >
                                <input name="paymentid" value="<%=payment_id%>" hidden>
                                <input name="orderid" value="<%=orderid%>" hidden>
                                <input name="userid" value="<%=users.getUserId()%>" hidden>
                                <button type="submit" class="btn btn-success btn-block">Continue</button>
                            </form>

                            <%                            } else {

                            %>

                            <form action="../orderservlet" method="post">
                                <%                                    cartdao ctrdao = new cartdao(FactoryProvider.getfactory());
                                    List<cart> allcartitem = ctrdao.getcartitems();
                                    int totalbookinyourcart = 0;
                                    for (cart crtitm : allcartitem) {
                                        if (users != null) {
                                            if (users.getUserId() == crtitm.getBuyer().getUserId()) {
                                %>
                                <input name="bookid<%=totalbookinyourcart%>" value="<%=crtitm.getBookincart().getEbookid()%>" hidden>
                                <%  totalbookinyourcart++;
                                            }
                                        }
                                    }%>
                                <input name="paymentid" value="<%=payment_id%>" hidden>
                                <input name="orderid" value="<%=orderid%>" hidden>
                                <input name="userid" value="<%=users.getUserId()%>" hidden>

                                <input name="totalbookinyourcart" value="<%=totalbookinyourcart%>" hidden>
                                <button type="submit" class="btn btn-success btn-block">Continue</button>
                            </form>

                            <%   }
                            } else {%>
                            <input name="orderid" value="<%=orderid%>" hidden>
                            <button type="button" onclick="paymentStart()" id="rzp-button1" class="btn btn-primary btn-block">Proceed to payment</button>
                            <%}%>
                        </div>
                    </div>
                </div>
                <div class="col-sm-3 col-md-4 offset-md-1 mobile">
                    <div class="py-4 d-flex justify-content-end">
                        <%
                            if (payment_id == null) {
                        %>
                        <h6><a href="cart.jsp">Cancel and return to website</a></h6>
                        <%}%>
                    </div>
                    <div class="bg-light rounded d-flex flex-column">
                        <div class="p-2 ml-3"><h4>Order Recap</h4></div>
                        <div class="p-2 d-flex">
                            <div class="col-8">All Book Prices</div>
                            <div class="ml-auto">₹<%=bookprice%>.00</div>
                        </div>
                        <div class="p-2 d-flex">
                            <div class="col-8">Convenience fee</div>
                            <div class="ml-auto text-success">+ ₹0.00</div>
                        </div>
                        <div class="p-2 d-flex">
                            <div class="col-8">Extra Charges</div>
                            <div class="ml-auto text-success">+ ₹0.00</div>
                        </div>
                        <div class="p-2 d-flex">
                            <div class="col-8">Discount</div>
                            <div class="ml-auto text-danger">- ₹<%=discountprice%></div>
                        </div>
                        <div class="border-top px-4 mx-3">
                        </div>
                        <div class="p-2 d-flex pt-3">
                            <div class="col-8">Total Book Prices, Convenience, and Extra charges</div>
                            <div class="ml-auto">₹<%=bookprice - discountprice%></div>

                        </div>
                        <div class="border-top px-4 mx-3"></div>

                        <!--<button class="fa fa-question-circle text-secondary" data-toggle="tooltip" data-placement="bottom" title="Tooltip on bottom" ></button>-->
                        <!-- HTML to write -->
                        <div class="p-2 d-flex pt-3">
                            <div class="col-8">
                                Help Needy people 
                                <span class="fa fa-question-circle text-secondary" id="questionIcon"></span>
                                <div class="tooltiptext" id="tooltipText">Support those in need with your kindness and generosity</div>
                            </div>
                            <div class="ml-auto text-primary"><b>+ ₹1.00</b></div>
                        </div>


                    </div>
                    <div class="border-top px-4 mx-3"></div>
                    <div class="p-2 d-flex pt-3">
                        <div class="col-8" style="color:gray;"><b>Total</b></div>
                        <div class="ml-auto" style="color:#00cccc;font-weight: 500; ">₹<%=(bookprice - discountprice) + 1%></div>
                    </div>
                    <div class="p-2 d-flex pt-3">
                        <div class="col-8"><b>Net Payable</b></div>
                        <%   if (payment_id == null) {%>
                        <div class="ml-auto"><b class="green" >₹<%=amountToPaid + 1%>.00</b></div>
                        <%} else {%>
                        <div class="ml-auto"><b class="green" >₹<%=(amountToPaid - 1) + 1%>.00</b></div>
                        <%}%>


                        <input value="<%=userid%>" id="userid" hidden>
                        <% userdao usdao = new userdao(FactoryProvider.getfactory());
                            register userbyid = usdao.getuserbyid(userid);
                        %>
                        <input hidden id="bookprice" value="<%=bookprice%>">
                        <input hidden id="discountprice" value="<%=discountprice%>">
                        <input value="<%=orderid%>" id="orderid" hidden>
                        <input value="<%=userbyid.getUsername()%>" id="username" hidden>
                        <input value="<%=userbyid.getUseremail()%>" id="userremail" hidden>
                        <input value="<%=userbyid.getUsermobile()%>" id="usermobile" hidden>
                        <input value="<%=amountToPaid + 1%>" id="payment_field" hidden>
                        <input value=<%=bookidbybook %>" id="bookidbybook" hidden>
                        <input value="<%=buybutton%>" id="buybutton" hidden>
                    </div>
                </div>
            </div>        
        </div>
    </div>


    <% if (payment_id != null) {%>
    <div class="modal fade" style="height: auto; bottom: 3%; top: auto; left: auto;" id="messageModal" tabindex="-1" aria-labelledby="messageModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content" style="background: #ffa5a561;">
                <div class="modal-header">
                    <h5 class="modal-title" id="messageModalLabel">Message</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span>&times;</span>
                    </button>
                </div>
                <div class="modal-body" style="color: red;">
                    Payment Successful!!
                </div>
            </div>
        </div>
    </div>
    <%    session.removeAttribute("message");
        }%>

    <%//}%>

    <script>



//            tooltip 

        document.addEventListener("DOMContentLoaded", function () {
            const questionIcon = document.getElementById("questionIcon");
            const tooltipText = document.getElementById("tooltipText");

            questionIcon.addEventListener("mouseenter", function () {
                tooltipText.style.display = "block"; // Show tooltip
                tooltipText.style.opacity = 1; // Set opacity to 1 for visibility
            });

            questionIcon.addEventListener("mouseleave", function () {
                tooltipText.style.display = "none"; // Hide tooltip
                tooltipText.style.opacity = 0; // Set opacity back to 0
            });
        });


//payment



        var xhttp = new XMLHttpRequest();
        var razorpay_order_id;
        function CreateOrderID() {

            xhttp.open("http://localhost:8080/VMSBLOG/paymentservleet", false);
            xhttp.send();
            razorpay_order_id = xhttp.responseText;
            OpenCheckout();
        }
    </script>

    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>
    <script src="js/payment.js"></script>
    <script src="js/jquery-1.11.0.min.js"></script>
    <script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js" integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/js/bootstrap.min.js" integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl" crossorigin="anonymous"></script>

</body>
</html>
