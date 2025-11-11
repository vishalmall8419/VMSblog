/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.blog.servlets;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.json.*;
import com.razorpay.*;
import java.io.BufferedReader;

public class paymentservleet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            System.out.println("1111111");
            try {

            } catch (Exception ex) {
                ex.printStackTrace();
            }

        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
  
        RazorpayClient client = null;
        String razorpay_order_id = null;
        try {
            // Retrieve the amount from the request parameters
            String amountParam = request.getParameter("amount");
            int amount = 0 ;
            if (amountParam != null && !amountParam.isEmpty()) {
                try {
                    amount = Integer.parseInt(amountParam) * 100; // Convert to subunits (paise)
                } catch (NumberFormatException e) {
                    System.out.println("Invalid amount format");
                    response.getWriter().append("Invalid amount format");
                    return;
                }
            } else {
                System.out.println("Amount parameter is missing");
                response.getWriter().append("Amount parameter is missing");
                return;
            }

            // Initialize the Razorpay client
            client = new RazorpayClient("rzp_test_dssIpr9FNrmmGa", "DrlsG5su2TDctyNkJ0RSvZaI");

            // Create the order options
            JSONObject options = new JSONObject();
            options.put("amount", amount); // Amount in subunits
            options.put("currency", "INR");
            options.put("receipt", "txn_123456"); // Dummy receipt ID for illustration
            options.put("payment_capture", true);

            System.out.println("Creating order with amount: " + amount);
            Order order = client.orders.create(options);
            razorpay_order_id = order.get("id");

        } catch (Exception ex) {
            ex.printStackTrace();
        }
        response.getWriter().append(razorpay_order_id);
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        System.out.println("44444444");
        RazorpayClient client = null;

        try {
            // Parse the incoming JSON request body
            StringBuilder jsonBuffer = new StringBuilder();
            String line;
            try (BufferedReader reader = request.getReader()) {
                while ((line = reader.readLine()) != null) {
                    jsonBuffer.append(line);
                }
            }

            // Create a JSONObject from the parsed string
            JSONObject requestData = new JSONObject(jsonBuffer.toString());

            // Extract the parameters from the parsed JSON
            String paymentId = requestData.optString("razorpay_payment_id", null);
            String orderId = requestData.optString("razorpay_order_id", null);
            String razorpaySignature = requestData.optString("razorpay_signature", null);
            int amount = requestData.optInt("amount", 0); // Extract the amount

            if (paymentId == null || orderId == null || razorpaySignature == null || amount == 0) {
                response.getWriter().append("Missing required payment parameters or amount is zero");
                return;
            }

            // Now you have the amount, and you can use it for further processing
            System.out.println("Amount: " + amount);

            // Initialize the Razorpay client
            client = new RazorpayClient("rzp_test_dssIpr9FNrmmGa", "K84KQW0saIWaPDc1aftNmNUs");
            String secret = "K84KQW0saIWaPDc1aftNmNUs";

            // Verify the payment signature
            JSONObject options = new JSONObject();
            options.put("razorpay_payment_id", paymentId);
            options.put("razorpay_order_id", orderId);
            options.put("razorpay_signature", razorpaySignature);

            boolean sigres = Utils.verifyPaymentSignature(options, secret);
            if (sigres) {
                System.out.println("Payment successful, amount: " + amount);
                response.getWriter().append("Payment successful");
            } else {
                System.out.println("Payment failed");
                response.getWriter().append("Payment failed");
            }

        } catch (Exception ex) {
            ex.printStackTrace();
            response.getWriter().append("Error processing payment");
        }
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
