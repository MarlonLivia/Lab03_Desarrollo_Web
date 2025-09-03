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

<h1>Listado de Medicamentos filtrados por Especialidad</h1>

<form method="get" action="">
  <label for="codEspec">Ingrese Código de Especialidad:</label>
  <input type="number" name="codEspec" id="codEspec" required>
  <input type="submit" value="Buscar">
</form>

<br>

<table border="1">
  <tr>
    <th>Código</th>
    <th>Nombre</th>
    <th>Presentación</th>
    <th>Stock</th>
    <th>Precio Unitario</th>
    <th>Especialidad</th>
  </tr>

  <%
    String url = "jdbc:mysql://localhost:3306/farmacia?useUnicode=true&characterEncoding=UTF-8";
    String username = "root";
    String password = "";

    String codEspecParam = request.getParameter("codEspec");

    if (codEspecParam != null) {
      int codEspec = 0;
      try {
        codEspec = Integer.parseInt(codEspecParam);
      } catch (NumberFormatException e) {
        out.println("<tr><td colspan='6'>Código de especialidad inválido</td></tr>");
      }

      if (codEspec > 0) {
        String query = "SELECT m.CodMedicamento, m.descripcionMed, m.Presentacion, m.stock, m.precioVentaUni, e.descripcionEsp " +
                "FROM Medicamento m JOIN Especialidad e ON m.CodEspec = e.CodEspec WHERE m.CodEspec = ?";

        try {
          Class.forName("com.mysql.cj.jdbc.Driver");
          try (Connection con = DriverManager.getConnection(url, username, password);
               PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, codEspec);
            try (ResultSet rs = ps.executeQuery()) {
              boolean hayResultados = false;
              while (rs.next()) {
                hayResultados = true;
                int CodMed = rs.getInt("CodMedicamento");
                String desMed = rs.getString("descripcionMed");
                String presentacion = rs.getString("Presentacion");
                int stock = rs.getInt("stock");
                double PrecVen = rs.getDouble("precioVentaUni");
                String DesEspecia = rs.getString("descripcionEsp");
  %>
  <tr>
    <td><%= CodMed %></td>
    <td><%= desMed %></td>
    <td><%= presentacion %></td>
    <td><%= stock %></td>
    <td><%= PrecVen %></td>
    <td><%= DesEspecia %></td>
  </tr>
  <%
              }
              if (!hayResultados) {
                out.println("<tr><td colspan='6'>No se encontraron medicamentos para la especialidad ingresada.</td></tr>");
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
      out.println("<tr><td colspan='6'>Ingrese un código de especialidad para buscar medicamentos.</td></tr>");
    }
  %>
</table>

</body>
</html>
