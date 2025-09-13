<%@ include file="db.jsp" %>
<%
Statement st = conn.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM products");
%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Products</title>

    <link rel="stylesheet" href="style.css?v=3">

</head>
<body>
    <body>
 
  <div class="navbar">
    <h1>My Shop</h1>
    <div>
      <a href="products.jsp">Home</a>
      <a href="cart.jsp">Cart</a>
      <a href="checkout.jsp">Checkout</a>
      <a href="login.jsp">Login</a>
      <a href="register.jsp">Register</a>
      <a href="contact.jsp">Contact</a>
    </div>
  </div>

    <header>
        <h1>Product Catalog</h1>
    </header>

    <main>
        <table>
            <tr>
                <th>Name</th>
                <th>Price</th>
                <th>Action</th>
            </tr>
            <% while(rs.next()){ %>
            <tr>
                <td><%=rs.getString("name")%></td>
               <td><%= rs.getInt("price") %></td>
                <td>
                    <a href="cart.jsp?add=<%=rs.getInt("id")%>">
                        <button>Add to Cart</button>
                    </a>
                </td>
            </tr>
            <% } %>
        </table>

        <p style="text-align:center; margin-top:20px;">
            <a href="cart.jsp"><button>View Cart</button></a>
        </p>
    </main>

    <footer>
        <p>My Shop</p>
    </footer>
</body>
</html>

