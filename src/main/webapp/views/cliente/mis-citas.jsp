<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"/>
  <title>Mis Citas – InmoVista</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Nunito:wght@400;600;700&display=swap" rel="stylesheet"/>
  <style>
    :root{--gold:#C9A84C;--dark:#0D1B2A;}
    body{font-family:'Nunito',sans-serif;background:#F0F2F5;}
    .topbar{background:var(--dark);padding:1rem 2rem;display:flex;align-items:center;justify-content:space-between;}
    .topbar-brand{font-family:'Playfair Display',serif;font-size:1.3rem;color:var(--gold);}
    .cita-card{background:#fff;border-radius:14px;padding:1.5rem;box-shadow:0 4px 15px rgba(0,0,0,.07);border-left:5px solid var(--gold);}
    .badge-success{background:#28a745;color:#fff;}
    .badge-warning{background:#ffc107;color:#000;}
    .badge-danger{background:#dc3545;color:#fff;}
    .badge-secondary{background:#6c757d;color:#fff;}
  </style>
</head>
<body>
<div class="topbar">
  <div class="topbar-brand"><i class="fas fa-building me-2"></i>InmoVista</div>
  <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-sm rounded-pill" style="background:var(--gold);color:var(--dark);font-weight:700;">
    <i class="fas fa-arrow-left me-1"></i>Mi Panel
  </a>
</div>
<div class="container py-4">
  <h3 style="font-family:'Playfair Display',serif;" class="mb-4">📅 Mis Citas</h3>
  <c:choose>
    <c:when test="${empty citas}">
      <div class="text-center py-5 bg-white rounded-3">
        <i class="fas fa-calendar-times fa-3x text-muted mb-3"></i>
        <h5>No tienes citas agendadas</h5>
        <a href="${pageContext.request.contextPath}/propiedades?accion=buscar" class="btn btn-dark rounded-pill mt-2">Buscar Propiedades</a>
      </div>
    </c:when>
    <c:otherwise>
      <div class="row g-3">
        <c:forEach var="cita" items="${citas}">
          <div class="col-md-6">
            <div class="cita-card">
              <div class="d-flex justify-content-between align-items-start mb-2">
                <h6 class="fw-bold mb-0">${cita.titulopropiedad}</h6>
                <span class="badge ${cita.estadoBadgeClass} rounded-pill px-3">${cita.estadoLabel}</span>
              </div>
              <p class="text-muted mb-1" style="font-size:.88rem;">
                <i class="fas fa-calendar me-1" style="color:var(--gold)"></i>${cita.fechaCita}
                &nbsp;<i class="fas fa-clock me-1" style="color:var(--gold)"></i>${cita.horaCita}
              </p>
              <c:if test="${not empty cita.notas}">
                <p class="text-muted mb-0" style="font-size:.85rem;"><i class="fas fa-comment me-1"></i>${cita.notas}</p>
              </c:if>
            </div>
          </div>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
