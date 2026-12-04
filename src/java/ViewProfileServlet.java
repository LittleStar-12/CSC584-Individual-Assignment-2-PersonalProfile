/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author nurna
 */
public class ViewProfileServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        // Create an ArrayList to store all profiles
        ArrayList<ProfileBean> profiles = new ArrayList<>();

        // Retrieve search keyword
        String search = request.getParameter("search");
        String filterBy = request.getParameter("filterBy");
        String filterValue = request.getParameter("filterValue");

        // SQL statement to retrieve all student profiles
        String sql = "SELECT * FROM Profile";

        // Search profiles by Student ID or Name
        if (search != null && !search.trim().isEmpty()) {

            sql = "SELECT * FROM Profile WHERE studentID LIKE ? OR LOWER(name) LIKE ?";

            // Filter profiles by Programme or Hobbies
        } else if (filterValue != null && !filterValue.trim().isEmpty()) {

            if ("programme".equals(filterBy)) {

                sql = "SELECT * FROM Profile WHERE LOWER(programme) LIKE ?";

            } else if ("hobbies".equals(filterBy)) {

                sql = "SELECT * FROM Profile WHERE LOWER(hobbies) LIKE ?";
            }
        }

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {

            // Set the search parameters
            if (search != null && !search.trim().isEmpty()) {

                ps.setString(1, "%" + search.trim() + "%");
                ps.setString(2, "%" + search.trim().toLowerCase() + "%");

            // Set the filter parameter
            } else if (filterValue != null && !filterValue.trim().isEmpty()) {

                if ("programme".equals(filterBy) || "hobbies".equals(filterBy)) {

                    ps.setString(1, "%" + filterValue.trim().toLowerCase() + "%");
                }
            }

            ResultSet rs = ps.executeQuery();

            // Retrieve each record from the database
            while (rs.next()) {

                // Create a ProfileBean object
                ProfileBean profile = new ProfileBean();

                // Store database information in the JavaBean
                profile.setStudentID(rs.getString("studentID"));
                profile.setName(rs.getString("name"));
                profile.setProgramme(rs.getString("programme"));
                profile.setEmail(rs.getString("email"));
                profile.setHobbies(rs.getString("hobbies"));
                profile.setIntroduction(rs.getString("introduction"));

                // Add the profile to the ArrayList
                profiles.add(profile);
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new ServletException("Unable to retrieve profiles.", e);
        }

        // Pass the profile list to viewProfiles.jsp
        request.setAttribute(
                "profiles", profiles);

        // Forward to viewProfiles.jsp
        RequestDispatcher dispatcher
                = request.getRequestDispatcher("viewProfiles.jsp");

        dispatcher.forward(request, response);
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
