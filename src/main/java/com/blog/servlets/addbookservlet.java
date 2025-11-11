/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.blog.servlets;

import com.blog.dao.bookcatdao;
import com.blog.dao.bookdao;
import com.blog.dao.userdao;
import com.blog.entities.addbook;
import com.blog.entities.addebookcat;
import com.blog.entities.register;
import com.blog.helper.FactoryProvider;
import jakarta.servlet.annotation.MultipartConfig;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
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
public class addbookservlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {

            try {
// Get current date and time for the filename
                LocalDateTime now = LocalDateTime.now();
                DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMMdd_HHmmss");
                String timestamp = now.format(formatter);

                String page = request.getParameter("page");

                String EBookName = request.getParameter("EBookName");
                String WriterName = request.getParameter("WriterName");
                String NoofPages = request.getParameter("NoofPages");
                String Price = request.getParameter("Price");
                String Discount = request.getParameter("Discount");
                int Category = Integer.parseInt(request.getParameter("Category"));
                bookcatdao bcdao = new bookcatdao(FactoryProvider.getfactory());
                addebookcat catbyid = bcdao.getbookcategorybyid(Category);
                String Language = request.getParameter("Language");
                String Publisher = request.getParameter("Publisher");
                String Quantity = request.getParameter("Quantity");
                String PageQuality = request.getParameter("PageQuality");
                String AboutThisBook = request.getParameter("AboutThisBook");
                int seller = Integer.parseInt(request.getParameter("seller"));
                userdao alluser = new userdao(FactoryProvider.getfactory());
                register sellerbyid = alluser.getuserbyid(seller);

                if (page.trim().equals("addebook")) {
                    Part part = request.getPart("BookImage");
                    String originalfile = part.getSubmittedFileName();

                    Part partpdf = request.getPart("pdf");
                    String originalfilepdf = partpdf.getSubmittedFileName();
                    addbook books = new addbook(EBookName, WriterName, NoofPages, Price, Discount, Language, Publisher, Quantity, PageQuality, AboutThisBook, timestamp + originalfile, timestamp + originalfilepdf, sellerbyid, catbyid);
                    Session hibernatesession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernatesession.beginTransaction();
                    int ebookid = (int) hibernatesession.save(books);
                    tx.commit();
                    hibernatesession.close();

// Image upload start
                    String path = getServletContext().getRealPath("images") + File.separator + "gallery" + File.separator + "bookimage" + File.separator + timestamp + originalfile;
                    try (FileOutputStream fos = new FileOutputStream(path); InputStream is = part.getInputStream()) {
                        byte[] data = new byte[4096]; // Use a buffer size
                        int bytesRead;
                        while ((bytesRead = is.read(data)) != -1) {
                            fos.write(data, 0, bytesRead);
                        }
                    } catch (IOException e) {
                        throw new ServletException("Error saving image file.", e);
                    }
// Image upload end

// PDF upload start
                    if (!originalfilepdf.endsWith(".pdf")) {
                        throw new ServletException("Only PDF files are allowed.");
                    }

// Define a unique timestamp or identifier if necessary
                    String pdfPath = getServletContext().getRealPath("images") + File.separator + "gallery" + File.separator + "bookpdf" + File.separator + timestamp + originalfilepdf;

                    try (FileOutputStream pdfFos = new FileOutputStream(pdfPath); InputStream pdfIs = partpdf.getInputStream()) { // Use partpdf for the input stream
                        byte[] pdfData = new byte[4096]; // Use a buffer size
                        int bytesRead;
                        while ((bytesRead = pdfIs.read(pdfData)) != -1) {
                            pdfFos.write(pdfData, 0, bytesRead);
                        }
                    } catch (IOException e) {
                        throw new ServletException("Error saving PDF file.", e);
                    }
// PDF upload end

                    HttpSession httpsession = request.getSession();
                    httpsession.setAttribute("message", "Congratulation You have added new book");
                    response.sendRedirect("admin/addebook.jsp");

                } else if (page.trim().equals("editebook")) {
                    int bookid = Integer.parseInt(request.getParameter("bookid"));
                    bookdao bookdao = new bookdao(FactoryProvider.getfactory());
                    addbook bookbyid = bookdao.getbookbyid(bookid);

                    addbook books = new addbook(bookid, EBookName, WriterName, NoofPages, Price, Discount, Language, Publisher, Quantity, PageQuality, AboutThisBook, bookbyid.getImage(), bookbyid.getPdf(), sellerbyid, catbyid);
                    Session hibernatesession = FactoryProvider.getfactory().openSession();
                    Transaction tx = hibernatesession.beginTransaction();
                    hibernatesession.saveOrUpdate(books);
                    tx.commit();
                    hibernatesession.close();

                    HttpSession httpsession = request.getSession();
                    httpsession.setAttribute("message", "Congratulation You have edited book");
                    response.sendRedirect("admin/editbook.jsp?bookid=" + bookid);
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
