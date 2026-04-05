package com.employeemanagement;

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

@WebServlet("/AddDepartmentServlet")
public class AddDepartmentServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String deptName = request.getParameter("dept_name");
        String deptLocation = request.getParameter("dept_location");

        try {
            Connection con = DBConnection.getConnection();
            String sql = "INSERT INTO departments (dept_name, dept_location) VALUES (?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, deptName);
            ps.setString(2, deptLocation);
            ps.executeUpdate();
            con.close();
            response.sendRedirect("departments.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("departments.jsp");
        }
    }
}