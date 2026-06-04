
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<%

String nombre = request.getParameter("txtNombre");
String email = request.getParameter("txtEmail");
String clave = request.getParameter("txtClave");
String clave2 = request.getParameter("txtClave2");

if(!clave.equals(clave2)){

    out.println("<h2>Las contraseñas no coinciden</h2>");
    return;
}

Connection con = null;
PreparedStatement ps = null;

try{

    Class.forName("org.postgresql.Driver");

    con = DriverManager.getConnection(
        "jdbc:postgresql://localhost:5432/tech3d",
        "postgres",
        "1234"
    );

    // AGREGAMOS EL CAMPO rol
    String sql = "INSERT INTO usuarios(nombre, email, clave, rol) VALUES(?,?,?,?)";

    ps = con.prepareStatement(sql);

    ps.setString(1, nombre);
    ps.setString(2, email);
    ps.setString(3, clave);

    // POR DEFECTO SIEMPRE SERA usuario
    ps.setString(4, "usuario");

    ps.executeUpdate();

%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Registro Exitoso</title>
<link rel="stylesheet" href="estilo.css">
</head>

<body>

<div class="login-container">

    <div class="login-card">

        <h2>Usuario registrado correctamente</h2>

        <p><strong>Nombre:</strong> <%= nombre %></p>

        <p><strong>Correo:</strong> <%= email %></p>

        <a href="login.jsp" class="back-home">
            Ir al Login
        </a>

    </div>

</div>

</body>
</html>

<%

}catch(Exception e){

    out.println("Error: " + e);

}

%>