package com.blog.servlets;
// Make sure this matches your entity class

import com.blog.entities.payment;
import com.blog.helper.FactoryProvider;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.json.JSONObject;  // Import JSONObject for parsing JSON

import java.io.BufferedReader;
import java.io.IOException;
import java.io.PrintWriter;

/**
 * Servlet to save payment details
 */
public class paymentdetailsaveservlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");

        try (PrintWriter out = response.getWriter()) {
            // Read JSON data from the request body
            BufferedReader reader = request.getReader();
            StringBuilder jsonBuffer = new StringBuilder();
            String line;
            while ((line = reader.readLine()) != null) {
                jsonBuffer.append(line);
            }

            // Parse JSON data
            JSONObject jsonObject = new JSONObject(jsonBuffer.toString());
            String orderid = jsonObject.getString("orderid");
            String paymentId = jsonObject.getString("razorpay_payment_id");
            String userId = jsonObject.getString("userid");
            String amount = jsonObject.getString("amount");

            // Create a new Payment instance
            payment paymentDetail = new payment(paymentId, orderid, userId, amount);
            Session hibernateSession = FactoryProvider.getfactory().openSession();
            Transaction transaction = null;

            try {
                // Start transaction
                transaction = hibernateSession.beginTransaction();
                int id = (int) hibernateSession.save(paymentDetail); // Save the Payment object
                transaction.commit();

                // Set success message in the session
                HttpSession httpSession = request.getSession();
                httpSession.setAttribute("message", "Payment Successful");

                // Return a success response
                out.write("{\"success\": true}");
            } catch (Exception e) {
                if (transaction != null) {
                    transaction.rollback();
                }
                e.printStackTrace();
                out.write("{\"success\": false, \"message\": \"Error saving payment details.\"}");
            } finally {
                hibernateSession.close(); // Ensure session is closed
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid request");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Servlet to save payment details";
    }
}
