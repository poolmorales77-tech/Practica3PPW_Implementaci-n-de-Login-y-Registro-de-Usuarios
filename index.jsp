<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Tech3D Store</title>

<link rel="stylesheet" href="estilo.css">

<!-- FUENTE MODERNA -->
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">

</head>

<body>
<nav class="top-nav">
  <a href="login.jsp">Iniciar sesión</a>
  <a href="registro.jsp">Registro</a>
</nav>

<header class="hero">
  <img src="iconos/logo.png" alt="Tech3D Store" class="logo">
  <p>Tecnología de impresión 3D para todos</p>
</header>

<nav>
  <a class="active" href="index.jsp">Inicio</a>
  <a href="productos.html">Productos</a>
  <a href="contacto.html">Contacto</a>
  
</nav>

<!--  BIENVENIDA -->
<section class="welcome">
  <h2>Bienvenido a Tech3D Store</h2>
  <p>
    Descubre impresoras 3D de alta calidad para principiantes y profesionales.
    En <strong>Tech3D Store</strong> te ayudamos a transformar tus ideas en realidad con tecnología accesible, moderna y confiable.
  </p>
</section>

<main>

  <!--  SECCIÓN PRODUCTOS -->
  <section class="grid">

    <!-- PRODUCTO 1 -->
    <article class="card">
      <div class="badge">Popular</div>
      <img src="fotos/ender3.jpg" alt="Ender 3">
      <h3>Ender 3</h3>
      <p>Impresora 3D ideal para comenzar en el mundo de la impresión.</p>
      <span class="price">$220</span>
      <button>Comprar</button>
    </article>

    <!-- PRODUCTO 2 -->
    <article class="card">
      <div class="badge new">Nuevo</div>
      <img src="fotos/prusa.jpg" alt="Prusa">
      <h3>Prusa i3 MK3S+</h3>
      <p>Máxima precisión y calidad para usuarios avanzados.</p>
      <span class="price">$750</span>
      <button>Comprar</button>
    </article>

    <!-- PRODUCTO 3 -->
    <article class="card">
      <img src="fotos/photon.jpg" alt="Photon">
      <h3>Anycubic Photon</h3>
      <p>Impresión en resina con detalles ultra definidos.</p>
      <span class="price">$350</span>
      <button>Comprar</button>
    </article>

  </section>

</main>


<!-- MAPA DE UBICACIÓN -->
<section class="map-section">
  <h2>Encuéntranos en Google Maps</h2>
  <div class="map-container" style="width:100%; max-width:900px; height:450px; margin:0 auto; border:2px solid #ddd; border-radius:12px; overflow:hidden;">
    <iframe
      src="https://maps.google.com/maps?q=Tech3D%20Store&t=&z=15&ie=UTF8&iwloc=&output=embed"
      width="100%"
      height="100%"
      style="border:0;"
      allowfullscreen=""
      loading="lazy"
      referrerpolicy="no-referrer-when-downgrade">
    </iframe>
  </div>
</section>
<!-- REDES SOCIALES -->
<aside class="sidebar-bottom">
  <h3>Síguenos</h3>
  <p>Mantente conectado con nuestras novedades y ofertas.</p>

  <a href="#">
    <img src="iconos/facebook.png" alt="Facebook">
    Facebook
  </a>

  <a href="#">
    <img src="iconos/instagram.png" alt="Instagram">
    Instagram
  </a>

  <a href="#">
    <img src="iconos/tiktok.png" alt="TikTok">
    TikTok
  </a>
</aside>

<!-- FOOTER -->
<footer>
  <p>© 2026 Tech3D Store - Todos los derechos reservados</p>
</footer>

</body>
</html>