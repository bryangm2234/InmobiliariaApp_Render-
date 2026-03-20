<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Mi Panel – InmoVista</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Nunito:wght@300;400;600;700&display=swap" rel="stylesheet"/>
  <style>
    :root { --gold:#C9A84C; --dark:#0D1B2A; }
    body { font-family:'Nunito',sans-serif; background:#F0F2F5; }
    .topbar { background:var(--dark); padding:1rem 2rem; display:flex; align-items:center; justify-content:space-between; }
    .topbar-brand { font-family:'Playfair Display',serif; font-size:1.4rem; color:var(--gold); }
    .main { padding:2rem; max-width:1200px; margin:0 auto; }
    .welcome-card { background:linear-gradient(135deg,var(--dark) 0%,#1B2A3B 100%); border-radius:20px; padding:2rem; color:#fff; margin-bottom:2rem; position:relative; overflow:hidden; }
    .welcome-card::after { content:''; position:absolute; right:-50px; top:-50px; width:200px; height:200px; border-radius:50%; background:rgba(201,168,76,.1); }
    .prop-card { background:#fff; border-radius:16px; overflow:hidden; box-shadow:0 4px 15px rgba(0,0,0,0.07); transition:transform .3s; }
    .prop-card:hover { transform:translateY(-6px); }
    .prop-card img { height:200px; object-fit:cover; width:100%; }
    .badge-venta { background:var(--gold); color:var(--dark); font-weight:700; }
    .badge-arriendo { background:var(--dark); color:#fff; font-weight:700; }
    .btn-gold { background:var(--gold); color:var(--dark); font-weight:700; border:none; border-radius:8px; }
    .cita-item { background:#fff; border-radius:12px; padding:1.25rem; box-shadow:0 2px 8px rgba(0,0,0,0.06); border-left:4px solid var(--gold); margin-bottom:1rem; }
  </style>
</head>
<body>

<div class="topbar">
  <div class="topbar-brand"><i class="fas fa-building me-2"></i>InmoVista</div>
  <div class="d-flex align-items-center gap-3">
    <a href="${pageContext.request.contextPath}/propiedades?accion=buscar" class="btn btn-sm btn-outline-light rounded-pill">
      <i class="fas fa-search me-1"></i>Buscar
    </a>
    <span class="text-white-50">|</span>
    <span class="text-white fw-bold">${sessionScope.usuario.nombre}</span>
    <a href="${pageContext.request.contextPath}/logout" class="btn btn-sm rounded-pill" style="background:var(--gold);color:var(--dark);font-weight:700;">Salir</a>
  </div>
</div>

<div class="main">

  <!-- WELCOME -->
  <div class="welcome-card">
    <div class="position-relative" style="z-index:1;">
      <p class="text-warning mb-1" style="font-size:.85rem;letter-spacing:2px;text-transform:uppercase;">Bienvenido de vuelta</p>
      <h2 class="mb-1" style="font-family:'Playfair Display',serif;">${sessionScope.usuario.nombre} ${sessionScope.usuario.apellido}</h2>
      <p class="text-white-50 mb-3">Encuentra tu hogar ideal y gestiona tus citas desde aquí.</p>
      <div class="d-flex gap-2 flex-wrap">
        <a href="${pageContext.request.contextPath}/propiedades?accion=buscar" class="btn btn-warning fw-bold rounded-pill">
          <i class="fas fa-search me-2"></i>Buscar Propiedades
        </a>
        <a href="${pageContext.request.contextPath}/citas" class="btn btn-outline-light fw-bold rounded-pill">
          <i class="fas fa-calendar me-2"></i>Mis Citas
        </a>
      </div>
    </div>
  </div>

  <div class="row g-4">
    <!-- PROPIEDADES -->
    <div class="col-12">
      <div class="d-flex justify-content-between align-items-center mb-3">
        <h4 style="font-family:'Playfair Display',serif;">Propiedades Disponibles</h4>
        <a href="${pageContext.request.contextPath}/propiedades?accion=buscar" class="btn btn-sm btn-outline-secondary rounded-pill">Ver todas</a>
      </div>
      <div class="row g-3">
        <c:forEach var="p" items="${propiedades}" begin="0" end="5">
          <div class="col-md-6 col-lg-4">
            <div class="prop-card">
              <img src="${p.fotoUrl}" alt="${p.titulo}" onerror="this.src='https://via.placeholder.com/400x200?text=Propiedad'"/>
              <div class="p-3">
                <div class="d-flex justify-content-between mb-1">
                  <span class="badge ${p.operacionBadgeClass} rounded-pill px-3">${p.operacionLabel}</span>
                  <small class="text-muted">${p.tipoLabel}</small>
                </div>
                <h6 class="fw-bold mb-1">${p.titulo}</h6>
                <p class="text-muted mb-2" style="font-size:.83rem;"><i class="fas fa-map-marker-alt me-1" style="color:var(--gold)"></i>${p.ciudad}</p>
                <div class="fw-bold mb-3" style="color:var(--dark);font-size:1.05rem;">${p.precioFormateado}</div>
                <a href="${pageContext.request.contextPath}/propiedades?accion=detalle&id=${p.id}" class="btn btn-gold btn-sm w-100">Ver Detalles</a>
              </div>
            </div>
          </div>
        </c:forEach>
      </div>
    </div>

    <!-- MIS CITAS -->
    <div class="col-lg-5">
      <h4 style="font-family:'Playfair Display',serif;" class="mb-3">Mis Citas</h4>
      <c:choose>
        <c:when test="${empty citas}">
          <div class="text-center py-4 bg-white rounded-3">
            <i class="fas fa-calendar-times fa-2x text-muted mb-2"></i>
            <p class="text-muted">No tienes citas agendadas</p>
          </div>
        </c:when>
        <c:otherwise>
          <c:forEach var="c" items="${citas}" begin="0" end="4">
            <div class="cita-item">
              <div class="d-flex justify-content-between align-items-start">
                <div>
                  <div class="fw-bold">${c.titulopropiedad}</div>
                  <div class="text-muted" style="font-size:.85rem;">
                    <i class="fas fa-calendar me-1"></i>${c.fechaCita} &nbsp;
                    <i class="fas fa-clock me-1"></i>${c.horaCita}
                  </div>
                </div>
                <span class="badge ${c.estadoBadgeClass} rounded-pill">${c.estadoLabel}</span>
              </div>
            </div>
          </c:forEach>
        </c:otherwise>
      </c:choose>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
