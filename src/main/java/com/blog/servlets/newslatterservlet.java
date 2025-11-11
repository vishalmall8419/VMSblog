/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.blog.servlets;

import com.blog.dao.newslatterDao;
import com.blog.entities.newslatter;
import com.blog.helper.FactoryProvider;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class newslatterservlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {

            try {

                String page = request.getParameter("nspage");
                String newslatteremail = request.getParameter("subscribeemail");

                newslatterDao ndao = new newslatterDao(FactoryProvider.getfactory());
                newslatter uniqemail = ndao.getnewslatterbyemail(newslatteremail);
                if (uniqemail != null) {
                    if (page.equals("indexpage")) {
                        HttpSession httpsession = request.getSession();
                        httpsession.setAttribute("message", "you have already subscribed to our newslatter");
                        response.sendRedirect("index.jsp");
                    } else {
                        HttpSession httpsession = request.getSession();
                        httpsession.setAttribute("message", "you have already subscribed to our newslatter");
                        response.sendRedirect("topics-detail.jsp");
                    }
                } else {
                    newslatter newslat = new newslatter(newslatteremail);
                    Session hibernatesession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernatesession.beginTransaction();
                    int newslatterId = (int) hibernatesession.save(newslat);
                    tx.commit();
                    hibernatesession.close();

                    if (page.equals("indexpage")) {
                        HttpSession httpsession = request.getSession();
                        httpsession.setAttribute("message", "Congratulations you have subscribed to our newslatter");
                        response.sendRedirect("index.jsp");
                    } else {
                        HttpSession httpsession = request.getSession();
                        httpsession.setAttribute("message", "Congratulations you have subscribed to our newslatter");
                        response.sendRedirect("topics-detail.jsp");
                    }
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
