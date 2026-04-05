<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%
    String admin = (String) session.getAttribute("admin");
    if (admin == null) { response.sendRedirect("login.jsp"); return; }
    int empId = Integer.parseInt(request.getParameter("id"));
    Connection con = com.employeemanagement.DBConnection.getConnection();
    PreparedStatement ps = con.prepareStatement("SELECT * FROM employees WHERE emp_id=?");
    ps.setInt(1, empId);
    ResultSet rs = ps.executeQuery();
    rs.next();
%>
<!DOCTYPE html>
<html>
<head>
  <title>Employee Management - Edit Employee</title>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: Arial; background: #f5f6fa; }
    .navbar { background: #1a237e; padding: 15px 30px; color: white; display: flex; justify-content: space-between; align-items: center; }
    .navbar h2 { font-size: 18px; }
    .navbar a { color: white; text-decoration: none; margin-left: 20px; font-size: 14px; }
    .container { padding: 30px; max-width: 700px; margin: 0 auto; }
    .box { background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
    .box h3 { color: #1a237e; margin-bottom: 25px; font-size: 18px; border-bottom: 2px solid #1a237e; padding-bottom: 10px; }
    .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 15px; }
    .form-group { display: flex; flex-direction: column; }
    label { font-size: 13px; color: #555; margin-bottom: 5px; font-weight: bold; }
    input, select { padding: 10px; border: 1px solid #ddd; border-radius: 6px; font-size: 14px; }
    input:focus, select:focus { outline: none; border-color: #1a237e; }
    .btn-submit { background: #27ae60; color: white; padding: 12px 30px; border: none; border-radius: 6px; font-size: 15px; cursor: pointer; margin-top: 10px; }
    .btn-back { background: #888; color: white; padding: 12px 30px; border-radius: 6px; font-size: 15px; text-decoration: none; margin-left: 10px; }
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
    <div class="box">
      <h3>Edit Employee</h3>
      <form action="EditEmployeeServlet" method="post">
        <input type="hidden" name="emp_id" value="<%= empId %>" />
        <div class="form-row">
          <div class="form-group">
            <label>First Name</label>
            <input type="text" name="first_name" value="<%= rs.getString("first_name") %>" required />
          </div>
          <div class="form-group">
            <label>Last Name</label>
            <input type="text" name="last_name" value="<%= rs.getString("last_name") %>" required />
          </div>
        </div>
        <div class="form-row">
          <div class="form-group">
            <label>Email</label>
            <input type="email" name="email" value="<%= rs.getString("email") %>" required />
          </div>
          <div class="form-group">
            <label>Phone</label>
            <input type="text" name="phone" value="<%= rs.getString("phone") %>" />
          </div>
        </div>
        <div class="form-row">
          <div class="form-group">
            <label>Job Title</label>
            <input type="text" name="job_title" value="<%= rs.getString("job_title") %>" required />
          </div>
          <div class="form-group">
            <label>Status</label>
            <select name="status">
              <option value="Active" <%= rs.getString("status").equals("Active") ? "selected" : "" %>>Active</option>
              <option value="Inactive" <%= rs.getString("status").equals("Inactive") ? "selected" : "" %>>Inactive</option>
            </select>
          </div>
        </div>
        <div class="form-row">
          <div class="form-group">
            <label>Department</label>
            <select name="dept_id" required>
              <%
                PreparedStatement ps2 = con.prepareStatement("SELECT * FROM departments");
                ResultSet rs2 = ps2.executeQuery();
                while (rs2.next()) {
                  String selected = rs2.getInt("dept_id") == rs.getInt("dept_id") ? "selected" : "";
              %>
              <option value="<%= rs2.getInt("dept_id") %>" <%= selected %>><%= rs2.getString("dept_name") %></option>
              <% } con.close(); %>
            </select>
          </div>
        </div>
        <div>
          <button type="submit" class="btn-submit">Update Employee</button>
          <a href="employees.jsp" class="btn-back">Back</a>
        </div>
      </form>
    </div>
  </div>
</body>
</html>