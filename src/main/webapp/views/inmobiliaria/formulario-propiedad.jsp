<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>${empty propiedad ? 'Nueva' : 'Editar'} Propiedad – InmoVista</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Nunito:wght@300;400;600;700&display=swap" rel="stylesheet"/>
  <style>
    :root { --gold:#C9A84C; --dark:#0D1B2A; }
    body { font-family:'Nunito',sans-serif; background:#F0F2F5; }
    .topbar { background:var(--dark); padding:1rem 2rem; display:flex; align-items:center; justify-content:space-between; }
    .topbar-brand { font-family:'Playfair Display',serif; font-size:1.3rem; color:var(--gold); }
    .form-card { background:#fff; border-radius:20px; padding:2.5rem; box-shadow:0 4px 20px rgba(0,0,0,0.08); max-width:860px; margin:2rem auto; }
    .form-control, .form-select { border-radius:10px; border:2px solid #e8e0d0; padding:.7rem 1rem; }
    .form-control:focus, .form-select:focus { border-color:var(--gold); box-shadow:0 0 0 3px rgba(201,168,76,.15); }
    .section-sep { border-top:2px dashed #e8e0d0; margin:2rem 0 1.5rem; padding-top:1.5rem; }
    .btn-save { background:var(--dark); color:#fff; border:none; border-radius:12px; padding:.8rem 2.5rem; font-weight:700; font-size:1rem; transition:all .3s; }
    .btn-save:hover { background:var(--gold); color:var(--dark); }
    .preview-img { width:100%; height:200px; object-fit:cover; border-radius:12px; border:2px dashed #e8e0d0; display:none; }
  </style>
</head>
<body>
<div class="topbar">
  <div class="topbar-brand"><i class="fas fa-building me-2"></i>InmoVista</div>
  <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-sm btn-outline-light rounded-pill">
    <i class="fas fa-arrow-left me-1"></i>Volver
  </a>
</div>

<div class="container px-3">
  <div class="form-card">
    <h3 style="font-family:'Playfair Display',serif;margin-bottom:.25rem;">
      <c:choose>
        <c:when test="${not empty propiedad}">✏️ Editar Propiedad</c:when>
        <c:otherwise>🏠 Nueva Propiedad</c:otherwise>
      </c:choose>
    </h3>
    <p class="text-muted mb-4">Completa los campos para publicar la propiedad.</p>

    <form action="${pageContext.request.contextPath}/propiedades" method="post">
      <c:if test="${not empty propiedad}">
        <input type="hidden" name="id" value="${propiedad.id}"/>
      </c:if>

      <!-- INFO BÁSICA -->
      <div class="row g-3">
        <div class="col-12">
          <label class="form-label fw-bold">Título de la propiedad *</label>
          <input type="text" name="titulo" class="form-control" placeholder="Ej: Casa moderna en El Poblado" required
                 value="${propiedad.titulo}"/>
        </div>
        <div class="col-md-6">
          <label class="form-label fw-bold">Tipo *</label>
          <select name="tipo" class="form-select" required>
            <option value="">Seleccionar...</option>
            <option value="casa"        ${propiedad.tipo == 'casa'        ? 'selected' : ''}>🏠 Casa</option>
            <option value="apartamento" ${propiedad.tipo == 'apartamento' ? 'selected' : ''}>🏢 Apartamento</option>
            <option value="terreno"     ${propiedad.tipo == 'terreno'     ? 'selected' : ''}>🌿 Terreno</option>
            <option value="local"       ${propiedad.tipo == 'local'       ? 'selected' : ''}>🏪 Local Comercial</option>
            <option value="finca"       ${propiedad.tipo == 'finca'       ? 'selected' : ''}>🌄 Finca</option>
          </select>
        </div>
        <div class="col-md-6">
          <label class="form-label fw-bold">Operación *</label>
          <select name="operacion" class="form-select" required>
            <option value="">Seleccionar...</option>
            <option value="venta"    ${propiedad.operacion == 'venta'    ? 'selected' : ''}>💰 En Venta</option>
            <option value="arriendo" ${propiedad.operacion == 'arriendo' ? 'selected' : ''}>🔑 En Arriendo</option>
          </select>
        </div>
        <div class="col-md-6">
          <label class="form-label fw-bold">Precio (COP) *</label>
          <input type="number" name="precio" class="form-control" placeholder="450000000" required min="0"
                 value="${propiedad.precio}"/>
        </div>
        <div class="col-md-6">
          <label class="form-label fw-bold">Área (m²)</label>
          <input type="number" name="areaM2" class="form-control" placeholder="120" min="0" step="0.01"
                 value="${propiedad.areaM2}"/>
        </div>
        <div class="col-12">
          <label class="form-label fw-bold">Descripción</label>
          <textarea name="descripcion" class="form-control" rows="4" placeholder="Describe la propiedad detalladamente...">${propiedad.descripcion}</textarea>
        </div>
      </div>

      <!-- UBICACIÓN -->
      <div class="section-sep">
        <h6 class="fw-bold mb-3"><i class="fas fa-map-marker-alt me-2" style="color:var(--gold)"></i>Ubicación</h6>
        <div class="row g-3">
          <div class="col-md-4">
            <label class="form-label fw-bold">Ciudad *</label>
            <input type="text" name="ciudad" class="form-control" placeholder="Bogotá" required value="${propiedad.ciudad}"/>
          </div>
          <div class="col-md-4">
            <label class="form-label fw-bold">Barrio</label>
            <input type="text" name="barrio" class="form-control" placeholder="El Poblado" value="${propiedad.barrio}"/>
          </div>
          <div class="col-md-4">
            <label class="form-label fw-bold">Dirección</label>
            <input type="text" name="direccion" class="form-control" placeholder="Calle 10 # 43-5" value="${propiedad.direccion}"/>
          </div>
        </div>
      </div>

      <!-- CARACTERÍSTICAS -->
      <div class="section-sep">
        <h6 class="fw-bold mb-3"><i class="fas fa-list me-2" style="color:var(--gold)"></i>Características</h6>
        <div class="row g-3">
          <div class="col-md-3">
            <label class="form-label fw-bold">Habitaciones</label>
            <input type="number" name="habitaciones" class="form-control" placeholder="3" min="0" value="${propiedad.habitaciones}"/>
          </div>
          <div class="col-md-3">
            <label class="form-label fw-bold">Baños</label>
            <input type="number" name="banos" class="form-control" placeholder="2" min="0" value="${propiedad.banos}"/>
          </div>
          <div class="col-md-3 d-flex align-items-end">
            <div class="form-check">
              <input class="form-check-input" type="checkbox" name="parqueadero" id="parq" ${propiedad.parqueadero ? 'checked' : ''}/>
              <label class="form-check-label fw-bold" for="parq">🚗 Parqueadero</label>
            </div>
          </div>
          <div class="col-md-3 d-flex align-items-end">
            <div class="form-check">
              <input class="form-check-input" type="checkbox" name="destacada" id="dest" ${propiedad.destacada ? 'checked' : ''}/>
              <label class="form-check-label fw-bold" for="dest">⭐ Destacada</label>
            </div>
          </div>
          <div class="col-md-3 d-flex align-items-end">
            <div class="form-check">
              <input class="form-check-input" type="checkbox" name="disponible" id="disp" ${empty propiedad || propiedad.disponible ? 'checked' : ''}/>
              <label class="form-check-label fw-bold" for="disp">✅ Disponible</label>
            </div>
          </div>
        </div>
      </div>

      <!-- FOTO -->
      <div class="section-sep">
        <h6 class="fw-bold mb-3"><i class="fas fa-image me-2" style="color:var(--gold)"></i>Foto Principal (URL)</h6>
        <input type="url" name="fotoUrl" id="fotoUrl" class="form-control mb-2"
               placeholder="https://images.unsplash.com/..."
               value="${propiedad.fotoUrl}"
               oninput="previewImg(this.value)"/>
        <img id="imgPreview" class="preview-img" src="${propiedad.fotoUrl}" alt="Vista previa"
             style="${not empty propiedad.fotoUrl ? 'display:block' : 'display:none'}"/>
        <small class="text-muted">Pega la URL de una imagen (Unsplash, etc.)</small>
      </div>

      <div class="d-flex gap-3 mt-4">
        <button type="submit" class="btn-save">
          <i class="fas fa-save me-2"></i>${empty propiedad ? 'Publicar Propiedad' : 'Guardar Cambios'}
        </button>
        <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-outline-secondary rounded-pill px-4 fw-bold">Cancelar</a>
      </div>
    </form>
  </div>
</div>

<script>
  function previewImg(url) {
    const img = document.getElementById('imgPreview');
    if (url) { img.src = url; img.style.display = 'block'; }
    else { img.style.display = 'none'; }
  }
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
