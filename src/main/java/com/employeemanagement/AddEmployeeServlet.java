package com.employeemanagement;

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

@WebServlet("/AddEmployeeServlet")
public class AddEmployeeServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String firstName = request.getParameter("first_name");
        String lastName = request.getParameter("last_name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String jobTitle = request.getParameter("job_title");
        String deptId = request.getParameter("dept_id");
        String hireDate = request.getParameter("hire_date");

        try {
            Connection con = DBConnection.getConnection();
            String sql = "INSERT INTO employees (first_name, last_name, email, phone, job_title, dept_id, hire_date) VALUES (?,?,?,?,?,?,TO_DATE(?,'YYYY-MM-DD'))";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, firstName);
            ps.setString(2, lastName);
            ps.setString(3, email);
            ps.setString(4, phone);
            ps.setString(5, jobTitle);
            ps.setInt(6, Integer.parseInt(deptId));
            ps.setString(7, hireDate);
            ps.executeUpdate();
            con.close();
            response.sendRedirect("employees.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("addEmployee.jsp?error=1");
        }
    }
}