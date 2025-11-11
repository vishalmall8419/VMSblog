package com.blog.servlets;

import com.blog.dao.bookdao;
import com.blog.dao.paymentdao;
import com.blog.dao.userdao;
import com.blog.entities.addbook;
import com.blog.entities.orders;
import com.blog.entities.payment;
import com.blog.entities.register;
import com.blog.helper.FactoryProvider;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.io.IOException;
import java.io.PrintWriter;

public class orderservlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        try (PrintWriter out = response.getWriter()) {
            userdao udao = new userdao(FactoryProvider.getfactory());
            bookdao bodao = new bookdao(FactoryProvider.getfactory());
            paymentdao paydao = new paymentdao(FactoryProvider.getfactory());

            String buybutton = request.getParameter("buybutton");

            String orderid = request.getParameter("orderid");
            int userid = Integer.parseInt(request.getParameter("userid"));
            register userbyid = udao.getuserbyid(userid);

            String paymentidstring = request.getParameter("paymentid");
            payment payveryfy = paydao.getdataorderidandpaymentid(orderid, paymentidstring);
            if (payveryfy == null) {
                HttpSession httpSession = request.getSession();
                httpSession.setAttribute("error", "Payment ID error. Please contact admin.");
                response.sendRedirect("404error.jsp");
                return;
            }

            if (buybutton != null) {
                int bookid = Integer.parseInt(request.getParameter("bookid"));
                addbook bookbyid = bodao.getbookbyid(bookid);
                Session hibernatession = FactoryProvider.getfactory().openSession();
                Transaction tx = hibernatession.beginTransaction();
                // Get the current quantity as a string and parse it
                int currentquantity = Integer.parseInt(bookbyid.getQuantity());
                if (currentquantity > 0) {
                    int updatedquantity = currentquantity - 1; // Reduce by 1

                    // Update the quantity in the book object
                    bookbyid.setQuantity(String.valueOf(updatedquantity)); // Set the new quantity as a string
                    hibernatession.update(bookbyid); // Update the book in the database
                } else {
                    throw new Exception("Insufficient stock for book ID: " + bookid);
                }
                orders ord = new orders(orderid, userbyid, bookbyid, payveryfy);
                hibernatession.save(ord);
                tx.commit();
                hibernatession.close();
            } else {
                int totalbookinyourcart = Integer.parseInt(request.getParameter("totalbookinyourcart"));

                try (Session hibernatesession = FactoryProvider.getfactory().openSession()) {
                    Transaction tx = hibernatesession.beginTransaction();

                    for (int i = 0; i < totalbookinyourcart; i++) {
                        int bookid = Integer.parseInt(request.getParameter("bookid" + i));
                        addbook bookbyid = bodao.getbookbyid(bookid);

                        // Get the current quantity as a string and parse it
                        int currentquantity = Integer.parseInt(bookbyid.getQuantity());
                        if (currentquantity > 0) {
                            int updatedquantity = currentquantity - 1; // Reduce by 1

                            // Update the quantity in the book object
                            bookbyid.setQuantity(String.valueOf(updatedquantity)); // Set the new quantity as a string
                            hibernatesession.update(bookbyid); // Update the book in the database
                        } else {
                            throw new Exception("Insufficient stock for book ID: " + bookid);
                        }

                        // Create an orders object and save it
                        orders ord = new orders(orderid, userbyid, bookbyid, payveryfy);
                        hibernatesession.save(ord);
                    }
                    tx.commit();
                } catch (Exception e) {
                    e.printStackTrace();
                    // Handle specific error scenarios if needed
                }
            }
            HttpSession httpsession = request.getSession();
            httpsession.setAttribute("message", "Order completed successfully.");
            response.sendRedirect("VMS-EBook/thanks.jsp?paymentid=" + paymentidstring + "&orderid=" + orderid);

        } catch (Exception e) {
            e.printStackTrace();
            HttpSession httpSession = request.getSession();
            httpSession.setAttribute("error", e);
            response.sendRedirect("404error.jsp");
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
        return "Order processing servlet";
    }
}
