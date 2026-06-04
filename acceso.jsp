<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%
String email = request.getParameter("txtEmail");
String clave = request.getParameter("txtClave");

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;
boolean loginExitoso = false;
String nombre = "";
String rol = "";

try {
    Class.forName("org.postgresql.Driver");
    con = DriverManager.getConnection(
        "jdbc:postgresql://localhost:5432/tech3d",
        "postgres",
        "1234"
    );
    String sql = "SELECT nombre, rol FROM usuarios WHERE email=? AND clave=?";
    ps = con.prepareStatement(sql);
    ps.setString(1, email);
    ps.setString(2, clave);
    rs = ps.executeQuery();
    if (rs.next()) {
      loginExitoso = true;
      nombre = rs.getString("nombre");
      rol = rs.getString("rol");
      // Redirección automática según el rol
      if (rol.equals("admin")) {
        response.sendRedirect("dashboard_admin.jsp?nombre=" + java.net.URLEncoder.encode(nombre, "UTF-8") + "&rol=" + rol);
        return;
      } else {
        response.sendRedirect("dashboard_usuario.jsp?nombre=" + java.net.URLEncoder.encode(nombre, "UTF-8") + "&rol=" + rol);
        return;
      }
    }
} catch(Exception e) {
    out.println("Error: " + e);
} finally {
    if (rs != null) try { rs.close(); } catch(Exception e) {}
    if (ps != null) try { ps.close(); } catch(Exception e) {}
    if (con != null) try { con.close(); } catch(Exception e) {}
}
%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Acceso - Tech3D Store</title>
<link rel="stylesheet" href="estilo.css">
</head>
<body>
<div class="login-container">
  <div class="login-card">
    <img src="iconos/logo.png" class="logo-login" alt="Logo">
    <% if (loginExitoso) { %>
      <h2>Bienvenido, <%= nombre %>!</h2>
      <p>Has iniciado sesión correctamente.</p>
      <p>Rol: <%= rol %></p>
      <a href="index.jsp" class="back-home">Ir al inicio</a>
    <% } else { %>
      <h2>Error de acceso</h2>
      <p>Correo o contraseña incorrectos.</p>
      <a href="login.jsp" class="back-home">Intentar de nuevo</a>
    <% } %>
  </div>
</div>
</body>
</html>