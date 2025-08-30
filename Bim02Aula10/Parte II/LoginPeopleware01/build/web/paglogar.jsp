<%-- 
    Document   : paglogar
    Created on : 03/09/2014, 12:20:36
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
        <%!
        public static class Erro {
            private static boolean erro;
            private static String mens;

            public static void setErro(boolean _erro) {erro=_erro;}
            public static void setErro(String _mens)  {erro=true; mens=_mens;}
            public static boolean getErro() {return erro;}
            public static String getMens() {return mens;}    
        }
        %>

        <%!
        public static class Login {
            private static String usuario;
            private static String senha;

            public static void setUsuario(String _usuario) {usuario=_usuario;}
            public static void setSenha(String _senha) {senha=_senha;}
            public static String getUsuario() {return usuario;}
            public static String getSenha() {return senha;}
        }
        %>

        <%@page import="java.sql.*" %>
        
        <%!
        public static class LoginDAL {
            private static Connection con;

            public static void conecta(String _bd, String _usuario, String _senha)
            {
            try {
              Class.forName("net.ucanaccess.jdbc.UcanaccessDriver");
              con = DriverManager.getConnection("jdbc:ucanaccess://" + _bd);

            }
            catch (Exception e) { Erro.setErro(e.getMessage()); }
            }

            public static void desconecta()
            {
            try {
              con.close();
            }
            catch (Exception e) { Erro.setErro(e.getMessage()); }
            }

            public static void consultaUsuario()
            {
            ResultSet rs;
            String aux = "SELECT * FROM TabLogin where Login='" + Login.getUsuario() + "' and Senha=" + Login.getSenha();

            Erro.setErro(false);
            conecta("C:\\matar\\BD.mdb","","");
            if (Erro.getErro()) return;
            try {
                Statement st = con.createStatement();
                rs = st.executeQuery(aux);
                if (rs.next())
                {
                  Erro.setErro(false);
                }
                else
                {
                  Erro.setErro(true);
                }
                st.close();
            }
            catch(Exception e){ Erro.setErro(e.getMessage()); }
            desconecta();
            }    
        }
        %>
       
        
        <% 
        Login.setUsuario(request.getParameter("usuario"));
        Login.setSenha(request.getParameter("senha"));
        
        LoginDAL.consultaUsuario();
        
        if(Erro.getErro())
            out.println("Usuario e/ou Senha invalidos!");
        else
            out.println("Seja bem vindo " + Login.getUsuario());  
        %>
    </body>
</html>
