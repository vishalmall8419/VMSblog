/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.blog.servlets;

import com.blog.dao.bookdao;
import com.blog.dao.userdao;
import com.blog.entities.addbook;
import com.blog.entities.bookrateandreview;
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
import org.hibernate.Session;
import org.hibernate.Transaction;

/**
 *
 * @author vmall
 */
public class rateservlet extends HttpServlet {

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

                int rating = Integer.parseInt(request.getParameter("rating"));
                
                String title = request.getParameter("title");
                
                String review = request.getParameter("review");
                
                int rater = Integer.parseInt(request.getParameter("rater"));
                userdao usdao = new userdao(FactoryProvider.getfactory());
                register userbyid = usdao.getuserbyid(rater);
                
                int bookrateandreview = Integer.parseInt(request.getParameter("bookrateandreview"));
                bookdao bdao = new bookdao(FactoryProvider.getfactory());
                addbook bookbyid = bdao.getbookbyid(bookrateandreview);

                bookrateandreview rate = new bookrateandreview(rating, title, review, userbyid, bookbyid,date, time);
                Session hibernatesession = FactoryProvider.getfactory().openSession();
                Transaction tx = hibernatesession.beginTransaction();
                int rateid = (int) hibernatesession.save(rate);
                tx.commit();
                hibernatesession.close();

                HttpSession httpsession = request.getSession();
                httpsession.setAttribute("message", "Rated Sucessfully");
               response.sendRedirect("VMS-EBook/bookdetail.jsp?bookid=" + bookrateandreview);
                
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
