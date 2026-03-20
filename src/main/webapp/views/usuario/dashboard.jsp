<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Bienvenido – InmoVista</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
  <style>
    :root{--gold:#C9A84C;--dark:#0D1B2A;}
    body{font-family:'Nunito',sans-serif;background:#F0F2F5;}
    .topbar{background:var(--dark);padding:1rem 2rem;display:flex;align-items:center;justify-content:space-between;}
    .topbar-brand{font-family:'Playfair Display',serif;font-size:1.3rem;color:var(--gold);}
    .hero{background:linear-gradient(135deg,var(--dark),#1B2A3B);padding:4rem 2rem;color:#fff;text-align:center;}
    .prop-card{background:#fff;border-radius:16px;overflow:hidden;box-shadow:0 4px 15px rgba(0,0,0,.07);transition:transform .3s;}
    .prop-card:hover{transform:translateY(-6px);}
    .prop-card img{height:200px;object-fit:cover;width:100%;}
    .badge-venta{background:var(--gold);color:var(--dark);}
    .badge-arriendo{background:var(--dark);color:#fff;}
  </style>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Nunito:wght@400;600;700&display=swap" rel="stylesheet"/>
</head>
<body>
<div class="topbar">
  <div class="topbar-brand"><i class="fas fa-building me-2"></i>InmoVista</div>
  <div class="d-flex gap-2">
    <a href="${pageContext.request.contextPath}/propiedades?accion=buscar" class="btn btn-sm btn-outline-light rounded-pill">
      <i class="fas fa-search me-1"></i>Ver Propiedades
    </a>
    <a href="${pageContext.request.contextPath}/logout" class="btn btn-sm rounded-pill" style="background:var(--gold);color:var(--dark);font-weight:700;">Salir</a>
  </div>
</div>

<div class="hero">
  <h2 style="font-family:'Playfair Display',serif;">Hola, ${sessionScope.usuario.nombre} 👋</h2>
  <p class="text-white-50">Estás navegando como visitante. Explora nuestras propiedades disponibles.</p>
  <a href="${pageContext.request.contextPath}/registro" class="btn btn-warning fw-bold rounded-pill px-4 mt-2">
    Actualiza tu cuenta a Cliente →
  </a>
</div>

<div class="container py-4">
  <h5 style="font-family:'Playfair Display',serif;" class="mb-3">Propiedades Disponibles</h5>
  <div class="row g-4">
    <c:forEach var="p" items="${propiedades}" begin="0" end="8">
      <div class="col-md-6 col-lg-4">
        <div class="prop-card">
          <img src="${p.fotoUrl}" alt="${p.titulo}" onerror="this.src='https://via.placeholder.com/400x200'"/>
          <div class="p-3">
            <span class="badge ${p.operacionBadgeClass} rounded-pill mb-2">${p.operacionLabel}</span>
            <h6 class="fw-bold">${p.titulo}</h6>
            <p class="text-muted small"><i class="fas fa-map-marker-alt me-1" style="color:var(--gold)"></i>${p.ciudad}</p>
            <div class="fw-bold">${p.precioFormateado}</div>
          </div>
        </div>
      </div>
    </c:forEach>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
