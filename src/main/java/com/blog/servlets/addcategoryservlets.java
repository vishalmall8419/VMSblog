package com.blog.servlets;

import com.blog.dao.userdao;
import com.blog.entities.addcategory;
import com.blog.entities.register;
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

public class addcategoryservlets extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {

            try {

                String page = request.getParameter("catpage");

                
                String categoryname = request.getParameter("CategoryName");
                String CategorySubject = request.getParameter("CategorySubject");
                String CategoryDescription = request.getParameter("CategoryDescription");
                int categorizerid = Integer.parseInt(request.getParameter("categorizer"));
                userdao userbyid = new userdao(FactoryProvider.getfactory());
                register categorizer =  userbyid.getuserbyid(categorizerid);

                if (page.toLowerCase().equals("addcatpage")) {

                    addcategory category = new addcategory(categoryname, CategorySubject, CategoryDescription,categorizer);
                    Session hibernateSession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernateSession.beginTransaction();
                    int categoryid = (int) hibernateSession.save(category);
                    tx.commit();
                    hibernateSession.close();

                    HttpSession httpSession = request.getSession();
                    httpSession.setAttribute("message", categoryname + " Category added succesfully");
                    response.sendRedirect("admin/addcategory.jsp");

                } else if (page.toLowerCase().equals("editcatpage")) {

//edit category
                    int editcatid = Integer.parseInt(request.getParameter("editcatid"));
                    
                    addcategory category = new addcategory(editcatid, categoryname, CategorySubject.trim(), CategoryDescription.trim(),categorizer);
                    Session hibernateSession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernateSession.beginTransaction();
                    hibernateSession.saveOrUpdate(category);
                    tx.commit();
                    hibernateSession.close();
                    HttpSession httpSession = request.getSession();
                    httpSession.setAttribute("message", " Category edited succesfully");
                    response.sendRedirect("admin/editcategory.jsp?catid="+editcatid);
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

  
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }


    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
