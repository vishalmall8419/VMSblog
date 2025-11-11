package com.blog.servlets;

import com.blog.dao.bookdao;
import com.blog.dao.cartdao;
import com.blog.dao.userdao;
import com.blog.entities.addbook;
import com.blog.entities.cart;
import com.blog.entities.register;
import com.blog.helper.FactoryProvider;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class cartservlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            try {
                // Get current date and time for the filename
                LocalDateTime now = LocalDateTime.now();
                DateTimeFormatter formatterfordate = DateTimeFormatter.ofPattern("dd/MMM/yyyy");
                String date = now.format(formatterfordate);
                DateTimeFormatter formatterfortime = DateTimeFormatter.ofPattern("HH:mm:ss");
                String time = now.format(formatterfortime);

                String aadOrRemove = request.getParameter("action");
                String addformdetail = request.getParameter("addformdetail");

                if (aadOrRemove.equals("add")) {
                    int Bookid = Integer.parseInt(request.getParameter("bookid"));
                    int buyer = Integer.parseInt(request.getParameter("buyer"));

//                 Check if the buyer is logged in (buyer == 0 means not logged in)
                    if (buyer == 0) {

                        HttpSession httpsession = request.getSession();
                        httpsession.setAttribute("message", "Login First to add item to cart");
                        if (addformdetail == null) {
                            response.sendRedirect("VMS-EBook/index.jsp");
                        } else {
                          response.sendRedirect("VMS-EBook/bookdetail.jsp?bookid=" + Bookid);
                        }
                    } else {
                        // Retrieve buyer and book details from the database
                        userdao alluser = new userdao(FactoryProvider.getfactory());
                        register buyerbyid = alluser.getuserbyid(buyer);
                        bookdao allbook = new bookdao(FactoryProvider.getfactory());
                        addbook bookbyid = allbook.getbookbyid(Bookid);

                        // Check if the buyer already has this book in their cart
                        cartdao cartdao = new cartdao(FactoryProvider.getfactory());

                        cart uniqebuyer = cartdao.getcartbybuyerandbookid(buyer, Bookid); // Check if the specific buyer has this book in their cart

                        // If the buyer already has this book in their cart, show a message
                        if (uniqebuyer != null) {
                            HttpSession httpsession = request.getSession();
                            httpsession.setAttribute("message", "You already have this book in your cart");
                            if (addformdetail == null) {
                                response.sendRedirect("VMS-EBook/index.jsp");
                            } else {
                            response.sendRedirect("VMS-EBook/bookdetail.jsp?bookid=" + Bookid);
                            }
                        } else {
                            // Allow the buyer to add the book to their cart
                            cart cartitem = new cart(date, time, bookbyid, buyerbyid);
                            Session hibernatesession = FactoryProvider.getfactory().openSession();
                            Transaction tx = hibernatesession.beginTransaction();

                            // Save the new cart item to the database
                            int cartid = (int) hibernatesession.save(cartitem);
                            tx.commit();
                            hibernatesession.close();

                            // Send success message and redirect
                            HttpSession httpsession = request.getSession();
                            httpsession.setAttribute("message", "Item successfully added to your cart");
                            if (addformdetail == null) {
                                response.sendRedirect("VMS-EBook/index.jsp");
                            } else {
                                response.sendRedirect("VMS-EBook/bookdetail.jsp?bookid=" + Bookid);
                            }
                        }
                    }
                } else {
                    int cartid = Integer.parseInt(request.getParameter("cartbookid"));
                    cartdao cartdao = new cartdao(FactoryProvider.getfactory());
                    cart deletecartid = cartdao.getcartitembyid(cartid);
                    Session hibernatesession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernatesession.beginTransaction();
                    hibernatesession.delete(deletecartid);
                    tx.commit();
                    hibernatesession.close();
                    // Send success message and redirect
                    HttpSession httpsession = request.getSession();
                    httpsession.setAttribute("message", "Item removed form your cart");
                    response.sendRedirect("VMS-EBook/cart.jsp");
                }

            } catch (Exception e) {
                e.printStackTrace();
            }

        }
    }

// <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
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
