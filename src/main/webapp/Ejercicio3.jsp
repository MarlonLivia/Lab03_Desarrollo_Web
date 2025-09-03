<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Consulta 2 - Statement, PreparedStatement, CallableStatement</title>
</head>
<body>

<a href="<%= request.getContextPath() %>/index.jsp">Inicio</a> |
<a href="<%= request.getContextPath() %>/Consulta1.jsp">Consulta 1</a> |
<a href="<%= request.getContextPath() %>/Consulta2.jsp">Consulta 2</a> |
<a href="<%= request.getContextPath() %>/Ejercicio3.jsp">Ejercicio 3</a>


<hr>

<h2>🔍 Buscar Medicamentos por Tipo (PreparedStatement y CallableStatement)</h2>
<form method="get" action="">
    <label>Ingrese Código de Tipo de Medicamento:</label>
    <input type="number" name="codTipoMed" required>
    <input type="submit" value="Buscar">
</form>

<%
    String url = "jdbc:mysql://localhost:3306/farmacia?useUnicode=true&characterEncoding=UTF-8";
    String username = "root";
    String password = "";

    String codTipoMedParam = request.getParameter("codTipoMed");
    int codTipoMed = 0;
    boolean tipoValido = false;

    if (codTipoMedParam != null) {
        try {
            codTipoMed = Integer.parseInt(codTipoMedParam);
            tipoValido = true;
        } catch (NumberFormatException e) {
            out.println("<p style='color:red;'>Código inválido.</p>");
        }
    }

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        try (Connection con = DriverManager.getConnection(url, username, password)) {
%>

<h3>📋 Lista completa de medicamentos (usando Statement)</h3>
<table border="1">
    <tr>
        <th>Código</th><th>Nombre</th><th>Presentación</th><th>Stock</th><th>Marca</th>
    </tr>
    <%
        Statement stmt = con.createStatement();
        ResultSet rs1 = stmt.executeQuery("SELECT CodMedicamento, descripcionMed, Presentacion, stock, marca FROM Medicamento");
        while (rs1.next()) {
    %>
    <tr>
        <td><%= rs1.getInt("CodMedicamento") %></td>
        <td><%= rs1.getString("descripcionMed") %></td>
        <td><%= rs1.getString("Presentacion") %></td>
        <td><%= rs1.getInt("stock") %></td>
        <td><%= rs1.getString("marca") %></td>
    </tr>
    <%
        }
        rs1.close();
        stmt.close();
    %>
</table>

<% if (tipoValido) { %>

<h3>🔎 Resultado con PreparedStatement (filtro por tipo)</h3>
<table border="1">
    <tr>
        <th>Código</th><th>Nombre</th><th>Fecha</th><th>Presentación</th><th>Stock</th><th>Marca</th>
    </tr>
    <%
        String query = "SELECT CodMedicamento, descripcionMed, fechaFabricacion, Presentacion, stock, marca FROM Medicamento WHERE CodTipoMed = ?";
        PreparedStatement ps = con.prepareStatement(query);
        ps.setInt(1, codTipoMed);
        ResultSet rs2 = ps.executeQuery();

        while (rs2.next()) {
    %>
    <tr>
        <td><%= rs2.getInt("CodMedicamento") %></td>
        <td><%= rs2.getString("descripcionMed") %></td>
        <td><%= rs2.getString("fechaFabricacion") %></td>
        <td><%= rs2.getString("Presentacion") %></td>
        <td><%= rs2.getInt("stock") %></td>
        <td><%= rs2.getString("marca") %></td>
    </tr>
    <%
        }
        rs2.close();
        ps.close();
    %>
</table>

<h3>📞 Resultado con CallableStatement (usando procedimiento)</h3>
<table border="1">
    <tr>
        <th>Código</th><th>Nombre</th><th>Fecha</th><th>Presentación</th><th>Stock</th><th>Marca</th>
    </tr>
    <%
        CallableStatement cs = con.prepareCall("{CALL sp_getMedicamentosPorTipo(?)}");
        cs.setInt(1, codTipoMed);
        ResultSet rs3 = cs.executeQuery();

        while (rs3.next()) {
    %>
    <tr>
        <td><%= rs3.getInt("CodMedicamento") %></td>
        <td><%= rs3.getString("descripcionMed") %></td>
        <td><%= rs3.getString("fechaFabricacion") %></td>
        <td><%= rs3.getString("Presentacion") %></td>
        <td><%= rs3.getInt("stock") %></td>
        <td><%= rs3.getString("marca") %></td>
    </tr>
    <%
            }
            rs3.close();
            cs.close();
        } // fin if tipoValido
    %>
</table>
<%
        } catch (SQLException e) {
            out.println("<p style='color:red;'>Error SQL: " + e.getMessage() + "</p>");
        }
    } catch (ClassNotFoundException e) {
        out.println("<p style='color:red;'>No se encontró el driver JDBC.</p>");
    }
%>

</body>
</html>
