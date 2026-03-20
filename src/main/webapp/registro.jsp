<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Registrarse – InmoVista</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;900&family=Nunito:wght@300;400;600;700&display=swap" rel="stylesheet"/>
  <style>
    :root { --gold: #C9A84C; --dark: #0D1B2A; }
    body { font-family: 'Nunito', sans-serif; min-height: 100vh; background: linear-gradient(135deg, var(--dark) 0%, #1B2A3B 100%); display: flex; align-items: center; justify-content: center; padding: 2rem 1rem; }
    .reg-card { background: #fff; border-radius: 24px; padding: 2.5rem; box-shadow: 0 30px 80px rgba(0,0,0,0.4); width: 100%; max-width: 580px; }
    .brand { font-family: 'Playfair Display', serif; font-size: 1.8rem; color: var(--gold); }
    .form-control, .form-select { border-radius: 10px; border: 2px solid #e8e0d0; padding: .65rem 1rem; font-size: .95rem; }
    .form-control:focus, .form-select:focus { border-color: var(--gold); box-shadow: 0 0 0 3px rgba(201,168,76,.15); }
    .btn-register { background: var(--dark); color: #fff; border: none; border-radius: 12px; padding: .8rem; font-weight: 700; font-size: 1rem; width: 100%; transition: all .3s; }
    .btn-register:hover { background: var(--gold); color: var(--dark); transform: translateY(-2px); }
    .role-btn { border: 2px solid #e8e0d0; border-radius: 12px; padding: 1rem; text-align: center; cursor: pointer; transition: all .2s; }
    .role-btn:hover, .role-btn.selected { border-color: var(--gold); background: #fdf8ee; }
    .role-btn i { font-size: 1.5rem; color: var(--gold); display: block; margin-bottom: .5rem; }
    .alert-custom { background: #fff3cd; border: 1.5px solid var(--gold); border-radius: 10px; color: #7a5c00; padding: .75rem 1rem; font-size: .92rem; }
  </style>
</head>
<body>
<div class="reg-card">
  <div class="d-flex align-items-center gap-3 mb-4">
    <div class="brand"><i class="fas fa-building me-2"></i>InmoVista</div>
    <div>
      <h4 class="mb-0 fw-bold" style="font-family:'Playfair Display',serif;">Crear Cuenta</h4>
      <p class="text-muted mb-0" style="font-size:.85rem;">Regístrate gratis en minutos</p>
    </div>
  </div>

  <c:if test="${not empty error}">
    <div class="alert-custom mb-3"><i class="fas fa-exclamation-triangle me-2"></i>${error}</div>
  </c:if>

  <form action="${pageContext.request.contextPath}/registro" method="post" id="regForm">

    <!-- TIPO DE ROL -->
    <div class="mb-4">
      <label class="form-label fw-bold">¿Cómo deseas registrarte?</label>
      <div class="row g-3">
        <div class="col-6">
          <div class="role-btn selected" id="btnCliente" onclick="selectRol('cliente')">
            <i class="fas fa-user"></i>
            <strong>Cliente</strong>
            <p class="text-muted mb-0" style="font-size:.78rem;">Busco propiedades para comprar o arrendar</p>
          </div>
        </div>
        <div class="col-6">
          <div class="role-btn" id="btnInmobiliaria" onclick="selectRol('inmobiliaria')">
            <i class="fas fa-building"></i>
            <strong>Inmobiliaria</strong>
            <p class="text-muted mb-0" style="font-size:.78rem;">Publico y gestiono propiedades</p>
          </div>
        </div>
      </div>
      <input type="hidden" name="rol" id="rolInput" value="cliente"/>
    </div>

    <div class="row g-3">
      <div class="col-md-6">
        <label class="form-label fw-600 small">Nombre *</label>
        <input type="text" name="nombre" class="form-control" placeholder="Tu nombre" required/>
      </div>
      <div class="col-md-6">
        <label class="form-label fw-600 small">Apellido *</label>
        <input type="text" name="apellido" class="form-control" placeholder="Tu apellido" required/>
      </div>
      <div class="col-12">
        <label class="form-label fw-600 small">Correo Electrónico *</label>
        <input type="email" name="email" class="form-control" placeholder="tu@email.com" required/>
      </div>
      <div class="col-md-6">
        <label class="form-label fw-600 small">Contraseña *</label>
        <input type="password" name="password" id="pwd" class="form-control" placeholder="Mínimo 6 caracteres" required minlength="6"/>
      </div>
      <div class="col-md-6">
        <label class="form-label fw-600 small">Confirmar Contraseña *</label>
        <input type="password" name="password2" id="pwd2" class="form-control" placeholder="Repite la contraseña" required/>
      </div>
      <div class="col-md-6">
        <label class="form-label fw-600 small">Teléfono</label>
        <input type="tel" name="telefono" class="form-control" placeholder="3001234567"/>
      </div>
      <div class="col-md-6">
        <label class="form-label fw-600 small">Ciudad</label>
        <input type="text" name="ciudad" class="form-control" placeholder="Ej: Bogotá"/>
      </div>
    </div>

    <div class="mt-4">
      <button type="submit" class="btn-register">
        <i class="fas fa-user-plus me-2"></i>Crear Cuenta
      </button>
    </div>

    <p class="text-center mt-3 mb-0" style="font-size:.9rem;">¿Ya tienes cuenta?
      <a href="${pageContext.request.contextPath}/login" style="color:var(--gold);font-weight:700;">Iniciar Sesión</a>
    </p>
  </form>
</div>

<script>
  function selectRol(rol) {
    document.getElementById('rolInput').value = rol;
    document.getElementById('btnCliente').classList.toggle('selected', rol === 'cliente');
    document.getElementById('btnInmobiliaria').classList.toggle('selected', rol === 'inmobiliaria');
  }
  document.getElementById('regForm').addEventListener('submit', function(e) {
    const p1 = document.getElementById('pwd').value;
    const p2 = document.getElementById('pwd2').value;
    if (p1 !== p2) {
      e.preventDefault();
      alert('Las contraseñas no coinciden.');
    }
  });
</script>
</body>
</html>
