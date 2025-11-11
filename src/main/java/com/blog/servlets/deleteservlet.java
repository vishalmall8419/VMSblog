/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.blog.servlets;

import com.blog.dao.blogDao;
import com.blog.dao.bookdao;
import com.blog.dao.categorydao;
import com.blog.dao.contentdao;
import com.blog.dao.subcategorydao;
import com.blog.dao.userdao;
import com.blog.entities.addbook;
import com.blog.entities.addcategory;
import com.blog.entities.addcontent;
import com.blog.entities.addsubcategory;
import com.blog.entities.blog;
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

public class deleteservlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {

            try {
                String place = request.getParameter("place");
                String useroradmin = request.getParameter("page");

                if (place.toLowerCase().equals("viewcategory")) {

                    try {
                        int categoryid = Integer.parseInt(request.getParameter("categoryid"));
                        categorydao getcate = new categorydao(FactoryProvider.getfactory());
                        addcategory delcatbyid = getcate.getcategorybyid(categoryid);

                        Session hibernatesession = FactoryProvider.getfactory().openSession();
                        Transaction tx = hibernatesession.beginTransaction();

                        hibernatesession.delete(delcatbyid);

                        tx.commit();
                        hibernatesession.close();

                        HttpSession httpsession = request.getSession();
                        httpsession.setAttribute("message", "Category Deleted Successfully");
                        if (useroradmin.toLowerCase().equals("admin")) {
                            response.sendRedirect("admin/viewcategory.jsp");
                        } else {
                            response.sendRedirect("userpanel/viewcategory.jsp");
                        }
                    } catch (Exception e) {
                        HttpSession httpsession = request.getSession();
                        httpsession.setAttribute("error", "Could Not Delete because this category is either selected for blog or for sub category");
                        response.sendRedirect("404error.jsp");
                        e.printStackTrace();
                    }
                } else if (place.toLowerCase().equals("viewsubcategory")) {
                    try {
                        int subcategoryid = Integer.parseInt(request.getParameter("subcategoryid"));
                        subcategorydao getsubcate = new subcategorydao(FactoryProvider.getfactory());
                        addsubcategory delsubcatbyid = getsubcate.getsubcategorybyid(subcategoryid);

                        Session hibernatesession = FactoryProvider.getfactory().openSession();
                        Transaction tx = hibernatesession.beginTransaction();

                        hibernatesession.delete(delsubcatbyid);

                        tx.commit();
                        hibernatesession.close();

                        HttpSession httpsession = request.getSession();
                        httpsession.setAttribute("message", "Sub Category Deleted Successfully");
                        if (useroradmin.toLowerCase().equals("admin")) {
                            response.sendRedirect("admin/viewsubcategory.jsp");

                        } else {
                            response.sendRedirect("userpanel/viewsubcategory.jsp");

                        }
                    } catch (Exception e) {
                        HttpSession httpsession = request.getSession();
                        httpsession.setAttribute("error", "Could Not Delete because this Sub category is already selected for a blog");
                        response.sendRedirect("404error.jsp");
                        e.printStackTrace();
                    }

                } else if (place.toLowerCase().equals("viewblog")) {

                    int blogid = Integer.parseInt(request.getParameter("blogid"));

                    blogDao getallblog = new blogDao(FactoryProvider.getfactory());
                    blog delblogbyid = getallblog.getblogbyid(blogid);

                    Session hibernatesession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernatesession.beginTransaction();

                    hibernatesession.delete(delblogbyid);

                    tx.commit();
                    hibernatesession.close();

                    HttpSession httpsession = request.getSession();
                    httpsession.setAttribute("message", "Blog Deleted Successfully");

                    if (useroradmin.equals("admin")) {
                        response.sendRedirect("admin/viewblogs.jsp");

                    } else {
                        response.sendRedirect("userpanel/viewblogs.jsp");

                    }

                } else if (place.toLowerCase().equals("viewuser")) {
                    int userid = Integer.parseInt(request.getParameter("userid"));
                    userdao viewuser = new userdao(FactoryProvider.getfactory());
                    register userbyid = viewuser.getuserbyid(userid);

                    Session hibernatesession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernatesession.beginTransaction();

                    hibernatesession.delete(userbyid);

                    tx.commit();
                    hibernatesession.close();

                    HttpSession httpsession = request.getSession();
                    httpsession.setAttribute("message", "User Deleted Successfully");
                    if (useroradmin.equals("admin")) {

                        response.sendRedirect("admin/viewuser.jsp");
                    } else {

                        response.sendRedirect("userpanel/viewuser.jsp");
                    }

                } else if (place.equalsIgnoreCase("viewcontent")) {
                    int contentid = Integer.parseInt(request.getParameter("contentid"));
                    contentdao cd = new contentdao(FactoryProvider.getfactory());
                    addcontent contentbyid = cd.getcontentbyid(contentid);
                    Session hibernatesession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernatesession.beginTransaction();

                    hibernatesession.delete(contentbyid);

                    tx.commit();
                    hibernatesession.close();

                    HttpSession httpsession = request.getSession();
                    httpsession.setAttribute("message", "Content Deleted Successfully");
                    if (useroradmin.equals("admin")) {
                        response.sendRedirect("admin/viewcontent.jsp");

                    } else {
                        response.sendRedirect("userpanel/viewcontent.jsp");

                    }

                } else if (place.equalsIgnoreCase("viewebook")) {
                    int bookid = Integer.parseInt(request.getParameter("bookid"));
                    bookdao bookdao = new bookdao(FactoryProvider.getfactory());
                    addbook bookbyid = bookdao.getbookbyid(bookid);

                    Session hibernatesession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernatesession.beginTransaction();

                    hibernatesession.delete(bookbyid);

                    tx.commit();
                    hibernatesession.close();

                    HttpSession httpsession = request.getSession();
                    httpsession.setAttribute("message", "Book Deleted Successfully");
                    if (useroradmin.equals("admin")) {
                        response.sendRedirect("admin/ViewEbook.jsp?bookid=" + bookid);
                    } else {
                        response.sendRedirect("userpanel/ViewEbook.jsp?bookid=" + bookid);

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
