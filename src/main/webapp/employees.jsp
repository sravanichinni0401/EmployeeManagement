<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%
    String adminUser = (String) session.getAttribute("admin");
    if (adminUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
  <title>Employee Management - Employees</title>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: Arial; background: #f5f6fa; }
    .navbar { background: #1a237e; padding: 15px 30px; color: white; display: flex; justify-content: space-between; align-items: center; }
    .navbar h2 { font-size: 18px; }
    .navbar a { color: white; text-decoration: none; margin-left: 20px; font-size: 14px; }
    .container { padding: 30px; }
    .top-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
    .top-bar h3 { color: #1a237e; font-size: 20px; }
    .btn-add { background: #1a237e; color: white; padding: 10px 20px; border-radius: 6px; text-decoration: none; font-size: 14px; }
    table { width: 100%; background: white; border-radius: 10px; border-collapse: collapse; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
    th { background: #1a237e; color: white; padding: 13px 15px; text-align: left; font-size: 13px; }
    td { padding: 12px 15px; border-bottom: 1px solid #eee; font-size: 13px; color: #333; }
    tr:hover { background: #f8f9ff; }
    .btn-edit { background: #27ae60; color: white; padding: 5px 12px; border-radius: 4px; text-decoration: none; font-size: 12px; }
    .btn-delete { background: #e74c3c; color: white; padding: 5px 12px; border-radius: 4px; text-decoration: none; font-size: 12px; margin-left: 5px; }
    .btn-salary { background: #f39c12; color: white; padding: 5px 12px; border-radius: 4px; text-decoration: none; font-size: 12px; margin-left: 5px; }
    .status-active { color: #27ae60; font-weight: bold; }
    .status-inactive { color: #e74c3c; font-weight: bold; }
    .search-bar { margin-bottom: 20px; }
    .search-bar input { padding: 10px; width: 300px; border: 1px solid #ddd; border-radius: 6px; font-size: 14px; }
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
      <h3>All Employees</h3>
      <a href="addEmployee.jsp" class="btn-add">+ Add Employee</a>
    </div>
    <div class="search-bar">
      <input type="text" id="searchInput" placeholder="Search employees..." onkeyup="searchTable()" />
    </div>
    <table id="employeeTable">
      <tr>
        <th>ID</th><th>Name</th><th>Email</th><th>Phone</th>
        <th>Job Title</th><th>Department</th><th>Hire Date</th>
        <th>Status</th><th>Actions</th>
      </tr>
      <%
        Connection empCon = com.employeemanagement.DBConnection.getConnection();
        String empSql = "SELECT e.*, d.dept_name FROM employees e LEFT JOIN departments d ON e.dept_id = d.dept_id ORDER BY e.emp_id";
        PreparedStatement empPs = empCon.prepareStatement(empSql);
        ResultSet empRs = empPs.executeQuery();
        while (empRs.next()) {
      %>
      <tr>
        <td><%= empRs.getInt("emp_id") %></td>
        <td><%= empRs.getString("first_name") %> <%= empRs.getString("last_name") %></td>
        <td><%= empRs.getString("email") %></td>
        <td><%= empRs.getString("phone") %></td>
        <td><%= empRs.getString("job_title") %></td>
        <td><%= empRs.getString("dept_name") %></td>
        <td><%= empRs.getDate("hire_date") %></td>
        <td class="status-<%= empRs.getString("status").toLowerCase() %>"><%= empRs.getString("status") %></td>
        <td>
          <a href="editEmployee.jsp?id=<%= empRs.getInt("emp_id") %>" class="btn-edit">Edit</a>
          <a href="DeleteEmployeeServlet?id=<%= empRs.getInt("emp_id") %>" class="btn-delete" onclick="return confirm('Are you sure?')">Delete</a>
          <a href="addSalary.jsp?id=<%= empRs.getInt("emp_id") %>" class="btn-salary">Salary</a>
        </td>
      </tr>
      <% } empCon.close(); %>
    </table>
  </div>
  <script>
    function searchTable() {
      var input = document.getElementById("searchInput").value.toLowerCase();
      var table = document.getElementById("employeeTable");
      var rows = table.getElementsByTagName("tr");
      for (var i = 1; i < rows.length; i++) {
        var row = rows[i];
        var text = row.innerText.toLowerCase();
        row.style.display = text.includes(input) ? "" : "none";
      }
    }
  </script>
</body>
</html>