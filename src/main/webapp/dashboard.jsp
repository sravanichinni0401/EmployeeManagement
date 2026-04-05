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
  <title>Employee Management - Dashboard</title>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: Arial; background: #f5f6fa; }
    .navbar { background: #1a237e; padding: 15px 30px; color: white; display: flex; justify-content: space-between; align-items: center; }
    .navbar h2 { font-size: 18px; }
    .navbar a { color: white; text-decoration: none; margin-left: 20px; font-size: 14px; }
    .navbar a:hover { text-decoration: underline; }
    .container { padding: 30px; }
    .welcome { font-size: 20px; color: #1a237e; margin-bottom: 25px; font-weight: bold; }
    .stats { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; margin-bottom: 30px; }
    .stat-card { background: white; padding: 25px; border-radius: 10px; text-align: center; box-shadow: 0 2px 8px rgba(0,0,0,0.1); border-left: 5px solid #1a237e; }
    .stat-card h2 { font-size: 40px; color: #1a237e; }
    .stat-card p { color: #888; margin-top: 5px; font-size: 14px; }
    .stat-card.green { border-left-color: #27ae60; }
    .stat-card.green h2 { color: #27ae60; }
    .stat-card.red { border-left-color: #e74c3c; }
    .stat-card.red h2 { color: #e74c3c; }
    .stat-card.orange { border-left-color: #f39c12; }
    .stat-card.orange h2 { color: #f39c12; }
    .quick-links { display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; }
    .quick-link { background: white; padding: 25px; border-radius: 10px; text-align: center; box-shadow: 0 2px 8px rgba(0,0,0,0.1); text-decoration: none; color: #333; transition: transform 0.2s; }
    .quick-link:hover { transform: translateY(-3px); box-shadow: 0 5px 15px rgba(0,0,0,0.2); }
    .quick-link h3 { color: #1a237e; margin-bottom: 8px; }
    .quick-link p { font-size: 13px; color: #888; }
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
    <p class="welcome">Welcome, <%= admin %>! Here is your overview.</p>
    <%
      Connection con = com.employeemanagement.DBConnection.getConnection();

      PreparedStatement ps1 = con.prepareStatement("SELECT COUNT(*) FROM employees");
      ResultSet rs1 = ps1.executeQuery(); rs1.next();
      int totalEmp = rs1.getInt(1);

      PreparedStatement ps2 = con.prepareStatement("SELECT COUNT(*) FROM employees WHERE status='Active'");
      ResultSet rs2 = ps2.executeQuery(); rs2.next();
      int activeEmp = rs2.getInt(1);

      PreparedStatement ps3 = con.prepareStatement("SELECT COUNT(*) FROM employees WHERE status='Inactive'");
      ResultSet rs3 = ps3.executeQuery(); rs3.next();
      int inactiveEmp = rs3.getInt(1);

      PreparedStatement ps4 = con.prepareStatement("SELECT COUNT(*) FROM departments");
      ResultSet rs4 = ps4.executeQuery(); rs4.next();
      int totalDept = rs4.getInt(1);

      con.close();
    %>
    <div class="stats">
      <div class="stat-card">
        <h2><%= totalEmp %></h2>
        <p>Total Employees</p>
      </div>
      <div class="stat-card green">
        <h2><%= activeEmp %></h2>
        <p>Active Employees</p>
      </div>
      <div class="stat-card red">
        <h2><%= inactiveEmp %></h2>
        <p>Inactive Employees</p>
      </div>
      <div class="stat-card orange">
        <h2><%= totalDept %></h2>
        <p>Departments</p>
      </div>
    </div>
    <div class="quick-links">
      <a href="addEmployee.jsp" class="quick-link">
        <h3>Add Employee</h3>
        <p>Add a new employee to the system</p>
      </a>
      <a href="employees.jsp" class="quick-link">
        <h3>View Employees</h3>
        <p>View and manage all employees</p>
      </a>
      <a href="salary.jsp" class="quick-link">
        <h3>Salary Management</h3>
        <p>Manage employee salaries</p>
      </a>
    </div>
  </div>
</body>
</html>