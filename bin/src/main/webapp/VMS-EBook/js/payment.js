const paymentStart = () => {
    console.log("Payment start");
    let bookprice = $("#bookprice").val();
    let buybutton = $("#buybutton").val();
    let bookidbybook = $("#bookidbybook").val();
    let discountprice = $("#discountprice").val();
    let amount = $("#payment_field").val();
    let orderid = $("#orderid").val();
    let userid = $("#userid").val();
    let username = $("#username").val();
    let userremail = $("#userremail").val();
    let usermobile = $("#usermobile").val();
    console.log(orderid);
    if (!amount || isNaN(amount) || amount <= 0) {
        swal({
            title: "Invalid Amount",
            text: "Please enter a valid amount greater than zero.",
            icon: "warning",
            dangerMode: true
        });
        return;
    }

    var options = {
        "key": "rzp_test_dssIpr9FNrmmGa",
        "amount": amount * 100,
        "currency": "INR",
        "name": "VMSEbook",
        "description": "Test Transaction",
        "image": "http://localhost:8080/VMSBLOG/images/bmslogos (1).png",
        "order_id": razorpay_order_id,
        "callback_url": "http://localhost:8080/VMSBLOG/paymentservlet",
        "prefill": {
            "name": username,
            "email": userremail,
            "contact": usermobile
        },
        "notes": {
            "address": "Medanipur Narayantola"
        },
        "theme": {
            "color": "#3399cc"
        },
        "handler": function (response) {
            console.log(response); // Log the payment response

            // Prepare payment data to send to the server
            var paymentData = {
                "orderid": orderid,
                "amount": amount,
                "userid": userid,
                "razorpay_payment_id": response.razorpay_payment_id,
                "razorpay_order_id": response.razorpay_order_id,
                "razorpay_signature": response.razorpay_signature
            };

            // Send payment data to the order servle
            fetch('http://localhost:8080/VMSBLOG/paymentdetailsaveservlet', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify(paymentData) // Convert JavaScript object to JSON string
            })
                    .then(res => res.json()) // Expecting JSON response from order servlet
                    .then(data => {
                        console.log("Order Servlet response:", data);
                        if (data.success) {
                            swal("Success!", "Your payment was successful click on continue button", "success");
                            // Redirect to confirmation page or handle success
                            
                            window.location.href = "http://localhost:8080/VMSBLOG/VMS-EBook/payment.jsp?pinidsdsasdkhasdadas=" + response.razorpay_payment_id + "&pasdadasdbajdsadkbc=" + amount + "&ljksdlasdjlaksdjalskd=" + userid + "&adsasdasdmalsdk=" + orderid + "&bookprice=" + bookprice + "&discountprice=" + discountprice + "&bookidbybook="+bookidbybook+"&buybutton="+buybutton;
                        } else {
                            swal("Error", "Payment processing failed on the server side.", "error");
                        }
                    })
                    .catch(error => {
                        console.error("Error sending payment data to the order servlet:", error);
                        swal("Error", "There was an error processing your payment. please copy/write your Order Id and contect to our costumer executive as soon as possible your order id is = <' " + orderid + " '>", "error");
                    });
        }
    };

    var rzp1 = new Razorpay(options);
    rzp1.open();
    console.log(options);
};
