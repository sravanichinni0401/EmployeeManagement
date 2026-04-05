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
  <title>Employee Management - Departments</title>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: Arial; background: #f5f6fa; }
    .navbar { background: #1a237e; padding: 15px 30px; color: white; display: flex; justify-content: space-between; align-items: center; }
    .navbar h2 { font-size: 18px; }
    .navbar a { color: white; text-decoration: none; margin-left: 20px; font-size: 14px; }
    .container { padding: 30px; }
    .top-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
    .top-bar h3 { color: #1a237e; font-size: 20px; }
    .content { display: grid; grid-template-columns: 1fr 1fr; gap: 30px; }
    .box { background: white; padding: 25px; border-radius: 10px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
    .box h4 { color: #1a237e; margin-bottom: 20px; font-size: 16px; border-bottom: 2px solid #1a237e; padding-bottom: 8px; }
    table { width: 100%; border-collapse: collapse; }
    th { background: #1a237e; color: white; padding: 10px; text-align: left; font-size: 13px; }
    td { padding: 10px; border-bottom: 1px solid #eee; font-size: 13px; }
    label { font-size: 13px; color: #555; margin-bottom: 5px; font-weight: bold; display: block; }
    input { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 6px; font-size: 14px; margin-bottom: 15px; }
    .btn-submit { background: #1a237e; color: white; padding: 10px 25px; border: none; border-radius: 6px; font-size: 14px; cursor: pointer; }
    .btn-delete { background: #e74c3c; color: white; padding: 4px 10px; border-radius: 4px; text-decoration: none; font-size: 12px; }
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
      <h3>Department Management</h3>
    </div>
    <div class="content">
      <div class="box">
        <h4>All Departments</h4>
        <table>
          <tr>
            <th>ID</th>
            <th>Department</th>
            <th>Location</th>
            <th>Action</th>
          </tr>
          <%
            Connection con = com.employeemanagement.DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM departments");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
          %>
          <tr>
            <td><%= rs.getInt("dept_id") %></td>
            <td><%= rs.getString("dept_name") %></td>
            <td><%= rs.getString("dept_location") %></td>
            <td><a href="DeleteDepartmentServlet?id=<%= rs.getInt("dept_id") %>" class="btn-delete" onclick="return confirm('Are you sure?')">Delete</a></td>
          </tr>
          <% } con.close(); %>
        </table>
      </div>
      <div class="box">
        <h4>Add New Department</h4>
        <form action="AddDepartmentServlet" method="post">
          <label>Department Name</label>
          <input type="text" name="dept_name" placeholder="Enter department name" required />
          <label>Location</label>
          <input type="text" name="dept_location" placeholder="Enter location" />
          <button type="submit" class="btn-submit">Add Department</button>
        </form>
      </div>
    </div>
  </div>
</body>
</html>