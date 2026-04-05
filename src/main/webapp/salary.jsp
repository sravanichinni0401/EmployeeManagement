<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%
    String admin = (String) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
  <title>Employee Management - Salary</title>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: Arial; background: #f5f6fa; }
    .navbar { background: #1a237e; padding: 15px 30px; color: white; display: flex; justify-content: space-between; align-items: center; }
    .navbar h2 { font-size: 18px; }
    .navbar a { color: white; text-decoration: none; margin-left: 20px; font-size: 14px; }
    .container { padding: 30px; }
    .top-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
    .top-bar h3 { color: #1a237e; font-size: 20px; }
    table { width: 100%; background: white; border-radius: 10px; border-collapse: collapse; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
    th { background: #1a237e; color: white; padding: 13px 15px; text-align: left; font-size: 13px; }
    td { padding: 12px 15px; border-bottom: 1px solid #eee; font-size: 13px; color: #333; }
    tr:hover { background: #f8f9ff; }
    .net-salary { color: #27ae60; font-weight: bold; }
  </style>
</head>
<body>
  <div class="navbar">
    <h2>Employee Management System</h2>
    <div>
      <a href="dashboard.jsp">Dashboard</a>
      <a href="employees.jsp">Employees</a>
      <a href="departments.jsp">Departments</a>
      <a href="salary.jsp">Salary</a>
      <a href="LogoutServlet">Logout</a>
    </div>
  </div>
  <div class="container">
    <div class="top-bar">
      <h3>Salary Details</h3>
    </div>
    <table>
      <tr>
        <th>Salary ID</th>
        <th>Employee Name</th>
        <th>Basic Salary</th>
        <th>Allowance</th>
        <th>Deduction</th>
        <th>Net Salary</th>
        <th>Pay Date</th>
      </tr>
      <%
        Connection con = com.employeemanagement.DBConnection.getConnection();
        String sql = "SELECT s.*, e.first_name, e.last_name FROM salary s JOIN employees e ON s.emp_id = e.emp_id ORDER BY s.salary_id DESC";
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
      %>
      <tr>
        <td><%= rs.getInt("salary_id") %></td>
        <td><%= rs.getString("first_name") %> <%= rs.getString("last_name") %></td>
        <td>Rs. <%= rs.getDouble("basic_salary") %></td>
        <td>Rs. <%= rs.getDouble("allowance") %></td>
        <td>Rs. <%= rs.getDouble("deduction") %></td>
        <td class="net-salary">Rs. <%= rs.getDouble("net_salary") %></td>
        <td><%= rs.getDate("pay_date") %></td>
      </tr>
      <% } con.close(); %>
    </table>
  </div>
</body>
</html>