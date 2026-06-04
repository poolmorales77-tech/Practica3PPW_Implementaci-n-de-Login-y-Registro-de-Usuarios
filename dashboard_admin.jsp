<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
String nombre = request.getParameter("nombre");
String rol = request.getParameter("rol");
if (rol == null) rol = "admin";
if (nombre == null) nombre = "Administrador";
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Dashboard Admin - Tech3D Store</title>
  <link rel="stylesheet" href="estilo.css">
  <style>
    .dashboard {
      max-width: 1000px;
      margin: 40px auto;
      background: #fff;
      border-radius: 12px;
      box-shadow: 0 2px 12px #0001;
      padding: 32px 40px;
    }
    .dashboard h2 {
      color: #b71c1c;
      margin-bottom: 8px;
    }
    .dashboard .bienvenida {
      font-size: 1.2em;
      margin-bottom: 24px;
      color: #333;
    }
    .dashboard .paneles {
      display: flex;
      gap: 32px;
      flex-wrap: wrap;
    }
    .dashboard .panel {
      flex: 1 1 300px;
      background: #f5f5f5;
      border-radius: 8px;
      padding: 20px;
      margin-bottom: 24px;
    }
    .dashboard table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 12px;
    }
    .dashboard th, .dashboard td {
      border: 1px solid #e0e0e0;
      padding: 8px 12px;
      text-align: left;
    }
    .dashboard th {
      background: #e3e3e3;
    }
    .dashboard .acciones {
      margin-top: 24px;
    }
    .dashboard .acciones a {
      margin-right: 16px;
      color: #b71c1c;
      text-decoration: none;
      font-weight: 500;
    }
  </style>
</head>
<body>
  <div class="dashboard">
    <h2>Bienvenido, <%= nombre %>!</h2>
    <div class="bienvenida">
      Este es tu panel de administrador. Controla usuarios, pedidos, ventas e inventario.
    </div>
    <div class="paneles">
      <div class="panel">
        <h3>Pedidos recientes</h3>
        <table>
          <tr>
            <th>ID</th><th>Usuario</th><th>Producto</th><th>Fecha</th><th>Estado</th><th>Total</th>
          </tr>
          <tr><td>1001</td><td>Juan</td><td>Ender 3</td><td>2026-05-20</td><td>Enviado</td><td>$250</td></tr>
          <tr><td>1002</td><td>Ana</td><td>Resina Elegoo</td><td>2026-05-10</td><td>Entregado</td><td>$40</td></tr>
        </table>
      </div>
      <div class="panel">
        <h3>Ventas del mes</h3>
        <table>
          <tr><th>Fecha</th><th>Ventas</th><th>Total</th></tr>
          <tr><td>2026-05-01</td><td>2</td><td>$290</td></tr>
          <tr><td>2026-05-10</td><td>1</td><td>$40</td></tr>
        </table>
      </div>
      <div class="panel">
        <h3>Control de inventario</h3>
        <table>
          <tr><th>Producto</th><th>Stock</th><th>Precio</th></tr>
          <tr><td>Ender 3</td><td>5</td><td>$250</td></tr>
          <tr><td>Resina Elegoo</td><td>10</td><td>$40</td></tr>
        </table>
      </div>
    </div>
    <div class="panel">
      <h3>Usuarios registrados</h3>
      <table>
        <tr><th>Nombre</th><th>Correo</th><th>Rol</th></tr>
        <tr><td>Juan</td><td>juan@email.com</td><td>usuario</td></tr>
        <tr><td>Ana</td><td>ana@email.com</td><td>usuario</td></tr>
        <tr><td>Admin</td><td>admin@email.com</td><td>admin</td></tr>
      </table>
    </div>
    <div class="acciones">
      <a href="index.jsp">← Volver al inicio</a>
      <a href="#">Agregar producto</a>
      <a href="#">Cerrar sesión</a>
    </div>
  </div>
</body>
</html>