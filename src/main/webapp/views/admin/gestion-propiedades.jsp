<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"/>
  <title>Propiedades – InmoVista Admin</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Nunito:wght@400;600;700&display=swap" rel="stylesheet"/>
  <style>
    :root{--gold:#C9A84C;--dark:#0D1B2A;--sidebar-w:260px;}
    body{font-family:'Nunito',sans-serif;background:#F0F2F5;}
    .sidebar{position:fixed;top:0;left:0;width:var(--sidebar-w);height:100vh;background:var(--dark);z-index:1000;overflow-y:auto;}
    .sidebar-brand{padding:1.75rem 1.5rem;border-bottom:1px solid rgba(255,255,255,.08);font-family:'Playfair Display',serif;font-size:1.4rem;color:var(--gold);}
    .menu-label{color:rgba(255,255,255,.35);font-size:.72rem;text-transform:uppercase;letter-spacing:2px;padding:.75rem 1.5rem .25rem;}
    .menu-item a{display:flex;align-items:center;gap:.85rem;padding:.75rem 1.5rem;color:rgba(255,255,255,.7);text-decoration:none;font-weight:600;font-size:.92rem;transition:all .2s;border-left:3px solid transparent;}
    .menu-item a:hover,.menu-item a.active{background:rgba(201,168,76,.12);color:var(--gold);border-left-color:var(--gold);}
    .topbar{margin-left:var(--sidebar-w);background:#fff;padding:1rem 2rem;display:flex;align-items:center;justify-content:space-between;box-shadow:0 2px 10px rgba(0,0,0,.06);}
    .main-content{margin-left:var(--sidebar-w);padding:2rem;}
    .data-card{background:#fff;border-radius:16px;padding:1.5rem;box-shadow:0 4px 15px rgba(0,0,0,.06);}
    .badge-venta{background:var(--gold);color:var(--dark);}
    .badge-arriendo{background:var(--dark);color:#fff;}
    .table th{font-size:.78rem;text-transform:uppercase;letter-spacing:1px;color:#aaa;}
    .table td{vertical-align:middle;font-size:.9rem;}
  </style>
</head>
<body>
<nav class="sidebar">
  <div class="sidebar-brand"><i class="fas fa-building me-2"></i>InmoVista</div>
  <div style="padding:1rem 0;">
    <div class="menu-label">Principal</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/dashboard"><i class="fas fa-tachometer-alt"></i> Dashboard</a></div>
    <div class="menu-label">Gestión</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/admin?accion=usuarios"><i class="fas fa-users"></i> Usuarios</a></div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/admin?accion=propiedades" class="active"><i class="fas fa-home"></i> Propiedades</a></div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/admin?accion=reportes"><i class="fas fa-chart-bar"></i> Reportes</a></div>
    <div class="menu-label">Cuenta</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/logout"><i class="fas fa-sign-out-alt"></i> Cerrar Sesión</a></div>
  </div>
</nav>
<div class="topbar">
  <span style="font-family:'Playfair Display',serif;font-size:1.3rem;font-weight:700;">Gestión de Propiedades</span>
  <span class="badge bg-danger px-3 py-2 rounded-pill">ADMIN</span>
</div>
<div class="main-content">
  <div class="data-card">
    <h5 style="font-family:'Playfair Display',serif;" class="mb-3">Todas las Propiedades (${propiedades.size()})</h5>
    <div class="table-responsive">
      <table class="table table-hover">
        <thead><tr>
          <th>Foto</th><th>Título</th><th>Ciudad</th><th>Tipo</th><th>Operación</th><th>Precio</th><th>Estado</th><th>Acciones</th>
        </tr></thead>
        <tbody>
          <c:forEach var="p" items="${propiedades}">
            <tr>
              <td><img src="${p.fotoUrl}" style="width:50px;height:40px;object-fit:cover;border-radius:6px;" onerror="this.src='https://via.placeholder.com/50x40'"/></td>
              <td><strong>${p.titulo}</strong></td>
              <td>${p.ciudad}</td>
              <td>${p.tipoLabel}</td>
              <td><span class="badge ${p.operacionBadgeClass} rounded-pill px-2">${p.operacionLabel}</span></td>
              <td style="color:var(--gold);font-weight:700;">${p.precioFormateado}</td>
              <td>
                <c:choose>
                  <c:when test="${p.disponible}"><span class="badge bg-success rounded-pill">Disponible</span></c:when>
                  <c:otherwise><span class="badge bg-secondary rounded-pill">No disponible</span></c:otherwise>
                </c:choose>
              </td>
              <td>
                <a href="${pageContext.request.contextPath}/propiedades?accion=detalle&id=${p.id}" class="btn btn-sm btn-outline-primary rounded-pill me-1">Ver</a>
                <a href="${pageContext.request.contextPath}/propiedades?accion=eliminar&id=${p.id}"
                   class="btn btn-sm btn-outline-danger rounded-pill"
                   onclick="return confirm('¿Eliminar esta propiedad?')">Eliminar</a>
              </td>
            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
