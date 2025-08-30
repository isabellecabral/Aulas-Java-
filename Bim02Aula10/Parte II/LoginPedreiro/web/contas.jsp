<%-- 
    Document   : contas
    Created on : 24/08/2012, 12:15:32
    Author     : MauricioAsenjo
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
<%@page import="java.sql.*" %>

<% 
Connection con;
ResultSet rs;
String usuario = request.getParameter("usuario");
String senha   = request.getParameter("senha");

try 
{
  Class.forName("net.ucanaccess.jdbc.UcanaccessDriver");
  con = DriverManager.getConnection("jdbc:ucanaccess://c:\\matar\\BD.mdb");

  PreparedStatement st = con.prepareStatement("SELECT * FROM TabLogin WHERE Login=? AND Senha=?");
  st.setString(1,usuario);
  st.setString(2,senha);
  rs = st.executeQuery();
  if (rs.next())
  {
      out.println("Seja bem vindo " + usuario);
  }
  else
  {
      out.println("Usuario ou senha invalidos");
  }
  st.close();
  con.close();
}
catch (Exception e)
{
  out.println(e.getMessage());
}
%>
    </body>
</html>
