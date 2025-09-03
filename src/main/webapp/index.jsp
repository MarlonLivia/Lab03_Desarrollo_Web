<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.net.ConnectException" %>
<!DOCTYPE html>
<html>
<head>
    <title>JSP - Hello World</title>
</head>
<body>
<nav>
    <a href="index.jsp">Inicio</a> |
    <a href="Consulta1.jsp">Consulta 1</a> |
    <a href="Consulta2.jsp">Consulta 2</a>
    <a href="Ejercicio3.jsp">Ejercicio 3</a>
</nav>
<hr>

<h1>Listado de Cursos</h1>

<table border="1">
    <tr>
        <th>Codigo</th>
        <th>Nombre</th>
        <th>Credito</th>
    </tr>
    <%
        String url="jdbc:mysql://localhost:3306/escuela?useUnicode=True&characterEncoding=UTF-8";
        String username="root";
        String password="";

        String query="select * from curso";


        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

        try(Connection con=DriverManager.getConnection(url,username,password);
                            Statement stmt= con.createStatement();
                            ResultSet rs =stmt.executeQuery(query))
        {

            while (rs.next()){
                String id = rs.getString("chrCurCodigo");
                String name = rs.getString("vchCurNombre");
                int credito = rs.getInt("intCurCreditos");

        %>
            <tr>
                <td><%=id%></td>
                <td><%=name%></td>
                <td><%=credito%></td>
            </tr>
        <%
                }
        }


        } catch (ClassNotFoundException e){
            out.println("No se encontro el Driver");
        }
        catch (SQLDataException e){
            out.println("Error de conecxion");
        }

    %>
</table>

</body>
</html>