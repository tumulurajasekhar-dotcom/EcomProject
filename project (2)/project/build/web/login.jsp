<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<%
if(request.getParameter("submit")!=null){
   String email=request.getParameter("email");
   String pass=request.getParameter("password");

   PreparedStatement ps=conn.prepareStatement("SELECT * FROM users WHERE email=? AND password=?");
   ps.setString(1,email);
   ps.setString(2,pass);
   ResultSet rs=ps.executeQuery();
   if(rs.next()){
     session.setAttribute("userId", rs.getInt("id"));
     response.sendRedirect("products.jsp");
   } else {
     out.println("<p style='color:red'>Invalid login</p>");
   }
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login</title>

   
    <link rel="stylesheet" href="style.css?v=3">

</head>
<body>
    <header>
        <h1>User Login</h1>
    </header>

    <main>
        <form method="post">
            <label>Email:</label>
            <input type="email" name="email" required><br>

            <label>Password:</label>
            <input type="password" name="password" required><br>

            <button type="submit" name="submit">Login</button>
        </form>
    </main>

    <footer>
        <p>My Shop</p>
    </footer>
</body>
</html>
