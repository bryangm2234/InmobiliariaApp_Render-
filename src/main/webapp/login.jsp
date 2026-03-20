<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Iniciar Sesión – InmoVista</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;900&family=Nunito:wght@300;400;600;700&display=swap" rel="stylesheet"/>
  <style>
    :root { --gold:#C9A84C; --dark:#0D1B2A; --mid:#1B2A3B; }
    * { box-sizing: border-box; margin: 0; padding: 0; }

    body {
      font-family: 'Nunito', sans-serif;
      min-height: 100vh;
      display: flex;
      background: var(--dark);
      overflow: hidden;
    }

    /* ── PANEL IZQUIERDO ── */
    .left-panel {
      flex: 1;
      background: linear-gradient(135deg, rgba(13,27,42,0.92) 0%, rgba(27,42,59,0.88) 100%),
                  url('https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=1200') center/cover no-repeat;
      display: flex;
      flex-direction: column;
      justify-content: center;
      padding: 4rem;
      position: relative;
      overflow: hidden;
    }
    .left-panel::before {
      content: '';
      position: absolute;
      top: -100px; right: -100px;
      width: 400px; height: 400px;
      border-radius: 50%;
      background: rgba(201,168,76,0.08);
      pointer-events: none;
    }
    .left-panel::after {
      content: '';
      position: absolute;
      bottom: -80px; left: -80px;
      width: 300px; height: 300px;
      border-radius: 50%;
      background: rgba(201,168,76,0.05);
      pointer-events: none;
    }
    .brand-logo {
      font-family: 'Playfair Display', serif;
      font-size: 2.5rem;
      color: var(--gold);
      margin-bottom: 1rem;
    }
    .brand-tagline {
      font-size: 1.1rem;
      color: rgba(255,255,255,0.6);
      max-width: 380px;
      line-height: 1.7;
      margin-bottom: 3rem;
    }
    .feature-item {
      display: flex;
      align-items: center;
      gap: 1rem;
      margin-bottom: 1.25rem;
    }
    .feature-icon {
      width: 44px; height: 44px;
      border-radius: 12px;
      background: rgba(201,168,76,0.15);
      border: 1px solid rgba(201,168,76,0.3);
      display: flex; align-items: center; justify-content: center;
      color: var(--gold);
      font-size: 1.1rem;
      flex-shrink: 0;
    }
    .feature-text strong {
      display: block;
      color: #fff;
      font-size: .95rem;
    }
    .feature-text span {
      color: rgba(255,255,255,0.5);
      font-size: .82rem;
    }
    .stats-row {
      display: flex;
      gap: 2rem;
      margin-top: 3rem;
      padding-top: 2rem;
      border-top: 1px solid rgba(255,255,255,0.1);
    }
    .stat-item strong {
      display: block;
      font-family: 'Playfair Display', serif;
      font-size: 1.8rem;
      color: var(--gold);
    }
    .stat-item span {
      color: rgba(255,255,255,0.5);
      font-size: .8rem;
      text-transform: uppercase;
      letter-spacing: 1px;
    }

    /* ── PANEL DERECHO ── */
    .right-panel {
      width: 480px;
      background: #fff;
      display: flex;
      flex-direction: column;
      justify-content: center;
      padding: 3rem;
      position: relative;
      overflow-y: auto;
    }
    .login-header {
      margin-bottom: 2rem;
    }
    .login-header h2 {
      font-family: 'Playfair Display', serif;
      font-size: 1.9rem;
      color: var(--dark);
      margin-bottom: .4rem;
    }
    .login-header p {
      color: #888;
      font-size: .92rem;
    }
    .form-label {
      font-weight: 700;
      font-size: .85rem;
      color: var(--dark);
      margin-bottom: .4rem;
    }
    .input-wrap { position: relative; }
    .input-wrap .icon {
      position: absolute;
      left: 1rem; top: 50%;
      transform: translateY(-50%);
      color: #ccc; font-size: .9rem;
    }
    .form-control {
      border-radius: 12px;
      border: 2px solid #eee;
      padding: .75rem 1rem .75rem 2.8rem;
      font-size: .95rem;
      transition: all .2s;
    }
    .form-control:focus {
      border-color: var(--gold);
      box-shadow: 0 0 0 3px rgba(201,168,76,.12);
      outline: none;
    }
    .toggle-pwd {
      position: absolute;
      right: 1rem; top: 50%;
      transform: translateY(-50%);
      color: #ccc; cursor: pointer;
      font-size: .9rem;
      transition: color .2s;
    }
    .toggle-pwd:hover { color: var(--gold); }
    .btn-login {
      background: var(--dark);
      color: #fff;
      border: none;
      border-radius: 12px;
      padding: .85rem;
      font-weight: 700;
      font-size: 1rem;
      width: 100%;
      cursor: pointer;
      transition: all .3s;
      margin-top: .5rem;
    }
    .btn-login:hover {
      background: var(--gold);
      color: var(--dark);
      transform: translateY(-2px);
      box-shadow: 0 8px 25px rgba(201,168,76,.3);
    }
    .alert-error {
      background: #fff3cd;
      border: 1.5px solid var(--gold);
      border-radius: 12px;
      color: #7a5c00;
      padding: .85rem 1rem;
      font-size: .9rem;
      margin-bottom: 1.5rem;
      display: flex;
      align-items: center;
      gap: .75rem;
    }
    .alert-success {
      background: #d4edda;
      border: 1.5px solid #28a745;
      border-radius: 12px;
      color: #155724;
      padding: .85rem 1rem;
      font-size: .9rem;
      margin-bottom: 1.5rem;
      display: flex;
      align-items: center;
      gap: .75rem;
    }
    .divider {
      text-align: center;
      color: #ddd;
      font-size: .82rem;
      margin: 1.5rem 0;
      position: relative;
    }
    .divider::before, .divider::after {
      content: '';
      position: absolute;
      top: 50%; width: 42%;
      height: 1px;
      background: #eee;
    }
    .divider::before { left: 0; }
    .divider::after { right: 0; }
    .register-link {
      text-align: center;
      font-size: .92rem;
      color: #888;
    }
    .register-link a {
      color: var(--gold);
      font-weight: 700;
      text-decoration: none;
    }
    .register-link a:hover { text-decoration: underline; }
    .back-link {
      text-align: center;
      margin-top: 1.5rem;
    }
    .back-link a {
      color: #bbb;
      font-size: .85rem;
      text-decoration: none;
      transition: color .2s;
    }
    .back-link a:hover { color: var(--gold); }

    /* Responsive */
    @media (max-width: 768px) {
      .left-panel { display: none; }
      .right-panel { width: 100%; padding: 2rem 1.5rem; }
    }
  </style>
</head>
<body>

<!-- PANEL IZQUIERDO -->
<div class="left-panel">
  <div style="position:relative;z-index:1;">
    <div class="brand-logo">
      <i class="fas fa-building me-2"></i>InmoVista
    </div>
    <p class="brand-tagline">
      La plataforma inmobiliaria más completa de Colombia. Encuentra, compra o arrienda tu propiedad ideal.
    </p>

    <div class="feature-item">
      <div class="feature-icon"><i class="fas fa-search"></i></div>
      <div class="feature-text">
        <strong>Búsqueda Inteligente</strong>
        <span>Filtra por tipo, precio, ciudad y más</span>
      </div>
    </div>
    <div class="feature-item">
      <div class="feature-icon"><i class="fas fa-calendar-check"></i></div>
      <div class="feature-text">
        <strong>Agenda Visitas</strong>
        <span>Citas fáciles con los asesores</span>
      </div>
    </div>
    <div class="feature-item">
      <div class="feature-icon"><i class="fas fa-shield-alt"></i></div>
      <div class="feature-text">
        <strong>100% Seguro</strong>
        <span>Transacciones protegidas y confiables</span>
      </div>
    </div>
    <div class="feature-item">
      <div class="feature-icon"><i class="fas fa-file-contract"></i></div>
      <div class="feature-text">
        <strong>Gestión Documental</strong>
        <span>Todo el proceso en un solo lugar</span>
      </div>
    </div>

    <div class="stats-row">
      <div class="stat-item">
        <strong>500+</strong>
        <span>Propiedades</span>
      </div>
      <div class="stat-item">
        <strong>1.2k</strong>
        <span>Clientes</span>
      </div>
      <div class="stat-item">
        <strong>10+</strong>
        <span>Años</span>
      </div>
    </div>
  </div>
</div>

<!-- PANEL DERECHO -->
<div class="right-panel">
  <div class="login-header">
    <h2>Bienvenido de vuelta</h2>
    <p>Ingresa tus credenciales para acceder a tu cuenta</p>
  </div>

  <c:if test="${not empty error}">
    <div class="alert-error">
      <i class="fas fa-exclamation-triangle"></i>
      ${error}
    </div>
  </c:if>
  <c:if test="${not empty exito}">
    <div class="alert-success">
      <i class="fas fa-check-circle"></i>
      ${exito}
    </div>
  </c:if>

  <form action="${pageContext.request.contextPath}/login" method="post">
    <div class="mb-3">
      <label class="form-label">Correo Electrónico</label>
      <div class="input-wrap">
        <i class="fas fa-envelope icon"></i>
        <input type="email" name="email" class="form-control"
               placeholder="tu@correo.com" required autocomplete="email"/>
      </div>
    </div>

    <div class="mb-4">
      <label class="form-label">Contraseña</label>
      <div class="input-wrap">
        <i class="fas fa-lock icon"></i>
        <input type="password" name="password" id="pwd" class="form-control"
               placeholder="••••••••" required autocomplete="current-password"/>
        <i class="fas fa-eye toggle-pwd" id="togglePwd"></i>
      </div>
    </div>

    <button type="submit" class="btn-login">
      <i class="fas fa-sign-in-alt me-2"></i>Iniciar Sesión
    </button>
  </form>

  <div class="divider">¿No tienes cuenta?</div>

  <div class="register-link">
    <p>¿Eres nuevo en InmoVista?
      <a href="${pageContext.request.contextPath}/registro">Crear cuenta gratis →</a>
    </p>
  </div>

  <div class="back-link">
    <a href="${pageContext.request.contextPath}/index.jsp">
      <i class="fas fa-arrow-left me-1"></i>Volver al inicio
    </a>
  </div>
</div>

<script>
  document.getElementById('togglePwd').addEventListener('click', function() {
    const pwd = document.getElementById('pwd');
    const isText = pwd.type === 'text';
    pwd.type = isText ? 'password' : 'text';
    this.classList.toggle('fa-eye', isText);
    this.classList.toggle('fa-eye-slash', !isText);
  });
</script>
</body>
</html>
