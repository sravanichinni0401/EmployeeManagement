package com.employeemanagement;

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

@WebServlet("/DeleteEmployeeServlet")
public class DeleteEmployeeServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int empId = Integer.parseInt(request.getParameter("id"));

        try {
            Connection con = DBConnection.getConnection();
            // First delete salary records
            String sql1 = "DELETE FROM salary WHERE emp_id=?";
            PreparedStatement ps1 = con.prepareStatement(sql1);
            ps1.setInt(1, empId);
            ps1.executeUpdate();

            // Then delete employee
            String sql2 = "DELETE FROM employees WHERE emp_id=?";
            PreparedStatement ps2 = con.prepareStatement(sql2);
            ps2.setInt(1, empId);
            ps2.executeUpdate();

            con.close();
            response.sendRedirect("employees.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("employees.jsp");
        }
    }
}