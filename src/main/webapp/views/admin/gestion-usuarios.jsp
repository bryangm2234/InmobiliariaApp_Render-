<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Gestión de Usuarios – InmoVista</title>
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
    .table th{font-size:.78rem;text-transform:uppercase;letter-spacing:1px;color:#aaa;}
    .table td{vertical-align:middle;font-size:.9rem;}
    .badge-admin{background:#0D1B2A;color:#fff;}
    .badge-cliente{background:#17a2b8;color:#fff;}
    .badge-inm{background:var(--gold);color:var(--dark);}
    .badge-usuario{background:#6c757d;color:#fff;}
    #searchInput{border-radius:10px;border:2px solid #e8e0d0;padding:.6rem 1rem;}
    #searchInput:focus{border-color:var(--gold);box-shadow:0 0 0 3px rgba(201,168,76,.15);}
  </style>
</head>
<body>
<nav class="sidebar">
  <div class="sidebar-brand"><i class="fas fa-building me-2"></i>InmoVista</div>
  <div style="padding:1rem 0;">
    <div class="menu-label">Principal</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/dashboard"><i class="fas fa-tachometer-alt"></i> Dashboard</a></div>
    <div class="menu-label">Gestión</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/admin?accion=usuarios" class="active"><i class="fas fa-users"></i> Usuarios</a></div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/admin?accion=propiedades"><i class="fas fa-home"></i> Propiedades</a></div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/admin?accion=reportes"><i class="fas fa-chart-bar"></i> Reportes</a></div>
    <div class="menu-label">Cuenta</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/logout"><i class="fas fa-sign-out-alt"></i> Cerrar Sesión</a></div>
  </div>
</nav>
<div class="topbar">
  <span style="font-family:'Playfair Display',serif;font-size:1.3rem;font-weight:700;">Gestión de Usuarios</span>
  <span class="badge bg-danger px-3 py-2 rounded-pill">ADMIN</span>
</div>
<div class="main-content">
  <div class="data-card">
    <div class="d-flex justify-content-between align-items-center mb-3">
      <h5 style="font-family:'Playfair Display',serif;margin:0;">Todos los Usuarios (${usuarios.size()})</h5>
      <input type="text" id="searchInput" placeholder="🔍 Buscar usuario..." oninput="filtrar(this.value)" style="width:250px;"/>
    </div>
    <div class="table-responsive">
      <table class="table table-hover" id="usersTable">
        <thead><tr>
          <th>#</th><th>Nombre</th><th>Email</th><th>Rol</th><th>Ciudad</th><th>Estado</th><th>Acciones</th>
        </tr></thead>
        <tbody>
          <c:forEach var="u" items="${usuarios}" varStatus="s">
            <tr>
              <td class="text-muted">${u.id}</td>
              <td><strong>${u.nombreCompleto}</strong></td>
              <td style="font-size:.85rem;">${u.email}</td>
              <td>
                <c:choose>
                  <c:when test="${u.rol=='admin'}"><span class="badge badge-admin rounded-pill px-3">Admin</span></c:when>
                  <c:when test="${u.rol=='inmobiliaria'}"><span class="badge badge-inm rounded-pill px-3">Inmobiliaria</span></c:when>
                  <c:when test="${u.rol=='cliente'}"><span class="badge badge-cliente rounded-pill px-3">Cliente</span></c:when>
                  <c:otherwise><span class="badge badge-usuario rounded-pill px-3">Usuario</span></c:otherwise>
                </c:choose>
              </td>
              <td>${u.ciudad}</td>
              <td>
                <c:choose>
                  <c:when test="${u.activo}"><span class="badge bg-success rounded-pill px-3">Activo</span></c:when>
                  <c:otherwise><span class="badge bg-secondary rounded-pill px-3">Inactivo</span></c:otherwise>
                </c:choose>
              </td>
              <td>
                <c:if test="${u.rol != 'admin'}">
                  <c:choose>
                    <c:when test="${u.activo}">
                      <a href="${pageContext.request.contextPath}/admin?accion=toggleUsuario&id=${u.id}&activo=false"
                         class="btn btn-sm btn-outline-danger rounded-pill"
                         onclick="return confirm('¿Desactivar usuario?')">
                        <i class="fas fa-ban"></i> Desactivar
                      </a>
                    </c:when>
                    <c:otherwise>
                      <a href="${pageContext.request.contextPath}/admin?accion=toggleUsuario&id=${u.id}&activo=true"
                         class="btn btn-sm btn-outline-success rounded-pill">
                        <i class="fas fa-check"></i> Activar
                      </a>
                    </c:otherwise>
                  </c:choose>
                </c:if>
              </td>
            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
  function filtrar(q) {
    const rows = document.querySelectorAll('#usersTable tbody tr');
    rows.forEach(row => {
      row.style.display = row.textContent.toLowerCase().includes(q.toLowerCase()) ? '' : 'none';
    });
  }
</script>
</body>
</html>
