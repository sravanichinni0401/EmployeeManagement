package com.employeemanagement;

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

@WebServlet("/AddSalaryServlet")
public class AddSalaryServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int empId = Integer.parseInt(request.getParameter("emp_id"));
        double basicSalary = Double.parseDouble(request.getParameter("basic_salary"));
        double allowance = Double.parseDouble(request.getParameter("allowance"));
        double deduction = Double.parseDouble(request.getParameter("deduction"));
        double netSalary = basicSalary + allowance - deduction;

        try {
            Connection con = DBConnection.getConnection();
            String sql = "INSERT INTO salary (emp_id, basic_salary, allowance, deduction, net_salary) VALUES (?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, empId);
            ps.setDouble(2, basicSalary);
            ps.setDouble(3, allowance);
            ps.setDouble(4, deduction);
            ps.setDouble(5, netSalary);
            ps.executeUpdate();
            con.close();
            response.sendRedirect("salary.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("addSalary.jsp?error=1");
        }
    }
}