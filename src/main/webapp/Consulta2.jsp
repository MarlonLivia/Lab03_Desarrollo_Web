<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Filtro de Medicamentos por Especialidad</title>
</head>
<body>
<nav>
    <a href="index.jsp">Inicio</a> |
    <a href="Consulta1.jsp">Consulta 1</a> |
    <a href="Consulta2.jsp">Consulta 2</a>
    <a href="Ejercicio3.jsp">Ejercicio 3</a>
</nav>
<hr>

<h1>Listado de Medicamentos filtrados por Medicamento</h1>

<form method="get" action="">
    <label for="codMedicamento">Ingrese Código de Medicamento:</label>
    <input type="number" name="codTipoMed" id="codTipoMed" required>
    <input type="submit" value="">
</form>

<br>

<table border="1">
    <tr>
        <th>Código</th>
        <th>Nombre</th>
        <th>Fecha Fabricacion</th>
        <th>Presentacion</th>
        <th>Stock</th>
        <th>Marca</th>
    </tr>

    <%
        String url = "jdbc:mysql://localhost:3306/farmacia?useUnicode=true&characterEncoding=UTF-8";
        String username = "root";
        String password = "";

        String codTipoMedParam = request.getParameter("codTipoMed");

        if (codTipoMedParam != null) {
            int codTipoMed = 0;
            try {
                codTipoMed = Integer.parseInt(codTipoMedParam);
            } catch (NumberFormatException e) {
                out.println("<tr><td colspan='6'>Código de Tipo de medicamento inválido</td></tr>");
            }

            if (codTipoMed > 0) {
                String query = "SELECT CodMedicamento, descripcionMed,fechaFabricacion, Presentacion, stock,marca " +
                        "FROM Medicamento WHERE CodtipoMed = ?";

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    try (Connection con = DriverManager.getConnection(url, username, password);
                         PreparedStatement ps = con.prepareStatement(query)) {

                        ps.setInt(1, codTipoMed);
                        try (ResultSet rs = ps.executeQuery()) {
                            boolean hayResultados = false;
                            while (rs.next()) {
                                hayResultados = true;
                                int CodMed = rs.getInt("CodMedicamento");
                                String desMed = rs.getString("descripcionMed");
                                String fechaFabri = rs.getString("fechaFabricacion");
                                String presentacion = rs.getString("Presentacion");
                                int stock = rs.getInt("stock");
                                String marca = rs.getString("Marca");
    %>
    <tr>
        <td><%= CodMed %></td>
        <td><%= desMed %></td>
        <td><%= fechaFabri %></td>
        <td><%= presentacion %></td>
        <td><%= stock %></td>
        <td><%= marca %></td>
    </tr>
    <%
                            }
                            if (!hayResultados) {
                                out.println("<tr><td colspan='6'>No se encontraron medicamentos para la codigo ingresado.</td></tr>");
                            }
                        }
                    }
                } catch (ClassNotFoundException e) {
                    out.println("<tr><td colspan='6'>No se encontró el driver JDBC.</td></tr>");
                } catch (SQLException e) {
                    out.println("<tr><td colspan='6'>Error en la conexión o consulta: " + e.getMessage() + "</td></tr>");
                }
            }
        } else {
            out.println("<tr><td colspan='6'>Ingrese un código para buscar medicamentos.</td></tr>");
        }
    %>
</table>

</body>
</html>
