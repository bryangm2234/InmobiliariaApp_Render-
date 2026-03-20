<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Propiedades – InmoVista</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Nunito:wght@300;400;600;700&display=swap" rel="stylesheet"/>
  <style>
    :root{--gold:#C9A84C;--dark:#0D1B2A;}
    body{font-family:'Nunito',sans-serif;background:#F0F2F5;}
    .topbar{background:var(--dark);padding:1rem 2rem;display:flex;align-items:center;justify-content:space-between;}
    .topbar-brand{font-family:'Playfair Display',serif;font-size:1.3rem;color:var(--gold);}
    .filter-card{background:#fff;border-radius:16px;padding:1.5rem;box-shadow:0 4px 15px rgba(0,0,0,0.06);}
    .form-control,.form-select{border-radius:10px;border:2px solid #e8e0d0;padding:.6rem 1rem;font-size:.9rem;}
    .form-control:focus,.form-select:focus{border-color:var(--gold);box-shadow:0 0 0 3px rgba(201,168,76,.15);}
    .btn-search{background:var(--dark);color:#fff;border:none;border-radius:10px;padding:.65rem 1.5rem;font-weight:700;transition:all .3s;}
    .btn-search:hover{background:var(--gold);color:var(--dark);}
    .prop-card{background:#fff;border-radius:16px;overflow:hidden;box-shadow:0 4px 15px rgba(0,0,0,0.07);transition:transform .3s;}
    .prop-card:hover{transform:translateY(-6px);}
    .prop-card img{height:210px;object-fit:cover;width:100%;transition:transform .4s;}
    .prop-card:hover img{transform:scale(1.05);}
    .badge-venta{background:var(--gold);color:var(--dark);}
    .badge-arriendo{background:var(--dark);color:#fff;}
    .prop-price{font-family:'Playfair Display',serif;font-size:1.2rem;color:var(--dark);font-weight:700;}
    .btn-ver{background:var(--dark);color:#fff;border:none;border-radius:8px;padding:.5rem 1rem;font-weight:700;font-size:.88rem;transition:all .3s;width:100%;}
    .btn-ver:hover{background:var(--gold);color:var(--dark);}
  </style>
</head>
<body>
<div class="topbar">
  <div class="topbar-brand"><i class="fas fa-building me-2"></i>InmoVista</div>
  <div class="d-flex gap-2">
    <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-sm btn-outline-light rounded-pill">
      <i class="fas fa-home me-1"></i>Inicio
    </a>
    <c:if test="${not empty sessionScope.usuario}">
      <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-sm rounded-pill" style="background:var(--gold);color:var(--dark);font-weight:700;">Mi Panel</a>
    </c:if>
  </div>
</div>

<div class="container py-4">
  <!-- FILTROS -->
  <div class="filter-card mb-4">
    <h5 style="font-family:'Playfair Display',serif;" class="mb-3">🔍 Filtrar Propiedades</h5>
    <form action="${pageContext.request.contextPath}/propiedades" method="get">
      <input type="hidden" name="accion" value="buscar"/>
      <div class="row g-2 align-items-end">
        <div class="col-6 col-md-2">
          <label class="form-label fw-bold small">Tipo</label>
          <select name="tipo" class="form-select">
            <option value="">Todos</option>
            <option value="casa"        ${filtroTipo == 'casa'        ? 'selected' : ''}>🏠 Casa</option>
            <option value="apartamento" ${filtroTipo == 'apartamento' ? 'selected' : ''}>🏢 Apto</option>
            <option value="terreno"     ${filtroTipo == 'terreno'     ? 'selected' : ''}>🌿 Terreno</option>
            <option value="local"       ${filtroTipo == 'local'       ? 'selected' : ''}>🏪 Local</option>
            <option value="finca"       ${filtroTipo == 'finca'       ? 'selected' : ''}>🌄 Finca</option>
          </select>
        </div>
        <div class="col-6 col-md-2">
          <label class="form-label fw-bold small">Operación</label>
          <select name="operacion" class="form-select">
            <option value="">Todas</option>
            <option value="venta"    ${filtroOperacion == 'venta'    ? 'selected' : ''}>Venta</option>
            <option value="arriendo" ${filtroOperacion == 'arriendo' ? 'selected' : ''}>Arriendo</option>
          </select>
        </div>
        <div class="col-md-2">
          <label class="form-label fw-bold small">Ciudad</label>
          <input type="text" name="ciudad" class="form-control" placeholder="Ej: Bogotá" value="${filtroCiudad}"/>
        </div>
        <div class="col-6 col-md-2">
          <label class="form-label fw-bold small">Precio Mín.</label>
          <input type="number" name="precioMin" class="form-control" placeholder="0"/>
        </div>
        <div class="col-6 col-md-2">
          <label class="form-label fw-bold small">Precio Máx.</label>
          <input type="number" name="precioMax" class="form-control" placeholder="Sin límite"/>
        </div>
        <div class="col-md-2">
          <button type="submit" class="btn-search w-100">
            <i class="fas fa-search me-1"></i>Buscar
          </button>
        </div>
      </div>
    </form>
  </div>

  <!-- RESULTADOS -->
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h5 style="font-family:'Playfair Display',serif;">
      <c:choose>
        <c:when test="${empty propiedades}">Sin resultados</c:when>
        <c:otherwise>${propiedades.size()} propiedades encontradas</c:otherwise>
      </c:choose>
    </h5>
  </div>

  <c:choose>
    <c:when test="${empty propiedades}">
      <div class="text-center py-5 bg-white rounded-3">
        <i class="fas fa-search fa-3x text-muted mb-3"></i>
        <h5>No se encontraron propiedades</h5>
        <p class="text-muted">Intenta con otros filtros de búsqueda.</p>
      </div>
    </c:when>
    <c:otherwise>
      <div class="row g-4">
        <c:forEach var="p" items="${propiedades}">
          <div class="col-md-6 col-lg-4">
            <div class="prop-card">
              <div class="overflow-hidden">
                <img src="${p.fotoUrl}" alt="${p.titulo}" onerror="this.src='https://via.placeholder.com/400x210?text=Propiedad'"/>
              </div>
              <div class="p-3">
                <div class="d-flex justify-content-between mb-2">
                  <span class="badge ${p.operacionBadgeClass} rounded-pill px-3 py-2">${p.operacionLabel}</span>
                  <small class="text-muted align-self-center">${p.tipoLabel}</small>
                </div>
                <h6 class="fw-bold mb-1">${p.titulo}</h6>
                <p class="text-muted mb-2" style="font-size:.83rem;">
                  <i class="fas fa-map-marker-alt me-1" style="color:var(--gold)"></i>${p.ciudad}
                  <c:if test="${not empty p.barrio}">, ${p.barrio}</c:if>
                </p>
                <div class="d-flex gap-3 text-muted mb-2" style="font-size:.82rem;">
                  <c:if test="${p.habitaciones > 0}"><span><i class="fas fa-bed me-1"></i>${p.habitaciones}</span></c:if>
                  <c:if test="${p.banos > 0}"><span><i class="fas fa-bath me-1"></i>${p.banos}</span></c:if>
                  <c:if test="${p.areaM2 > 0}"><span><i class="fas fa-vector-square me-1"></i>${p.areaM2} m²</span></c:if>
                </div>
                <div class="prop-price mb-3">${p.precioFormateado}</div>
                <a href="${pageContext.request.contextPath}/propiedades?accion=detalle&id=${p.id}" class="btn btn-ver">
                  Ver Detalles <i class="fas fa-arrow-right ms-1"></i>
                </a>
              </div>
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
