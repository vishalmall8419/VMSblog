package com.blog.servlets;

import com.blog.dao.categorydao;
import com.blog.dao.userdao;
import com.blog.entities.addcategory;
import com.blog.entities.addsubcategory;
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
public class addsubcategoryservlets extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {

            try {
                // Get current date and time for the filename
                LocalDateTime now = LocalDateTime.now();
                DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMMdd_HHmmss");
                String timestamp = now.format(formatter);

//                page

                String page = request.getParameter("subcatpage");
                String Title = request.getParameter("Title");
                String BriefDescription = request.getParameter("BriefDescription");
                String FullDescription = request.getParameter("FullDescription");
                int categoryid = Integer.parseInt(request.getParameter("categoryid"));
                
                categorydao categorydao = new categorydao(FactoryProvider.getfactory());
                addcategory categorybyid = categorydao.getcategorybyid(categoryid);

               int subcategorizerid = Integer.parseInt(request.getParameter("subcategorizer"));
                userdao userbyid = new userdao(FactoryProvider.getfactory());
                register subcategorizer =  userbyid.getuserbyid(subcategorizerid);

                if (page.toLowerCase().equals("addsubcatpage")) {
                    Part part = request.getPart("Image");
                    String originalFileName = part.getSubmittedFileName();

                    addsubcategory sub = new addsubcategory(Title, BriefDescription, FullDescription, timestamp + originalFileName, categorybyid,subcategorizer);

                    Session hibernatesession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernatesession.beginTransaction();

                    int id = (int) hibernatesession.save(sub);

                    tx.commit();
                    hibernatesession.close();

                    //                image upload start
                    String path = getServletContext().getRealPath("images") + File.separator + "gallery" + File.separator + "SubCategoryImage" + File.separator + timestamp + originalFileName;
                    FileOutputStream fos = new FileOutputStream(path);
                    InputStream is = part.getInputStream();
                    byte[] data = new byte[is.available()];
                    is.read(data);
                    fos.write(data);
                    fos.close();
                    is.close();

                    //                image upload ends
                    HttpSession httpsession = request.getSession();
                    httpsession.setAttribute("message", "Congratulations you have added " + Title.toLowerCase() + " as a subcategory ");
                    response.sendRedirect("admin/addsubcategory.jsp");

                } else if (page.toLowerCase().equals("editsubcatpage")) {
                    int editsubcatid = Integer.parseInt(request.getParameter("editsubcatid"));
                    String image = request.getParameter("Image");
                    addsubcategory subcat = new addsubcategory(editsubcatid, Title, BriefDescription.trim(), FullDescription.trim(), image, categorybyid,subcategorizer);
                    Session hibernatesession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernatesession.beginTransaction();

                    hibernatesession.saveOrUpdate(subcat);

                    tx.commit();
                    hibernatesession.close();

                    HttpSession httpsession = request.getSession();
                    httpsession.setAttribute("message", "Congratulations you have edited this subcategory ");
                    response.sendRedirect("admin/editsubcategory.jsp?subcatid=" + editsubcatid);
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
