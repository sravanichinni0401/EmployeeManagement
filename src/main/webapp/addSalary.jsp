<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%
    String admin = (String) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    int empId = Integer.parseInt(request.getParameter("id"));
    Connection con = com.employeemanagement.DBConnection.getConnection();
    PreparedStatement ps = con.prepareStatement("SELECT * FROM employees WHERE emp_id=?");
    ps.setInt(1, empId);
    ResultSet rs = ps.executeQuery();
    rs.next();
    String empName = rs.getString("first_name") + " " + rs.getString("last_name");
    con.close();
%>
<!DOCTYPE html>
<html>
<head>
  <title>Employee Management - Add Salary</title>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: Arial; background: #f5f6fa; }
    .navbar { background: #1a237e; padding: 15px 30px; color: white; display: flex; justify-content: space-between; align-items: center; }
    .navbar h2 { font-size: 18px; }
    .navbar a { color: white; text-decoration: none; margin-left: 20px; font-size: 14px; }
    .container { padding: 30px; max-width: 600px; margin: 0 auto; }
    .box { background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
    .box h3 { color: #1a237e; margin-bottom: 10px; font-size: 18px; border-bottom: 2px solid #1a237e; padding-bottom: 10px; }
    .emp-name { background: #e8f5e9; color: #27ae60; padding: 10px; border-radius: 6px; margin-bottom: 20px; font-weight: bold; }
    label { font-size: 13px; color: #555; margin-bottom: 5px; font-weight: bold; display: block; margin-top: 15px; }
    input { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 6px; font-size: 14px; }
    input:focus { outline: none; border-color: #1a237e; }
    .net-display { background: #f0f4ff; padding: 15px; border-radius: 6px; margin-top: 20px; text-align: center; }
    .net-display p { color: #888; font-size: 13px; }
    .net-display h2 { color: #1a237e; font-size: 28px; }
    .btn-submit { background: #1a237e; color: white; padding: 12px 30px; border: none; border-radius: 6px; font-size: 15px; cursor: pointer; margin-top: 20px; width: 100%; }
    .btn-back { display: block; text-align: center; margin-top: 10px; color: #888; text-decoration: none; }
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
      <h3>Add Salary</h3>
      <div class="emp-name">Employee: <%= empName %></div>
      <form action="AddSalaryServlet" method="post">
        <input type="hidden" name="emp_id" value="<%= empId %>" />
        <label>Basic Salary (Rs.)</label>
        <input type="number" name="basic_salary" id="basic" placeholder="Enter basic salary" required onkeyup="calcNet()" />
        <label>Allowance (Rs.)</label>
        <input type="number" name="allowance" id="allowance" placeholder="Enter allowance" onkeyup="calcNet()" />
        <label>Deduction (Rs.)</label>
        <input type="number" name="deduction" id="deduction" placeholder="Enter deduction" onkeyup="calcNet()" />
        <div class="net-display">
          <p>Net Salary</p>
          <h2 id="netSalary">Rs. 0</h2>
        </div>
        <button type="submit" class="btn-submit">Save Salary</button>
      </form>
      <a href="employees.jsp" class="btn-back">Back to Employees</a>
    </div>
  </div>
  <script>
    function calcNet() {
      var basic = parseFloat(document.getElementById("basic").value) || 0;
      var allowance = parseFloat(document.getElementById("allowance").value) || 0;
      var deduction = parseFloat(document.getElementById("deduction").value) || 0;
      var net = basic + allowance - deduction;
      document.getElementById("netSalary").innerText = "Rs. " + net.toFixed(2);
    }
  </script>
</body>
</html>