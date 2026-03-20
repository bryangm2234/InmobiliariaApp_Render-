<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>${propiedad.titulo} – InmoVista</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;900&family=Nunito:wght@300;400;600;700&display=swap" rel="stylesheet"/>
  <style>
    :root{--gold:#C9A84C;--dark:#0D1B2A;}
    body{font-family:'Nunito',sans-serif;background:#F0F2F5;}
    .topbar{background:var(--dark);padding:1rem 2rem;display:flex;align-items:center;justify-content:space-between;}
    .topbar-brand{font-family:'Playfair Display',serif;font-size:1.3rem;color:var(--gold);}
    .hero-img{width:100%;height:420px;object-fit:cover;border-radius:20px;box-shadow:0 10px 40px rgba(0,0,0,0.15);}
    .detail-card{background:#fff;border-radius:20px;padding:2rem;box-shadow:0 4px 20px rgba(0,0,0,0.07);}
    .price-tag{font-family:'Playfair Display',serif;font-size:2rem;color:var(--dark);font-weight:900;}
    .feature-pill{background:#f5f0e8;border-radius:10px;padding:.6rem 1rem;font-size:.88rem;font-weight:600;color:var(--dark);}
    .badge-venta{background:var(--gold);color:var(--dark);}
    .badge-arriendo{background:var(--dark);color:#fff;}
    .cita-card{background:var(--dark);border-radius:20px;padding:2rem;color:#fff;}
    .cita-card h5{font-family:'Playfair Display',serif;font-size:1.3rem;color:var(--gold);}
    .form-control,.form-select{border-radius:10px;border:2px solid rgba(255,255,255,0.2);background:rgba(255,255,255,0.1);color:#fff;padding:.7rem 1rem;}
    .form-control:focus,.form-select:focus{border-color:var(--gold);box-shadow:0 0 0 3px rgba(201,168,76,.25);background:rgba(255,255,255,0.15);}
    .form-control::placeholder{color:rgba(255,255,255,0.5);}
    .form-label{color:rgba(255,255,255,0.8);font-size:.88rem;font-weight:600;}
    .btn-cita{background:var(--gold);color:var(--dark);border:none;border-radius:12px;padding:.8rem;font-weight:700;font-size:.95rem;width:100%;transition:all .3s;}
    .btn-cita:hover{background:#b8941f;transform:translateY(-2px);}
  </style>
</head>
<body>
<div class="topbar">
  <div class="topbar-brand"><i class="fas fa-building me-2"></i>InmoVista</div>
  <div class="d-flex gap-2">
    <a href="javascript:history.back()" class="btn btn-sm btn-outline-light rounded-pill">
      <i class="fas fa-arrow-left me-1"></i>Volver
    </a>
    <c:if test="${not empty sessionScope.usuario}">
      <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-sm rounded-pill" style="background:var(--gold);color:var(--dark);font-weight:700;">Mi Panel</a>
    </c:if>
  </div>
</div>

<c:choose>
  <c:when test="${empty propiedad}">
    <div class="container py-5 text-center">
      <h4>Propiedad no encontrada</h4>
      <a href="${pageContext.request.contextPath}/propiedades?accion=buscar" class="btn btn-dark rounded-pill mt-3">Ver Propiedades</a>
    </div>
  </c:when>
  <c:otherwise>
    <div class="container py-4">
      <div class="row g-4">
        <!-- LEFT: DETAIL -->
        <div class="col-lg-7">
          <img src="${propiedad.fotoUrl}" alt="${propiedad.titulo}" class="hero-img mb-4"
               onerror="this.src='https://via.placeholder.com/800x420?text=Propiedad'"/>
          <div class="detail-card">
            <div class="d-flex flex-wrap gap-2 mb-3">
              <span class="badge ${propiedad.operacionBadgeClass} rounded-pill px-3 py-2 fs-6">${propiedad.operacionLabel}</span>
              <span class="badge bg-light text-dark rounded-pill px-3 py-2 fs-6">${propiedad.tipoLabel}</span>
              <c:if test="${propiedad.destacada}">
                <span class="badge rounded-pill px-3 py-2 fs-6" style="background:var(--gold);color:var(--dark);">⭐ Destacada</span>
              </c:if>
            </div>
            <h1 style="font-family:'Playfair Display',serif;font-size:1.8rem;" class="mb-2">${propiedad.titulo}</h1>
            <p class="text-muted mb-3">
              <i class="fas fa-map-marker-alt me-1" style="color:var(--gold)"></i>
              ${propiedad.direccion}<c:if test="${not empty propiedad.barrio}">, ${propiedad.barrio}</c:if>, ${propiedad.ciudad}
            </p>
            <div class="price-tag mb-4">${propiedad.precioFormateado}
              <c:if test="${propiedad.operacion == 'arriendo'}"><small style="font-size:.9rem;color:#888;">/mes</small></c:if>
            </div>

            <!-- FEATURES -->
            <div class="d-flex flex-wrap gap-2 mb-4">
              <c:if test="${propiedad.habitaciones > 0}">
                <div class="feature-pill"><i class="fas fa-bed me-1" style="color:var(--gold)"></i>${propiedad.habitaciones} Habitaciones</div>
              </c:if>
              <c:if test="${propiedad.banos > 0}">
                <div class="feature-pill"><i class="fas fa-bath me-1" style="color:var(--gold)"></i>${propiedad.banos} Baños</div>
              </c:if>
              <c:if test="${propiedad.areaM2 > 0}">
                <div class="feature-pill"><i class="fas fa-vector-square me-1" style="color:var(--gold)"></i>${propiedad.areaM2} m²</div>
              </c:if>
              <c:if test="${propiedad.parqueadero}">
                <div class="feature-pill"><i class="fas fa-car me-1" style="color:var(--gold)"></i>Parqueadero</div>
              </c:if>
            </div>

            <h5 class="fw-bold mb-2">Descripción</h5>
            <p class="text-muted" style="line-height:1.8;">${propiedad.descripcion}</p>

            <hr/>
            <p class="text-muted mb-0" style="font-size:.85rem;">
              <i class="fas fa-user me-1"></i>Publicado por: <strong>${propiedad.nombreInmobiliaria}</strong>
            </p>
          </div>
        </div>

        <!-- RIGHT: CITA FORM -->
        <div class="col-lg-5">
          <div class="cita-card sticky-top" style="top:1rem;">
            <h5><i class="fas fa-calendar-plus me-2"></i>Agendar Visita</h5>
            <p style="color:rgba(255,255,255,0.6);font-size:.88rem;">Completa el formulario y un asesor confirmará tu cita.</p>

            <c:choose>
              <c:when test="${empty sessionScope.usuario}">
                <div class="text-center py-3">
                  <p style="color:rgba(255,255,255,0.7);">Debes iniciar sesión para agendar una visita.</p>
                  <a href="${pageContext.request.contextPath}/login" class="btn btn-cita">
                    <i class="fas fa-sign-in-alt me-2"></i>Iniciar Sesión
                  </a>
                  <p class="mt-2" style="font-size:.82rem;color:rgba(255,255,255,0.5);">
                    ¿No tienes cuenta? <a href="${pageContext.request.contextPath}/registro" style="color:var(--gold);">Regístrate gratis</a>
                  </p>
                </div>
              </c:when>
              <c:when test="${sessionScope.usuario.rol == 'cliente'}">
                <form action="${pageContext.request.contextPath}/citas" method="post">
                  <input type="hidden" name="idPropiedad" value="${propiedad.id}"/>
                  <div class="mb-3">
                    <label class="form-label">📅 Fecha de la visita</label>
                    <input type="date" name="fechaCita" class="form-control" required/>
                  </div>
                  <div class="mb-3">
                    <label class="form-label">🕐 Hora preferida</label>
                    <select name="horaCita" class="form-select" required>
                      <option value="">Seleccionar...</option>
                      <option value="09:00">9:00 AM</option>
                      <option value="10:00">10:00 AM</option>
                      <option value="11:00">11:00 AM</option>
                      <option value="14:00">2:00 PM</option>
                      <option value="15:00">3:00 PM</option>
                      <option value="16:00">4:00 PM</option>
                    </select>
                  </div>
                  <div class="mb-4">
                    <label class="form-label">📝 Notas adicionales</label>
                    <textarea name="notas" class="form-control" rows="3" placeholder="¿Algo que quieras saber antes de la visita?"></textarea>
                  </div>
                  <button type="submit" class="btn-cita">
                    <i class="fas fa-calendar-check me-2"></i>Solicitar Visita
                  </button>
                </form>
              </c:when>
              <c:otherwise>
                <div class="text-center py-3">
                  <p style="color:rgba(255,255,255,0.7);">Solo los clientes pueden agendar visitas.</p>
                </div>
              </c:otherwise>
            </c:choose>

            <!-- CONTACT INFO -->
            <div class="mt-4 pt-3" style="border-top:1px solid rgba(255,255,255,0.15);">
              <p style="color:rgba(255,255,255,0.5);font-size:.8rem;margin:0;">¿Prefieres contacto directo?</p>
              <div class="d-flex gap-3 mt-2">
                <a href="tel:+576012345678" class="btn btn-sm btn-outline-light rounded-pill" style="font-size:.8rem;">
                  <i class="fas fa-phone me-1"></i>Llamar
                </a>
                <a href="https://wa.me/573001234567" class="btn btn-sm rounded-pill" style="background:#25D366;color:#fff;font-size:.8rem;">
                  <i class="fab fa-whatsapp me-1"></i>WhatsApp
                </a>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </c:otherwise>
</c:choose>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
  // Fecha mínima = mañana
  const fechaInput = document.querySelector('input[type=date]');
  if (fechaInput) {
    const tomorrow = new Date();
    tomorrow.setDate(tomorrow.getDate() + 1);
    fechaInput.min = tomorrow.toISOString().split('T')[0];
  }
</script>
</body>
</html>
