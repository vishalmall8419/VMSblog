package com.blog.servlets;

import com.blog.dao.blogDao;
import com.blog.dao.categorydao;
import com.blog.dao.contentdao;
import com.blog.dao.subcategorydao;
import com.blog.entities.addcategory;
import com.blog.entities.addcontent;
import com.blog.entities.addsubcategory;
import com.blog.entities.blog;
import com.blog.helper.FactoryProvider;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.Transaction;

@MultipartConfig
public class addcontentservlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {

            try {

                categorydao catdao = new categorydao(FactoryProvider.getfactory());
                subcategorydao subcatdao = new subcategorydao(FactoryProvider.getfactory());
                blogDao bldao = new blogDao(FactoryProvider.getfactory());
                List<addcategory> allcat = catdao.getcategory();
                List<addsubcategory> allsubcat = subcatdao.getsubcategory();
                List<blog> allblog = bldao.getblogs();

                // Get current date and time for the filename
                LocalDateTime now = LocalDateTime.now();
                DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMMdd_HHmmss");
                String timestamp = now.format(formatter);
                DateTimeFormatter formatterfordate = DateTimeFormatter.ofPattern("dd/MMM/yyyy");
                String date = now.format(formatterfordate);
                DateTimeFormatter formatterfortime = DateTimeFormatter.ofPattern("HH:mm:ss");
                String time = now.format(formatterfortime);

                
                String contentpage = request.getParameter("contentpage");
                String contenheading = request.getParameter("contenheading");
                String ContentDescription = request.getParameter("ContentDescription");

                if (contentpage.trim().equalsIgnoreCase("addcontentpage")) {
                    int blogid = Integer.parseInt(request.getParameter("blogid"));
                    blog blogbyid = bldao.getblogbyid(blogid);

                    addcontent content = new addcontent(date, time, contenheading, ContentDescription, blogbyid);
                    Session hibernatesession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernatesession.beginTransaction();
                    int contentId = (int) hibernatesession.save(content);
                    tx.commit();
                    hibernatesession.close();

//                    getting active subcategory by blog id
                    int activesubcat = 0;
                    for (addcategory cat : allcat) {
                        for (addsubcategory subcat : allsubcat) {
                            for (blog blog : allblog) {
                                if (blog.getAddcategoryinblog().getCategoryid() == cat.getCategoryid() && blog.getAddsubcategoryinblog().getSubcategoryid() == subcat.getSubcategoryid()) {
                                    if (blogid == blog.getBlogId()) {
                                        activesubcat = subcat.getSubcategoryid();
                                    }
                                }
                            }
                        }
                    }

                    HttpSession httpsession = request.getSession();
                    httpsession.setAttribute("message", "Content added in " + blogbyid.getBlogtitle());
                    response.sendRedirect("admin/addcontent.jsp?subcategoryid=" + activesubcat);

//                    content edit
                } else if (contentpage.trim().equalsIgnoreCase("editcontent")) {
                    int blogid = Integer.parseInt(request.getParameter("blogid"));
                    blog blogbyid = bldao.getblogbyid(blogid);
                    int contentid = Integer.parseInt(request.getParameter("contentid"));
                    addcontent contentedit = new addcontent(contentid, date, time, contenheading, ContentDescription, blogbyid);
                    Session hibernatesession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernatesession.beginTransaction();
                    hibernatesession.saveOrUpdate(contentedit);
                    tx.commit();
                    hibernatesession.close();

                    HttpSession httpsession = request.getSession();
                    httpsession.setAttribute("message", "Content edited sucessfully");
                    response.sendRedirect("admin/editcontent.jsp?contentid=" + contentid);

                } else if (contentpage.trim().equalsIgnoreCase("addimage")) {

                    int blogid = Integer.parseInt(request.getParameter("blogid"));
                    blog blogbyid = bldao.getblogbyid(blogid);
                    int contentid = Integer.parseInt(request.getParameter("contentid"));
                    Part part = request.getPart("addimage");
                    String originalFileName = part.getSubmittedFileName();
                    contentdao cd = new contentdao(FactoryProvider.getfactory());
                    addcontent contentbyid = cd.getcontentbyid(contentid);

                    addcontent contentedit = new addcontent(contentid, contentbyid.getContentdate(), contentbyid.getContenttime(),timestamp+originalFileName, contentbyid.getContentHeading(), contentbyid.getContentdescription(), blogbyid);
                    Session hibernatesession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernatesession.beginTransaction();
                    hibernatesession.saveOrUpdate(contentedit);
                    tx.commit();
                    hibernatesession.close();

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
                    httpsession.setAttribute("message", "Image added sucessfully");
                    response.sendRedirect("admin/addcontentimage.jsp?contentid=" + contentid);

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
