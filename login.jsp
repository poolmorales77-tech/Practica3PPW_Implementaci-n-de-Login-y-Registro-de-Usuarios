<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Login - Tech3D Store</title>

<link rel="stylesheet" href="estilo.css">
</head>

<body>

<div class="login-container">

  <div class="login-card">

    <img src="iconos/logo.png" class="logo-login" alt="Logo">

    <h2>Iniciar Sesión</h2>
    <p>Accede a tu cuenta de Tech3D Store</p>

    <form action="acceso.jsp" method="post">

      <label>Correo</label>
      <input type="email" name="txtEmail" placeholder="ejemplo@email.com" required>

      <label>Contraseña</label>
      <input type="password" name="txtClave" placeholder="••••••••" required>

      <button type="submit">Entrar</button>

    </form>

    <p class="register">
      ¿No tienes cuenta? <a href="registro.jsp">Registro</a>
    </p>

    <a href="index.jsp" class="back-home">← Volver al inicio</a>

  </div>

</div>

</body>
</html>