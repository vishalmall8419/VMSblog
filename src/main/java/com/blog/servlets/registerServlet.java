package com.blog.servlets;

import com.blog.dao.userdao;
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
public class registerServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            try {
                // Get current date and time for the filename
                LocalDateTime now = LocalDateTime.now();
                DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMMdd_HHmmss");
                String timestamp = now.format(formatter);

                String regestrationpage = request.getParameter("regestrationpage");

                String Name = request.getParameter("Name");
                String email = request.getParameter("email");
                String oldpassword = request.getParameter("oldpassword");
                String password = request.getParameter("ConfirmPassword");
                String MobileNo = request.getParameter("MobileNo");

                if (regestrationpage.toLowerCase().equals("registeruserpage")) {

//----------------------------------------------register user------------------------------------------------------------------------------------------------------------------------------------
                    Part part = request.getPart("Profileimage");
                    String originalFileName = part.getSubmittedFileName();

                    register reg = new register(Name, email, timestamp + originalFileName, password, MobileNo, "user", "active");
                    Session hibernatesession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernatesession.beginTransaction();
                    int UserId = (int) hibernatesession.save(reg);
                    tx.commit();
                    hibernatesession.close();
                    HttpSession httpsession = request.getSession();
                    httpsession.setAttribute("message", "Congratulations you have sucessfully registered");
                    response.sendRedirect("registration.jsp");

//------------------------- image upload start---------------------------------------------------------------
                    String path = getServletContext().getRealPath("images") + File.separator + "gallery" + File.separator + "userImage" + File.separator + timestamp + originalFileName;
                    FileOutputStream fos = new FileOutputStream(path);
                    InputStream is = part.getInputStream();
                    byte[] data = new byte[is.available()];
                    is.read(data);
                    fos.write(data);
                    fos.close();
                    is.close();

                    //                image upload end
                } else if (regestrationpage.toLowerCase().equals("adduserpage")) {
                    Part part = request.getPart("Profileimage");
                    String originalFileName = part.getSubmittedFileName();
                    register reg = new register(Name, email, timestamp + originalFileName, password, MobileNo, "user", "active");
                    Session hibernatesession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernatesession.beginTransaction();
                    int UserId = (int) hibernatesession.save(reg);
                    tx.commit();
                    hibernatesession.close();
                    HttpSession httpsession = request.getSession();
                    httpsession.setAttribute("message", "Congratulations you have sucessfully added one User");
                    response.sendRedirect("admin/adduser.jsp");

//---------------------------------------------image upload start--------------------------------------------------------------
                    String path = getServletContext().getRealPath("images") + File.separator + "gallery" + File.separator + "userImage" + File.separator + timestamp + originalFileName;
                    FileOutputStream fos = new FileOutputStream(path);
                    InputStream is = part.getInputStream();
                    byte[] data = new byte[is.available()];
                    is.read(data);
                    fos.write(data);
                    fos.close();
                    is.close();

                    //                image upload end
                } else if (regestrationpage.toLowerCase().equals("changeuserpassword")) {

//--------------------------------------------- change password---------------------------------------------------------------------
                    int userid = Integer.parseInt(request.getParameter("userid"));
                    userdao allusertochangepass = new userdao(FactoryProvider.getfactory());
                    register userbyid = allusertochangepass.getuserbyid(userid);

                    if (oldpassword.trim().equals(userbyid.getUserPassword())) {

                        register change = new register(userbyid.getUserId(), userbyid.getUsername(), userbyid.getUseremail(), userbyid.getUserImage(), password, userbyid.getUsermobile(), userbyid.getType(), userbyid.getAccountstatus());

                        Session hibernatesession = FactoryProvider.getfactory().openSession();
                        Transaction tx = hibernatesession.beginTransaction();
                        hibernatesession.saveOrUpdate(change);
                        tx.commit();
                        hibernatesession.close();
                        HttpSession httpsession = request.getSession();
                        httpsession.setAttribute("message", "Congratulations your password has been changed ");
                        response.sendRedirect("admin/profile.jsp");

                    } else {
                        HttpSession httpsession = request.getSession();
                        httpsession.setAttribute("message", "Old Password Does'nt match");
                        response.sendRedirect("admin/profile.jsp");

                    }

                } else if (regestrationpage.toLowerCase().equals("changeuserdetail")) {

//---------------------------------------change detail----------------------------------------------------------------
                    int userid = Integer.parseInt(request.getParameter("userid"));
                    userdao allusertochangepass = new userdao(FactoryProvider.getfactory());
                    register userbyid = allusertochangepass.getuserbyid(userid);

                    if (oldpassword.trim().equals(userbyid.getUserPassword())) {

                        register changedetail = new register(userbyid.getUserId(), Name, email, userbyid.getUserImage(), userbyid.getUserPassword(), MobileNo, userbyid.getType(), userbyid.getAccountstatus());

                        Session hibernatesession = FactoryProvider.getfactory().openSession();
                        Transaction tx = hibernatesession.beginTransaction();
                        hibernatesession.saveOrUpdate(changedetail);
                        tx.commit();
                        hibernatesession.close();
                        HttpSession httpsession = request.getSession();
                        httpsession.setAttribute("message", "Congratulations your details has been changed ( login again to see changes ) ");
                        response.sendRedirect("admin/profile.jsp");

                    } else {
                        HttpSession httpsession = request.getSession();
                        httpsession.setAttribute("message", "Old Password Does'nt match");
                        response.sendRedirect("admin/profile.jsp");

                    }

                } else if (regestrationpage.toLowerCase().equals("changeuserimage")) {

//-------------------------------------change image--------------------------------------------------------------------------------------------------------------
                    int userid = Integer.parseInt(request.getParameter("userid"));
                    userdao allusertochangepass = new userdao(FactoryProvider.getfactory());
                    register userbyid = allusertochangepass.getuserbyid(userid);

                    Part part = request.getPart("Profileimage");
                    String originalFileName = part.getSubmittedFileName();

                    if (oldpassword.trim().equals(userbyid.getUserPassword())) {

                        register changeimage = new register(userbyid.getUserId(), userbyid.getUsername(), userbyid.getUseremail(), timestamp + originalFileName, userbyid.getUserPassword(), userbyid.getUsermobile(), userbyid.getType(), userbyid.getAccountstatus());

                        Session hibernatesession = FactoryProvider.getfactory().openSession();
                        Transaction tx = hibernatesession.beginTransaction();
                        hibernatesession.saveOrUpdate(changeimage);
                        tx.commit();
                        hibernatesession.close();
                        HttpSession httpsession = request.getSession();
                        httpsession.setAttribute("message", "Congratulations your image has been changed ( login again to see changes )");
                        response.sendRedirect("admin/profile.jsp");

//--------------------------- image upload start--------------------------------------------------------------------------------------------
                        String path = getServletContext().getRealPath("images") + File.separator + "gallery" + File.separator + "userImage" + File.separator + timestamp + originalFileName;
                        FileOutputStream fos = new FileOutputStream(path);
                        InputStream is = part.getInputStream();
                        byte[] data = new byte[is.available()];
                        is.read(data);
                        fos.write(data);
                        fos.close();
                        is.close();

                        //                image upload end
//------------------------ to delete old image start ----------------------------------------------------------------------------
                        String filePath = getServletContext().getRealPath("images") + File.separator + "gallery" + File.separator + "userImage" + File.separator + userbyid.getUserImage();

                        File file = new File(filePath);
                        file.exists();
                        file.delete();

//------------------------------ to delete old image end----------------------------------------------------------------------------------
                    } else {
                        HttpSession httpsession = request.getSession();
                        httpsession.setAttribute("message", "Old Password Does'nt match");
                        response.sendRedirect("admin/profile.jsp");

                    }
                } else if (regestrationpage.toLowerCase().equals("changestatus")) {

// --------------------------------change status----------------------------------------------------------------------------------------
                    int userid = Integer.parseInt(request.getParameter("userid"));
                    userdao allusertochangepass = new userdao(FactoryProvider.getfactory());
                    register userbyid = allusertochangepass.getuserbyid(userid);
                    String accountstatus = request.getParameter("accountstatus");

                    register changestatus = new register(userbyid.getUserId(), userbyid.getUsername(), userbyid.getUseremail(), userbyid.getUserImage(), userbyid.getUserPassword(), userbyid.getUsermobile(), userbyid.getType(), accountstatus);

                    Session hibernatesession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernatesession.beginTransaction();
                    hibernatesession.saveOrUpdate(changestatus);
                    tx.commit();
                    hibernatesession.close();
                    HttpSession httpsession = request.getSession();
                    httpsession.setAttribute("message", "Account Status has been changed for " + userbyid.getUsername());
                    response.sendRedirect("admin/userdetail.jsp?userid=" + userid);

                }else if(regestrationpage.toLowerCase().equals("indexpage")){
                    
//----------------------------------------------register user------------------------------------------------------------------------------------------------------------------------------------
                    Part part = request.getPart("Profileimage");
                    String originalFileName = part.getSubmittedFileName();

                    register reg = new register(Name, email, timestamp + originalFileName, password, MobileNo, "user", "active");
                    Session hibernatesession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernatesession.beginTransaction();
                    int UserId = (int) hibernatesession.save(reg);
                    tx.commit();
                    hibernatesession.close();
                    HttpSession httpsession = request.getSession();
                    httpsession.setAttribute("message", "Congratulations you have sucessfully registered");
                    response.sendRedirect("index.jsp");

//------------------------- image upload start---------------------------------------------------------------
                    String path = getServletContext().getRealPath("images") + File.separator + "gallery" + File.separator + "userImage" + File.separator + timestamp + originalFileName;
                    FileOutputStream fos = new FileOutputStream(path);
                    InputStream is = part.getInputStream();
                    byte[] data = new byte[is.available()];
                    is.read(data);
                    fos.write(data);
                    fos.close();
                    is.close();

                    //                image upload end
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
