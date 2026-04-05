<!DOCTYPE html>
<html>
<head>
  <title>Employee Management - Login</title>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: Arial; background: linear-gradient(135deg, #1a237e, #283593); min-height: 100vh; display: flex; justify-content: center; align-items: center; }
    .login-box { background: white; padding: 40px; border-radius: 12px; width: 380px; box-shadow: 0 10px 30px rgba(0,0,0,0.3); }
    .logo { text-align: center; margin-bottom: 30px; }
    .logo h2 { color: #1a237e; font-size: 22px; }
    .logo p { color: #888; font-size: 13px; margin-top: 5px; }
    label { display: block; margin-bottom: 5px; color: #555; font-size: 13px; font-weight: bold; }
    input { width: 100%; padding: 11px; border: 1px solid #ddd; border-radius: 6px; font-size: 14px; margin-bottom: 18px; }
    input:focus { outline: none; border-color: #1a237e; }
    button { width: 100%; padding: 12px; background: #1a237e; color: white; border: none; border-radius: 6px; font-size: 15px; cursor: pointer; }
    button:hover { background: #283593; }
    .error { background: #ffebee; color: #c62828; padding: 10px; border-radius: 6px; margin-bottom: 15px; font-size: 13px; text-align: center; }
  </style>
</head>
<body>
  <div class="login-box">
    <div class="logo">
      <h2>Employee Management</h2>
      <p>Admin Portal — Sign in to continue</p>
    </div>
    <% if (request.getParameter("error") != null) { %>
    <div class="error">Invalid username or password!</div>
    <% } %>
    <form action="LoginServlet" method="post">
      <label>Username</label>
      <input type="text" name="username" placeholder="Enter username" required />
      <label>Password</label>
      <input type="password" name="password" placeholder="Enter password" required />
      <button type="submit">Login</button>
    </form>
  </div>
</body>
</html>