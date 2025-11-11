package com.blog.servlets;

import com.blog.dao.categorydao;
import com.blog.dao.subcategorydao;
import com.blog.dao.userdao;
import com.blog.entities.addcategory;
import com.blog.entities.addsubcategory;
import com.blog.entities.blog;
import com.blog.entities.register;
import com.blog.helper.FactoryProvider;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import org.hibernate.Session;
import org.hibernate.Transaction;

@MultipartConfig
public class addblogsservlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {

            try {
                // Get current date and time for the filename
                LocalDateTime now = LocalDateTime.now();
                DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMMdd_HHmmss");
                String timestamp = now.format(formatter);
                DateTimeFormatter formatterfordate = DateTimeFormatter.ofPattern("dd/MMM/yyyy");
                String date = now.format(formatterfordate);
                DateTimeFormatter formatterfortime = DateTimeFormatter.ofPattern("HH:mm:ss");
                String time = now.format(formatterfortime);

//                page 
                String page = request.getParameter("blogpage");

                
                int Bloggerid = Integer.parseInt(request.getParameter("Bloggerid"));

                userdao userbyid = new userdao(FactoryProvider.getfactory());
                register blogger = userbyid.getuserbyid(Bloggerid);

                String BlogTitle = request.getParameter("BlogTitle");
                String BlogBriefDescription = request.getParameter("BlogBriefDescription");
                String blogFullDescription = request.getParameter("blogFullDescription");

                int categoryid = Integer.parseInt(request.getParameter("categoryid"));
                int subcategoryid = Integer.parseInt(request.getParameter("subcategoryid"));

                if (page.toLowerCase().equals("addblogpage")) {

                    Part part = request.getPart("blogimage");
                    String originalFileName = part.getSubmittedFileName();

                    categorydao categorydao = new categorydao(FactoryProvider.getfactory());
                    addcategory categorybyid = categorydao.getcategorybyid(categoryid);

                    subcategorydao subcatdao = new subcategorydao(FactoryProvider.getfactory());
                    addsubcategory subcatbyid = subcatdao.getsubcategorybyid(subcategoryid);

                    blog subcat = new blog(BlogTitle, BlogBriefDescription, blogFullDescription, timestamp + originalFileName, date, time, categorybyid, subcatbyid, blogger);
                    Session hibernateession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernateession.beginTransaction();

                    int blogId = (int) hibernateession.save(subcat);

                    tx.commit();
                    hibernateession.close();

                    //                image upload start
                    String path = getServletContext().getRealPath("images") + File.separator + "gallery" + File.separator + "blogImage" + File.separator + timestamp + originalFileName;
                    FileOutputStream fos = new FileOutputStream(path);
                    InputStream is = part.getInputStream();
                    byte[] data = new byte[is.available()];
                    is.read(data);
                    fos.write(data);
                    fos.close();
                    is.close();

                    //                image upload end
                    HttpSession httpsession = request.getSession();
                    httpsession.setAttribute("message", BlogTitle + " blog saved successfully ");

                    response.sendRedirect("admin/addblogs.jsp?categoryid="+categoryid);

                } else if (page.toLowerCase().equals("editblogpage")) {

                    String image = request.getParameter("blogimage");
                    int blogid = Integer.parseInt(request.getParameter("blogid"));

                    categorydao categorydao = new categorydao(FactoryProvider.getfactory());
                    addcategory categorybyid = categorydao.getcategorybyid(categoryid);

                    subcategorydao subcatdao = new subcategorydao(FactoryProvider.getfactory());
                    addsubcategory subcatbyid = subcatdao.getsubcategorybyid(subcategoryid);

                    blog subcat = new blog(blogid, BlogTitle, BlogBriefDescription, blogFullDescription, image, date, time, categorybyid, subcatbyid, blogger);

                    Session hibernateession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernateession.beginTransaction();

                    hibernateession.saveOrUpdate(subcat);

                    tx.commit();
                    hibernateession.close();

                    HttpSession httpsession = request.getSession();
                    httpsession.setAttribute("message", " This Blog Has Been Edited Successfully ");

                    response.sendRedirect("admin/editblog.jsp?blogid=" + blogid);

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
