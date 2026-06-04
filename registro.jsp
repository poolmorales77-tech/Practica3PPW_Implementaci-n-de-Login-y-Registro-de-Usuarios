<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Registro - Tech3D Store</title>

<link rel="stylesheet" href="estilo.css">
</head>

<body>

<div class="login-container">

  <div class="login-card">

    <img src="iconos/logo.png" class="logo-login" alt="Logo">

    <h2>Crear Cuenta</h2>
    <p>Regístrate en Tech3D Store</p>

    <form action="guardar.jsp" method="post">

      <label>Nombre</label>
      <input type="text" name="txtNombre" placeholder="Tu nombre" required>

      <label>Correo</label>
      <input type="email" name="txtEmail" placeholder="ejemplo@email.com" required>

      <label>Contraseña</label>
      <input type="password" name="txtClave" placeholder="••••••••" required>

      <label>Confirmar contraseña</label>
      <input type="password" name="txtClave2" placeholder="••••••••" required>

      <button type="submit">Registrarse</button>

    </form>

    <p class="register">
      ¿Ya tienes cuenta? <a href="login.jsp">Inicia sesión</a>
    </p>

    <a href="index.jsp" class="back-home">← Volver al inicio</a>

  </div>

</div>

</body>
</html>