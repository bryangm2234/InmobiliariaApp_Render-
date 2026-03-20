<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"/>
  <title>Solicitudes de Citas – InmoVista</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Nunito:wght@400;600;700&display=swap" rel="stylesheet"/>
  <style>
    :root{--gold:#C9A84C;--dark:#0D1B2A;--sidebar-w:250px;}
    body{font-family:'Nunito',sans-serif;background:#F0F2F5;}
    .sidebar{position:fixed;top:0;left:0;width:var(--sidebar-w);height:100vh;background:var(--dark);z-index:1000;overflow-y:auto;}
    .sidebar-brand{padding:1.5rem;border-bottom:1px solid rgba(255,255,255,.08);font-family:'Playfair Display',serif;font-size:1.3rem;color:var(--gold);}
    .menu-label{color:rgba(255,255,255,.3);font-size:.7rem;text-transform:uppercase;letter-spacing:2px;padding:.75rem 1.5rem .2rem;}
    .menu-item a{display:flex;align-items:center;gap:.8rem;padding:.7rem 1.5rem;color:rgba(255,255,255,.7);text-decoration:none;font-weight:600;font-size:.9rem;transition:all .2s;border-left:3px solid transparent;}
    .menu-item a:hover,.menu-item a.active{background:rgba(201,168,76,.12);color:var(--gold);border-left-color:var(--gold);}
    .topbar{margin-left:var(--sidebar-w);background:#fff;padding:1rem 2rem;display:flex;align-items:center;justify-content:space-between;box-shadow:0 2px 8px rgba(0,0,0,.06);}
    .main-content{margin-left:var(--sidebar-w);padding:2rem;}
    .data-card{background:#fff;border-radius:16px;padding:1.5rem;box-shadow:0 4px 15px rgba(0,0,0,.06);}
    .badge-success{background:#28a745;color:#fff;}
    .badge-warning{background:#ffc107;color:#000;}
    .badge-danger{background:#dc3545;color:#fff;}
    .badge-secondary{background:#6c757d;color:#fff;}
  </style>
</head>
<body>
<nav class="sidebar">
  <div class="sidebar-brand"><i class="fas fa-building me-2"></i>InmoVista</div>
  <div style="padding:1rem 0;">
    <div class="menu-label">Principal</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/dashboard"><i class="fas fa-tachometer-alt"></i> Dashboard</a></div>
    <div class="menu-label">Clientes</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/citas" class="active"><i class="fas fa-calendar-alt"></i> Solicitudes Citas</a></div>
    <div class="menu-label">Cuenta</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/logout"><i class="fas fa-sign-out-alt"></i> Cerrar Sesión</a></div>
  </div>
</nav>
<div class="topbar">
  <span style="font-family:'Playfair Display',serif;font-size:1.3rem;font-weight:700;">Solicitudes de Visitas</span>
  <span class="badge rounded-pill px-3 py-2" style="background:var(--gold);color:var(--dark);">INMOBILIARIA</span>
</div>
<div class="main-content">
  <div class="data-card">
    <div class="table-responsive">
      <table class="table table-hover">
        <thead><tr>
          <th>Cliente</th><th>Propiedad</th><th>Fecha</th><th>Hora</th><th>Estado</th><th>Acciones</th>
        </tr></thead>
        <tbody>
          <c:choose>
            <c:when test="${empty citas}">
              <tr><td colspan="6" class="text-center py-4 text-muted">No hay solicitudes de citas.</td></tr>
            </c:when>
            <c:otherwise>
              <c:forEach var="cita" items="${citas}">
                <tr>
                  <td>
                    <strong>${cita.nombreCliente}</strong><br/>
                    <small class="text-muted">${cita.emailCliente}</small>
                  </td>
                  <td>${cita.titulopropiedad}</td>
                  <td>${cita.fechaCita}</td>
                  <td>${cita.horaCita}</td>
                  <td><span class="badge ${cita.estadoBadgeClass} rounded-pill px-3">${cita.estadoLabel}</span></td>
                  <td>
                    <c:if test="${cita.estado == 'pendiente'}">
                      <a href="${pageContext.request.contextPath}/citas?accion=aprobar&id=${cita.id}"
                         class="btn btn-success btn-sm rounded-pill me-1">✓ Aprobar</a>
                      <a href="${pageContext.request.contextPath}/citas?accion=rechazar&id=${cita.id}"
                         class="btn btn-danger btn-sm rounded-pill">✗ Rechazar</a>
                    </c:if>
                  </td>
                </tr>
              </c:forEach>
            </c:otherwise>
          </c:choose>
        </tbody>
      </table>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
