<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<%
java.util.Map<Integer,Integer> cart=(java.util.Map<Integer,Integer>)session.getAttribute("cart");
if(cart==null){ 
    cart=new java.util.HashMap<>(); 
    session.setAttribute("cart",cart); 
}

if(request.getParameter("add")!=null){
   int pid=Integer.parseInt(request.getParameter("add"));
   cart.put(pid, cart.getOrDefault(pid,0)+1);
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Shopping Cart</title>

   <link rel="stylesheet" href="style.css?v=3">

</head>
<body>
    <header>
        <h2>Your Shopping Cart</h2>
    </header>

    <main>
        <%
        double total=0;
        for(int pid:cart.keySet()){
           PreparedStatement ps=conn.prepareStatement("SELECT * FROM products WHERE id=?");
           ps.setInt(1,pid);
           ResultSet rs=ps.executeQuery();
           if(rs.next()){
             double price=rs.getDouble("price");
             int qty=cart.get(pid);
             total+=price*qty;
        %>
            <p><%=rs.getString("name")%> - Qty: <%=qty%> - ?<%=price*qty%></p>
        <%
           }
        }
        %>
        <p><strong>Total: ?<%=total%></strong></p>
        <p>
            <a href="checkout.jsp"><button>Proceed to Checkout</button></a>
        </p>
    </main>

    <footer>
        <p>My Shop</p>
    </footer>
</body>
</html>
