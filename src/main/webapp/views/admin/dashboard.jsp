<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Dashboard Admin – InmoVista</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Nunito:wght@300;400;600;700&display=swap" rel="stylesheet"/>
  <style>
    :root { --gold:#C9A84C; --dark:#0D1B2A; --sidebar-w:260px; }
    body { font-family:'Nunito',sans-serif; background:#F0F2F5; }
    /* SIDEBAR */
    .sidebar { position:fixed; top:0; left:0; width:var(--sidebar-w); height:100vh; background:var(--dark); z-index:1000; display:flex; flex-direction:column; overflow-y:auto; }
    .sidebar-brand { padding:1.75rem 1.5rem; border-bottom:1px solid rgba(255,255,255,0.08); font-family:'Playfair Display',serif; font-size:1.4rem; color:var(--gold); }
    .sidebar-menu { padding:1rem 0; flex:1; }
    .menu-label { color:rgba(255,255,255,0.35); font-size:.72rem; text-transform:uppercase; letter-spacing:2px; padding:.75rem 1.5rem .25rem; }
    .menu-item a { display:flex; align-items:center; gap:.85rem; padding:.75rem 1.5rem; color:rgba(255,255,255,0.7); text-decoration:none; font-weight:600; font-size:.92rem; transition:all .2s; border-left:3px solid transparent; }
    .menu-item a:hover, .menu-item a.active { background:rgba(201,168,76,.12); color:var(--gold); border-left-color:var(--gold); }
    .menu-item a i { width:20px; text-align:center; }
    /* TOPBAR */
    .topbar { margin-left:var(--sidebar-w); background:#fff; padding:1rem 2rem; display:flex; align-items:center; justify-content:space-between; box-shadow:0 2px 10px rgba(0,0,0,0.06); position:sticky; top:0; z-index:100; }
    .topbar-title { font-family:'Playfair Display',serif; font-size:1.4rem; color:var(--dark); font-weight:700; }
    /* MAIN */
    .main-content { margin-left:var(--sidebar-w); padding:2rem; }
    /* STAT CARDS */
    .stat-card { background:#fff; border-radius:16px; padding:1.5rem; box-shadow:0 4px 15px rgba(0,0,0,0.06); display:flex; align-items:center; gap:1.25rem; }
    .stat-icon { width:60px; height:60px; border-radius:14px; display:flex; align-items:center; justify-content:center; font-size:1.5rem; flex-shrink:0; }
    .stat-num { font-family:'Playfair Display',serif; font-size:2rem; font-weight:900; color:var(--dark); line-height:1; }
    .stat-label { color:#888; font-size:.85rem; margin-top:.2rem; }
    /* TABLES */
    .data-card { background:#fff; border-radius:16px; padding:1.5rem; box-shadow:0 4px 15px rgba(0,0,0,0.06); }
    .data-card-title { font-family:'Playfair Display',serif; font-size:1.1rem; color:var(--dark); font-weight:700; margin-bottom:1.25rem; }
    .table th { font-size:.8rem; text-transform:uppercase; letter-spacing:1px; color:#aaa; border-bottom:2px solid #f0f2f5; }
    .table td { vertical-align:middle; font-size:.9rem; border-color:#f8f9fa; }
    .badge-admin    { background:#0D1B2A; color:#fff; }
    .badge-cliente  { background:#17a2b8; color:#fff; }
    .badge-inm      { background:#C9A84C; color:#0D1B2A; }
    .badge-usuario  { background:#6c757d; color:#fff; }
    @media(max-width:768px){ .sidebar{transform:translateX(-100%);} .main-content,.topbar{margin-left:0;} }
  </style>
</head>
<body>

<!-- SIDEBAR -->
<nav class="sidebar">
  <div class="sidebar-brand"><i class="fas fa-building me-2"></i>InmoVista</div>
  <div class="sidebar-menu">
    <div class="menu-label">Principal</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/dashboard" class="active"><i class="fas fa-tachometer-alt"></i> Dashboard</a></div>
    <div class="menu-label">Gestión</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/admin?accion=usuarios"><i class="fas fa-users"></i> Usuarios</a></div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/admin?accion=propiedades"><i class="fas fa-home"></i> Propiedades</a></div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/citas"><i class="fas fa-calendar-alt"></i> Citas</a></div>
    <div class="menu-label">Reportes</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/admin?accion=reportes"><i class="fas fa-chart-bar"></i> Reportes</a></div>
    <div class="menu-label">Sistema</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/logout"><i class="fas fa-sign-out-alt"></i> Cerrar Sesión</a></div>
  </div>
</nav>

<!-- TOPBAR -->
<div class="topbar">
  <span class="topbar-title">Panel de Administración</span>
  <div class="d-flex align-items-center gap-3">
    <span class="badge bg-danger px-3 py-2 rounded-pill">ADMIN</span>
    <strong>${sessionScope.usuario.nombreCompleto}</strong>
  </div>
</div>

<!-- MAIN CONTENT -->
<div class="main-content">

  <!-- STAT CARDS -->
  <div class="row g-3 mb-4">
    <div class="col-6 col-lg-3">
      <div class="stat-card">
        <div class="stat-icon" style="background:#fff3cd;"><i class="fas fa-home" style="color:var(--gold)"></i></div>
        <div>
          <div class="stat-num">${totalPropiedades}</div>
          <div class="stat-label">Propiedades</div>
        </div>
      </div>
    </div>
    <div class="col-6 col-lg-3">
      <div class="stat-card">
        <div class="stat-icon" style="background:#d4edda;"><i class="fas fa-users" style="color:#28a745"></i></div>
        <div>
          <div class="stat-num">${totalClientes}</div>
          <div class="stat-label">Clientes</div>
        </div>
      </div>
    </div>
    <div class="col-6 col-lg-3">
      <div class="stat-card">
        <div class="stat-icon" style="background:#cce5ff;"><i class="fas fa-calendar-check" style="color:#004085"></i></div>
        <div>
          <div class="stat-num">${totalCitas}</div>
          <div class="stat-label">Citas Pendientes</div>
        </div>
      </div>
    </div>
    <div class="col-6 col-lg-3">
      <div class="stat-card">
        <div class="stat-icon" style="background:#f8d7da;"><i class="fas fa-building" style="color:#721c24"></i></div>
        <div>
          <div class="stat-num">${totalInmobiliarias}</div>
          <div class="stat-label">Inmobiliarias</div>
        </div>
      </div>
    </div>
  </div>

  <!-- RECENT USERS TABLE -->
  <div class="row g-3">
    <div class="col-lg-7">
      <div class="data-card">
        <div class="d-flex justify-content-between align-items-center mb-3">
          <div class="data-card-title mb-0">Usuarios Recientes</div>
          <a href="${pageContext.request.contextPath}/admin?accion=usuarios" class="btn btn-sm btn-outline-secondary rounded-pill">Ver todos</a>
        </div>
        <div class="table-responsive">
          <table class="table table-hover mb-0">
            <thead><tr>
              <th>Nombre</th><th>Email</th><th>Rol</th><th>Estado</th>
            </tr></thead>
            <tbody>
              <c:forEach var="u" items="${usuarios}" begin="0" end="7">
                <tr>
                  <td><strong>${u.nombreCompleto}</strong></td>
                  <td class="text-muted" style="font-size:.85rem;">${u.email}</td>
                  <td>
                    <c:choose>
                      <c:when test="${u.rol == 'admin'}"><span class="badge badge-admin rounded-pill px-3">Admin</span></c:when>
                      <c:when test="${u.rol == 'inmobiliaria'}"><span class="badge badge-inm rounded-pill px-3">Inmobiliaria</span></c:when>
                      <c:when test="${u.rol == 'cliente'}"><span class="badge badge-cliente rounded-pill px-3">Cliente</span></c:when>
                      <c:otherwise><span class="badge badge-usuario rounded-pill px-3">Usuario</span></c:otherwise>
                    </c:choose>
                  </td>
                  <td>
                    <c:choose>
                      <c:when test="${u.activo}"><span class="badge bg-success rounded-pill px-3">Activo</span></c:when>
                      <c:otherwise><span class="badge bg-secondary rounded-pill px-3">Inactivo</span></c:otherwise>
                    </c:choose>
                  </td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </div>
      </div>
    </div>

    <!-- RECENT PROPERTIES -->
    <div class="col-lg-5">
      <div class="data-card h-100">
        <div class="d-flex justify-content-between align-items-center mb-3">
          <div class="data-card-title mb-0">Propiedades Recientes</div>
          <a href="${pageContext.request.contextPath}/admin?accion=propiedades" class="btn btn-sm btn-outline-secondary rounded-pill">Ver todas</a>
        </div>
        <c:forEach var="p" items="${propiedades}" begin="0" end="5">
          <div class="d-flex gap-3 align-items-center mb-3 pb-3 border-bottom">
            <img src="${p.fotoUrl}" alt="" style="width:55px;height:55px;border-radius:10px;object-fit:cover;" onerror="this.src='https://via.placeholder.com/55x55?text=🏠'"/>
            <div class="flex-grow-1">
              <div class="fw-bold" style="font-size:.9rem;">${p.titulo}</div>
              <div class="text-muted" style="font-size:.8rem;"><i class="fas fa-map-marker-alt me-1"></i>${p.ciudad}</div>
            </div>
            <div class="fw-bold" style="font-size:.85rem;color:var(--gold);">${p.precioFormateado}</div>
          </div>
        </c:forEach>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
