<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<%
if(request.getParameter("submit")!=null){
   String name=request.getParameter("name");
   String email=request.getParameter("email");
   String pass=request.getParameter("password");

   PreparedStatement ps=conn.prepareStatement("INSERT INTO users(name,email,password) VALUES(?,?,?)");
   ps.setString(1,name);
   ps.setString(2,email);
   ps.setString(3,pass);
   ps.executeUpdate();
   out.println("<p style='color:green'>Registered Successfully! <a href='login.jsp'>Login</a></p>");
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Registration</title>

   <link rel="stylesheet" href="style.css?v=3">

</head>
<body>
    <header>
        <h1>User Registration</h1>
    </header>

    <main>
        <form method="post">
            <label>Name:</label>
            <input type="text" name="name" required><br>

            <label>Email:</label>
            <input type="email" name="email" required><br>

            <label>Password:</label>
            <input type="password" name="password" required><br>

            <button type="submit" name="submit">Register</button>
        </form>
    </main>

    <footer>
        <p>My Shop</p>
    </footer>
</body>
</html>
