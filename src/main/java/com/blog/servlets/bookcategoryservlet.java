package com.blog.servlets;

import com.blog.dao.bookcatdao;
import com.blog.entities.addebookcat;
import com.blog.helper.FactoryProvider;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class bookcategoryservlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            try {

                String categoryname = request.getParameter("categoryname");
                bookcatdao bcdao = new bookcatdao(FactoryProvider.getfactory());
                addebookcat catbyname = bcdao.getbookcategorybyname(categoryname);

                if (catbyname != null) {
                    HttpSession httpsession = request.getSession();
                    httpsession.setAttribute("message", "This category is already available");
                    response.sendRedirect("admin/addbookcat.jsp");
                } else {
                    addebookcat bc = new addebookcat(categoryname);
                    Session hibernatesession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernatesession.beginTransaction();
                    int catid = (int) hibernatesession.save(bc);
                    tx.commit();
                    hibernatesession.close();
                    HttpSession httpsession = request.getSession();
                    httpsession.setAttribute("message", "Congratulation you have added a new category");
                    response.sendRedirect("admin/addbookcat.jsp");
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
