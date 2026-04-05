package com.employeemanagement;

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

@WebServlet("/EditEmployeeServlet")
public class EditEmployeeServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int empId = Integer.parseInt(request.getParameter("emp_id"));
        String firstName = request.getParameter("first_name");
        String lastName = request.getParameter("last_name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String jobTitle = request.getParameter("job_title");
        String deptId = request.getParameter("dept_id");
        String status = request.getParameter("status");

        try {
            Connection con = DBConnection.getConnection();
            String sql = "UPDATE employees SET first_name=?, last_name=?, email=?, phone=?, job_title=?, dept_id=?, status=? WHERE emp_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, firstName);
            ps.setString(2, lastName);
            ps.setString(3, email);
            ps.setString(4, phone);
            ps.setString(5, jobTitle);
            ps.setInt(6, Integer.parseInt(deptId));
            ps.setString(7, status);
            ps.setInt(8, empId);
            ps.executeUpdate();
            con.close();
            response.sendRedirect("employees.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("employees.jsp");
        }
    }
}