<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
String nombre = request.getParameter("nombre");
String rol = request.getParameter("rol");
if (rol == null) rol = "usuario";
if (nombre == null) nombre = "Usuario";
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Dashboard Usuario - Tech3D Store</title>
  <link rel="stylesheet" href="estilo.css">
  <style>
    .dashboard {
      max-width: 800px;
      margin: 40px auto;
      background: #fff;
      border-radius: 12px;
      box-shadow: 0 2px 12px #0001;
      padding: 32px 40px;
    }
    .dashboard h2 {
      color: #1a237e;
      margin-bottom: 8px;
    }
    .dashboard .bienvenida {
      font-size: 1.2em;
      margin-bottom: 24px;
      color: #333;
    }
    .dashboard .pedidos {
      margin-top: 32px;
    }
    .dashboard .pedidos table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 12px;
    }
    .dashboard .pedidos th, .dashboard .pedidos td {
      border: 1px solid #e0e0e0;
      padding: 8px 12px;
      text-align: left;
    }
    .dashboard .pedidos th {
      background: #f5f5f5;
    }
    .dashboard .acciones {
      margin-top: 24px;
    }
    .dashboard .acciones a {
      margin-right: 16px;
      color: #1976d2;
      text-decoration: none;
      font-weight: 500;
    }
  </style>
</head>
<body>
  <div class="dashboard">
    <h2>Bienvenido, <%= nombre %>!</h2>
    <div class="bienvenida">
      Este es tu panel de usuario. Aquí puedes ver tus pedidos y tu información personal.
    </div>
    <div class="info">
      <strong>Nombre:</strong> <%= nombre %><br>
      <strong>Rol:</strong> <%= rol %><br>
      <strong>Correo:</strong> ejemplo@email.com
    </div>
    <div class="pedidos">
      <h3>Mis pedidos recientes</h3>
      <table>
        <tr>
          <th>ID Pedido</th>
          <th>Fecha</th>
          <th>Producto</th>
          <th>Estado</th>
          <th>Total</th>
        </tr>
        <tr>
          <td>1001</td>
          <td>2026-05-20</td>
          <td>Impresora Ender 3</td>
          <td>Enviado</td>
          <td>$250</td>
        </tr>
        <tr>
          <td>1002</td>
          <td>2026-05-10</td>
          <td>Resina Elegoo</td>
          <td>Entregado</td>
          <td>$40</td>
        </tr>
      </table>
    </div>
    <div class="acciones">
      <a href="index.jsp">← Volver al inicio</a>
      <a href="#">Editar perfil</a>
      <a href="#">Cerrar sesión</a>
    </div>
  </div>
</body>
</html>