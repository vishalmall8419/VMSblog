
<%

    String error = (String) session.getAttribute("error");
    String orderid = (String) session.getAttribute("orderid");
    String paymentid = (String) session.getAttribute("error");

    if (error != null) {
%>   

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <link rel="shortcut icon" href="images/bmslogos.png" type="image/x-icon">
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <title>VMSBLOG 404 : ERROR </title>

        <style>
            body {
                display: flex;
                flex-flow: column;
                background-color: #2F3242;
            }
            svg {
                position: absolute;
                top: 50%;
                left: 50%;
                margin-top: -250px;
                margin-left: -400px;
            }
            .message-box {
                height: 200px;
                position: absolute;
                top: 50%;
                left: 50%;
                margin-top: -100px;
                margin-left: 50px;
                color: #FFF;
                font-family: Roboto;
                font-weight: 300;
            }
            .message-box h1 {
                font-size: 60px;
                line-height: 46px;
                margin-bottom: 40px;
            }
            .buttons-con .action-link-wrap {
                margin-top: 40px;
            }
            .buttons-con .action-link-wrap a {
                background: #68c950;
                padding: 8px 25px;
                border-radius: 4px;
                color: #FFF;
                font-weight: bold;
                font-size: 14px;
                transition: all 0.3s linear;
                cursor: pointer;
                text-decoration: none;
                margin-right: 10px
            }
            .buttons-con .action-link-wrap a:hover {
                background: #5A5C6C;
                color: #fff;
            }

            #Polygon-1 , #Polygon-2 , #Polygon-3 , #Polygon-4 , #Polygon-4, #Polygon-5 {
                animation: float 1s infinite ease-in-out alternate;
            }
            #Polygon-2 {
                animation-delay: .2s;
            }
            #Polygon-3 {
                animation-delay: .4s;
            }
            #Polygon-4 {
                animation-delay: .6s;
            }
            #Polygon-5 {
                animation-delay: .8s;
            }

            @keyframes float {
                100% {
                    transform: translateY(20px);
                }
            }
            @media (max-width: 450px) {
                svg {
                    position: absolute;
                    top: 50%;
                    left: 50%;
                    margin-top: -250px;
                    margin-left: -190px;
                }
                .message-box {
                    top: 50%;
                    left: 50%;
                    margin-top: -100px;
                    margin-left: -190px;
                    text-align: center;
                }
            }
        </style>

    </head>
    <body>
        <svg width="380px" height="500px" viewBox="0 0 837 1045" version="1.1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:sketch="http://www.bohemiancoding.com/sketch/ns">
        <g id="Page-1" stroke="none" stroke-width="1" fill="none" fill-rule="evenodd" sketch:type="MSPage">
        <path d="M353,9 L626.664028,170 L626.664028,487 L353,642 L79.3359724,487 L79.3359724,170 L353,9 Z" id="Polygon-1" stroke="#007FB2" stroke-width="6" sketch:type="MSShapeGroup"></path>
        <path d="M78.5,529 L147,569.186414 L147,648.311216 L78.5,687 L10,648.311216 L10,569.186414 L78.5,529 Z" id="Polygon-2" stroke="#EF4A5B" stroke-width="6" sketch:type="MSShapeGroup"></path>
        <path d="M773,186 L827,217.538705 L827,279.636651 L773,310 L719,279.636651 L719,217.538705 L773,186 Z" id="Polygon-3" stroke="#795D9C" stroke-width="6" sketch:type="MSShapeGroup"></path>
        <path d="M639,529 L773,607.846761 L773,763.091627 L639,839 L505,763.091627 L505,607.846761 L639,529 Z" id="Polygon-4" stroke="#F2773F" stroke-width="6" sketch:type="MSShapeGroup"></path>
        <path d="M281,801 L383,861.025276 L383,979.21169 L281,1037 L179,979.21169 L179,861.025276 L281,801 Z" id="Polygon-5" stroke="#36B455" stroke-width="6" sketch:type="MSShapeGroup"></path>
        </g>
        </svg>





        <div class="message-box">
            <h1>404</h1>
            <p><% out.print(error); %></p>
            <%if (orderid != null || paymentid != null) {%>
            <div>
                <span id="textToCopyorderid">Order Id: <% out.print(orderid); %></span>
                <sup>
                    <i class="fa-regular fa-copy" id="copyButtonorderid" title="copy to clipboard"></i>
                </sup>
                <span class="copy-message" id="messageOrderId" style="display: none; color: green; margin-left: 10px;">Copied!</span>
            </div>
            <div style="margin-bottom: 10px;" >
                <span id="textToCopypaymentid">Payment ID: <% out.print(paymentid); %></span>
                <sup>
                    <i class="fa-regular fa-copy" id="copyButtonpaymentid" title="copy to clipboard"></i>
                </sup>
                <span class="copy-message" id="messagePaymentId" style="display: none; color: green; margin-left: 10px;">Copied!</span>
            </div>
            <small style="font-size: 10px;color: gray;">Note down the Order Id and Payment Id and <br> contact our customer care as soon as possible</small>
                <%}%>


            <div class="buttons-con">
                <div class="action-link-wrap">
                    <a onclick="history.back(-1)" class="link-button link-back-button">Go Back</a>
                    <a href="index.jsp" class="link-button">Go to Home Page</a>
                </div>
            </div>
            <div class="buttons-con" style="display: flex;justify-content: center;">
                <div class="action-link-wrap">
                    <a href="contect.jsp" class="link-button">Contact Us</a>
                </div>
            </div>
        </div>


        <script>

            function copyToClipboard(targetId, messageId) {
                const textToCopy = document.getElementById(targetId).innerText;
                navigator.clipboard.writeText(textToCopy).then(() => {
                    const messageElement = document.getElementById(messageId);
                    messageElement.style.display = 'inline';
                    setTimeout(() => {
                        messageElement.style.display = 'none';
                    }, 2000);
                }).catch(err => {
                    console.error('Failed to copy: ', err);
                });
            }

            document.getElementById('copyButtonorderid').addEventListener('click', function () {
                copyToClipboard('textToCopyorderid', 'messageOrderId');
            });

            document.getElementById('copyButtonpaymentid').addEventListener('click', function () {
                copyToClipboard('textToCopypaymentid', 'messagePaymentId');
            });
        </script>

    </body>
</html>
<%}%>