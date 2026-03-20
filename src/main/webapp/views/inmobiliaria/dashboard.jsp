<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Panel Inmobiliaria – InmoVista</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Nunito:wght@300;400;600;700&display=swap" rel="stylesheet"/>
  <style>
    :root { --gold:#C9A84C; --dark:#0D1B2A; --sidebar-w:250px; }
    body { font-family:'Nunito',sans-serif; background:#F0F2F5; }
    .sidebar { position:fixed; top:0; left:0; width:var(--sidebar-w); height:100vh; background:var(--dark); z-index:1000; overflow-y:auto; }
    .sidebar-brand { padding:1.5rem; border-bottom:1px solid rgba(255,255,255,0.08); font-family:'Playfair Display',serif; font-size:1.3rem; color:var(--gold); }
    .menu-label { color:rgba(255,255,255,0.3); font-size:.7rem; text-transform:uppercase; letter-spacing:2px; padding:.75rem 1.5rem .2rem; }
    .menu-item a { display:flex; align-items:center; gap:.8rem; padding:.7rem 1.5rem; color:rgba(255,255,255,0.7); text-decoration:none; font-weight:600; font-size:.9rem; transition:all .2s; border-left:3px solid transparent; }
    .menu-item a:hover, .menu-item a.active { background:rgba(201,168,76,.12); color:var(--gold); border-left-color:var(--gold); }
    .topbar { margin-left:var(--sidebar-w); background:#fff; padding:1rem 2rem; display:flex; align-items:center; justify-content:space-between; box-shadow:0 2px 8px rgba(0,0,0,0.06); position:sticky; top:0; z-index:100; }
    .main-content { margin-left:var(--sidebar-w); padding:2rem; }
    .stat-card { background:#fff; border-radius:14px; padding:1.5rem; display:flex; align-items:center; gap:1rem; box-shadow:0 4px 15px rgba(0,0,0,0.06); }
    .stat-icon { width:55px; height:55px; border-radius:12px; display:flex; align-items:center; justify-content:center; font-size:1.4rem; flex-shrink:0; }
    .data-card { background:#fff; border-radius:16px; padding:1.5rem; box-shadow:0 4px 15px rgba(0,0,0,0.06); }
    .prop-row { display:flex; align-items:center; gap:1rem; padding:.75rem 0; border-bottom:1px solid #f0f2f5; }
    .prop-row img { width:55px; height:55px; border-radius:10px; object-fit:cover; }
    .btn-gold { background:var(--gold); color:var(--dark); font-weight:700; border:none; border-radius:8px; }
    .badge-venta { background:var(--gold); color:var(--dark); }
    .badge-arriendo { background:var(--dark); color:#fff; }
    .badge-success { background:#28a745; color:#fff; }
    .badge-warning { background:#ffc107; color:#000; }
    .badge-danger { background:#dc3545; color:#fff; }
    @media(max-width:768px){ .sidebar{transform:translateX(-100%);} .main-content,.topbar{margin-left:0;} }
  </style>
</head>
<body>

<!-- SIDEBAR -->
<nav class="sidebar">
  <div class="sidebar-brand"><i class="fas fa-building me-2"></i>InmoVista</div>
  <div style="padding:1rem 0;">
    <div class="menu-label">Principal</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/dashboard" class="active"><i class="fas fa-tachometer-alt"></i> Dashboard</a></div>
    <div class="menu-label">Propiedades</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/propiedades?accion=formulario"><i class="fas fa-plus-circle"></i> Nueva Propiedad</a></div>
    <div class="menu-label">Clientes</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/citas"><i class="fas fa-calendar-alt"></i> Solicitudes Citas</a></div>
    <div class="menu-label">Reportes</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/dashboard?accion=reportes"><i class="fas fa-chart-bar"></i> Reportes</a></div>
    <div class="menu-label">Cuenta</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/logout"><i class="fas fa-sign-out-alt"></i> Cerrar Sesión</a></div>
  </div>
</nav>

<!-- TOPBAR -->
<div class="topbar">
  <span style="font-family:'Playfair Display',serif;font-size:1.3rem;font-weight:700;">Mi Panel</span>
  <div class="d-flex align-items-center gap-2">
    <span class="badge rounded-pill px-3 py-2" style="background:var(--gold);color:var(--dark);">INMOBILIARIA</span>
    <strong>${sessionScope.usuario.nombreCompleto}</strong>
  </div>
</div>

<!-- MAIN -->
<div class="main-content">
  <!-- STATS -->
  <div class="row g-3 mb-4">
    <div class="col-6 col-lg-3">
      <div class="stat-card">
        <div class="stat-icon" style="background:#fff3cd;"><i class="fas fa-home" style="color:var(--gold)"></i></div>
        <div>
          <div style="font-size:1.8rem;font-family:'Playfair Display',serif;font-weight:900;">${propiedades.size()}</div>
          <div style="color:#888;font-size:.83rem;">Mis Propiedades</div>
        </div>
      </div>
    </div>
    <div class="col-6 col-lg-3">
      <div class="stat-card">
        <div class="stat-icon" style="background:#d4edda;"><i class="fas fa-calendar-check" style="color:#28a745"></i></div>
        <div>
          <div style="font-size:1.8rem;font-family:'Playfair Display',serif;font-weight:900;">${citas.size()}</div>
          <div style="color:#888;font-size:.83rem;">Citas Totales</div>
        </div>
      </div>
    </div>
  </div>

  <div class="row g-4">
    <!-- MIS PROPIEDADES -->
    <div class="col-lg-7">
      <div class="data-card">
        <div class="d-flex justify-content-between align-items-center mb-3">
          <h5 style="font-family:'Playfair Display',serif;margin:0;">Mis Propiedades</h5>
          <a href="${pageContext.request.contextPath}/propiedades?accion=formulario" class="btn btn-gold btn-sm rounded-pill">
            <i class="fas fa-plus me-1"></i>Nueva
          </a>
        </div>
        <c:choose>
          <c:when test="${empty propiedades}">
            <div class="text-center py-4 text-muted">
              <i class="fas fa-home fa-2x mb-2"></i>
              <p>Aún no has publicado propiedades.</p>
              <a href="${pageContext.request.contextPath}/propiedades?accion=formulario" class="btn btn-gold rounded-pill">Publicar Propiedad</a>
            </div>
          </c:when>
          <c:otherwise>
            <c:forEach var="p" items="${propiedades}">
              <div class="prop-row">
                <img src="${p.fotoUrl}" alt="" onerror="this.src='https://via.placeholder.com/55?text=🏠'"/>
                <div class="flex-grow-1">
                  <div class="fw-bold" style="font-size:.92rem;">${p.titulo}</div>
                  <div class="text-muted" style="font-size:.8rem;"><i class="fas fa-map-marker-alt me-1"></i>${p.ciudad}</div>
                </div>
                <div class="me-2">
                  <span class="badge ${p.operacionBadgeClass} rounded-pill px-2">${p.operacionLabel}</span>
                </div>
                <div class="fw-bold me-2" style="color:var(--gold);font-size:.88rem;white-space:nowrap;">${p.precioFormateado}</div>
                <div class="d-flex gap-1">
                  <a href="${pageContext.request.contextPath}/propiedades?accion=formulario&id=${p.id}" class="btn btn-sm btn-outline-secondary rounded-pill" title="Editar">
                    <i class="fas fa-edit"></i>
                  </a>
                  <a href="${pageContext.request.contextPath}/propiedades?accion=eliminar&id=${p.id}"
                     class="btn btn-sm btn-outline-danger rounded-pill" title="Eliminar"
                     onclick="return confirm('¿Seguro que deseas eliminar esta propiedad?')">
                    <i class="fas fa-trash"></i>
                  </a>
                </div>
              </div>
            </c:forEach>
          </c:otherwise>
        </c:choose>
      </div>
    </div>

    <!-- CITAS RECIENTES -->
    <div class="col-lg-5">
      <div class="data-card">
        <div class="d-flex justify-content-between align-items-center mb-3">
          <h5 style="font-family:'Playfair Display',serif;margin:0;">Solicitudes de Citas</h5>
          <a href="${pageContext.request.contextPath}/citas" class="btn btn-sm btn-outline-secondary rounded-pill">Ver todas</a>
        </div>
        <c:choose>
          <c:when test="${empty citas}">
            <div class="text-center py-4 text-muted">
              <i class="fas fa-calendar-times fa-2x mb-2"></i>
              <p>No hay solicitudes de citas.</p>
            </div>
          </c:when>
          <c:otherwise>
            <c:forEach var="c" items="${citas}" begin="0" end="5">
              <div class="d-flex align-items-center gap-2 py-2 border-bottom">
                <div class="flex-grow-1">
                  <div class="fw-bold" style="font-size:.88rem;">${c.nombreCliente}</div>
                  <div class="text-muted" style="font-size:.78rem;">${c.titulopropiedad}</div>
                  <div class="text-muted" style="font-size:.78rem;"><i class="fas fa-calendar me-1"></i>${c.fechaCita}</div>
                </div>
                <div class="d-flex flex-column gap-1 align-items-end">
                  <span class="badge ${c.estadoBadgeClass} rounded-pill" style="font-size:.72rem;">${c.estadoLabel}</span>
                  <c:if test="${c.estado == 'pendiente'}">
                    <div class="d-flex gap-1">
                      <a href="${pageContext.request.contextPath}/citas?accion=aprobar&id=${c.id}" class="btn btn-success btn-sm py-0 px-2" style="font-size:.7rem;">✓</a>
                      <a href="${pageContext.request.contextPath}/citas?accion=rechazar&id=${c.id}" class="btn btn-danger btn-sm py-0 px-2" style="font-size:.7rem;">✗</a>
                    </div>
                  </c:if>
                </div>
              </div>
            </c:forEach>
          </c:otherwise>
        </c:choose>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
