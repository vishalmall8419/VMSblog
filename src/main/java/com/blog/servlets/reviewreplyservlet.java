package com.blog.servlets;

import com.blog.dao.bookdao;
import com.blog.dao.userdao;
import com.blog.entities.addbook;
import com.blog.entities.register;
import com.blog.entities.reviewreply;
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

public class reviewreplyservlet extends HttpServlet {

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

                String reply = request.getParameter("replydata");
                int bookid = Integer.parseInt(request.getParameter("bookid"));
                int reviewerid = Integer.parseInt(request.getParameter("reviewerid"));
                int replyerid = Integer.parseInt(request.getParameter("replyerid"));
                HttpSession httpsession = request.getSession();
                if (replyerid == 0) {
                    httpsession.setAttribute("message", "Login first to reply");
                    response.sendRedirect("./login.jsp");
                    return;
                } else {
                    bookdao bdao = new bookdao(FactoryProvider.getfactory());
                    userdao udao = new userdao(FactoryProvider.getfactory());
                    addbook bookbyid = bdao.getbookbyid(bookid);
                    register reviewerbyid = udao.getuserbyid(reviewerid);
                    register replyerbyid = udao.getuserbyid(replyerid);

                    reviewreply allreply = new reviewreply(reply, date, time, bookbyid, reviewerbyid, replyerbyid);

                    Session hibernatesession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernatesession.beginTransaction();
                    int replyid = (int) hibernatesession.save(allreply);
                    tx.commit();
                    hibernatesession.close();
                    httpsession.setAttribute("message", "replyed to " + reviewerbyid.getUsername());
                    response.sendRedirect("VMS-EBook/bookdetail.jsp?bookid=" + bookid);
                    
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
