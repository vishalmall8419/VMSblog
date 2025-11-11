<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Thank You</title>
        <link rel="shortcut icon" href="images/bmslogos.png" type="image/x-icon">
        <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
        <script src="https://cdnjs.cloudflare.com/ajax/libs/html2canvas/1.4.1/html2canvas.min.js"></script>
        <style>
            .menu-toggle {
                white-space: nowrap !important;
            }
            .thank-you-box {
                max-width: 500px;
                text-align: center;
                border: 1px solid #e3e3e3;
                border-radius: 0px 100% 0px 100%;
                padding: 30px;
                background-image: radial-gradient(#A9C9FF 0%, #FFBBEC 100%);
                opacity: 0;
                box-shadow:
                    3.3px 2.8px 9.6px rgba(0, 0, 0, 0.039),
                    7.8px 6.7px 21.4px rgba(0, 0, 0, 0.057),
                    14.8px 12.5px 37.3px rgba(0, 0, 0, 0.07),
                    26.4px 22.3px 61.9px rgba(0, 0, 0, 0.083),
                    49.3px 41.8px 107.9px rgba(0, 0, 0, 0.101),
                    118px 100px 241px rgba(0, 0, 0, 0.14);
                transform: translateY(-30px);
                animation: fadeInUp 1s forwards;
            }
            .thank-you-box::before {
                content: "";
                position: absolute;
                left: 0px;
                top: 0px;
                height: 100%;
                width: 100%;
                border-radius: 100% 0px 100% 0px;
                background-image: url('images/smiley-face-ball-background-sweet-retro-vintage-color_1421-379.jpg');
                background-position: center;
                background-repeat: no-repeat;
                background-size: cover;
                z-index: -1;
                opacity: 0.5;
            }
            .card {
                max-width: 500px;
                margin: 50px auto;
                text-align: center;
                border: 1px solid #e3e3e3;
                border-radius: 5px;
                padding: 3%;
                background: #55ff9a4a;
                backdrop-filter: blur(8px);
                box-shadow:
                    3.3px 2.8px 9.6px rgba(0, 0, 0, 0.039),
                    7.8px 6.7px 21.4px rgba(0, 0, 0, 0.057),
                    14.8px 12.5px 37.3px rgba(0, 0, 0, 0.07),
                    26.4px 22.3px 61.9px rgba(0, 0, 0, 0.083),
                    49.3px 41.8px 107.9px rgba(0, 0, 0, 0.101),
                    118px 100px 241px rgba(0, 0, 0, 0.14);
                transform: translateY(-30px);
                animation: fadeIn 0.5s ease-in-out;
            }
            body {
                background: #c1ffda7d;
                display: flex;
                align-items: center;
                justify-content: center;
                margin-top: 100px;
            }
            body::-webkit-scrollbar {
                display: none;
            }
            .success-icon {
                position: absolute;
                top: -25px;
                left: calc(50% - 25px);
                background-color: #28a745;
                color: white;
                border-radius: 50%;
                width: 50px;
                height: 50px;
                display: flex;
                align-items: center;
                justify-content: center;
                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
            }
            .blink {
                animation: blink 1s infinite;
            }
            @keyframes fadeInUp {
                0% {
                    opacity: 0;
                    transform: translateY(30px);
                }
                100% {
                    opacity: 1;
                    transform: translateY(0);
                }
            }
            @keyframes blink {
                50% {
                    opacity: 0.5;
                }
            }
            .thank-you-box h2 {
                font-size: 24px;
                margin-bottom: 20px;
            }
            .thank-you-box p {
                font-size: 14px;
            }
        </style>
    </head>
    <body>

        <div class="container">
            <div class='card'>
                <div class="thank-you-box">
                    <div class="mb-3">
                        <span class="badge badge-success p-3 blink success-icon"><i class="fas fa-check"></i></span>
                    </div>
                    <h2>Thank You for Your Purchase!</h2>
                    <p>Thank you for buying our e-book from VMSEBOOK! Your support means a lot to us.</p>
                    <hr>
                    <small>
                        <p>Your e-book will be available soon in the "My Books" section of your account. You can access it anytime, anywhere!</p>
                        <p>If you have any questions or need assistance, feel free to reach out to our support team.</p>
                    </small>
                    <h5>Thanks You</h5>

                    <!-- Section to display Order ID and Payment ID -->
                    <div class="order-info" style="display: flex;flex-direction: row;justify-content: space-evenly;"  id="screenshotArea">
                        <span style="display: flex;flex-direction: column;width: fit-content;">
                            <h6 class="btn btn-light" id="copyButtonorderid" style="border-radius: 40px;"><span id="textToCopyorderid">Order ID: <a href="#!" id="orderId"></a></span></h6>
                        </span>
                        <span style="display: flex;flex-direction: column;width: fit-content;">
                            <h6 class="btn btn-light" id="copyButtonpaymentid"  style="border-radius: 40px;"><span id="textToCopypaymentid">Payment ID: <a href="#!" id="paymentId"></a></span></h6>
                        </span>
                    </div>
                </div>
                <span class="copy-message" id="messageOrderId" style="display: none; color: green; margin-left: 10px;">Copied..!</span>
                <span class="copy-message" id="messagePaymentId" style="display: none; color: green; margin-left: 10px;">Copied..!</span>
            </div>
        </div>

        <script>
            // Set the order ID and payment ID from the server-side


            document.getElementById("orderId").innerText = "<%=request.getParameter("orderid")%>";
            document.getElementById("paymentId").innerText = "<%=request.getParameter("paymentid")%>";


//            click 4 time to go to home page
            let clickCount = 0;
            window.addEventListener('click', function () {
                clickCount++;
                if (clickCount === 4) {
                    window.location.href = 'index.jsp';
                }
            });
            // Reset click count after a short delay
            setInterval(function () {
                clickCount = 0;
            }, 10000);



//             copy button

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



//screeshot button

            window.addEventListener('load', function () {
                setTimeout(function () {
                    html2canvas(document.getElementById('screenshotArea'), {
                        scale: 5, // Set a high scale for maximum resolution
                        useCORS: true, // Allow cross-origin images to be rendered
                        allowTaint: false // Prevent tainted images
                    }).then(canvas => {
                        const link = document.createElement('a');
                        link.href = canvas.toDataURL('image/png', 1.0); // Use PNG format with full quality
                        link.download = 'screenshot.png'; // Specify the file name
                        link.click(); // Trigger download
                    }).catch(err => {
                        console.error('Screenshot failed:', err);
                    });
                }, 2500); // 2500 milliseconds = 2.5 seconds
            });

        </script>

        <script src="https://code.jquery.com/jquery-3.2.1.slim.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.11.0/umd/popper.min.js"></script>
        <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js"></script>
    </body>
</html>
