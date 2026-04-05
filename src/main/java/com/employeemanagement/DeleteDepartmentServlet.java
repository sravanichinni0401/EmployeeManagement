package com.employeemanagement;

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

@WebServlet("/DeleteDepartmentServlet")
public class DeleteDepartmentServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int deptId = Integer.parseInt(request.getParameter("id"));

        try {
            Connection con = DBConnection.getConnection();
            String sql = "DELETE FROM departments WHERE dept_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, deptId);
            ps.executeUpdate();
            con.close();
            response.sendRedirect("departments.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("departments.jsp");
        }
    }
}