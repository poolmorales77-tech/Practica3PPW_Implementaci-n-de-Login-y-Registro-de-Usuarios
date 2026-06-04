
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
String nombre = request.getParameter("txtNombre");
String email = request.getParameter("txtEmail");
String clave = request.getParameter("txtClave");
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Registro Exitoso - Tech3D Store</title>

<link rel="stylesheet" href="estilo.css">
</head>

<body>

<div class="login-container">

  <div class="login-card">

    <img src="iconos/logo.png" class="logo-login" alt="Logo">

    <h2>Registro Exitoso</h2>
    <p>Bienvenido a Tech3D Store</p>

    <p><strong>Nombre:</strong> <%= nombre %></p>
    <p><strong>Correo:</strong> <%= email %></p>
    <p><strong>Contraseña:</strong> <%= clave %></p>

    <a href="registro.jsp" class="back-home">← Volver al registro</a>

  </div>

</div>

</body>
</html>