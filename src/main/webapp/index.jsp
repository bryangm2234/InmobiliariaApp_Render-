<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>InmoVista – Tu Hogar Ideal Te Espera</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700;900&family=Nunito:wght@300;400;600;700&display=swap" rel="stylesheet"/>
  <style>
    :root {
      --gold:   #C9A84C;
      --dark:   #0D1B2A;
      --mid:    #1B2A3B;
      --light:  #F5F0E8;
      --accent: #E8D5A3;
    }
    * { box-sizing: border-box; }
    body { font-family: 'Nunito', sans-serif; background: #fff; color: var(--dark); }
    h1,h2,h3,h4 { font-family: 'Playfair Display', serif; }

    /* ── NAVBAR ── */
    .navbar { background: rgba(13,27,42,0.95); backdrop-filter: blur(10px); padding: 1rem 0; }
    .navbar-brand { font-family: 'Playfair Display', serif; font-size: 1.6rem; color: var(--gold) !important; letter-spacing: 1px; }
    .navbar-nav .nav-link { color: rgba(255,255,255,0.85) !important; font-weight: 600; transition: color .2s; }
    .navbar-nav .nav-link:hover { color: var(--gold) !important; }
    .btn-gold { background: var(--gold); color: var(--dark); font-weight: 700; border: none; border-radius: 30px; padding: .5rem 1.5rem; transition: all .3s; }
    .btn-gold:hover { background: var(--accent); transform: translateY(-2px); box-shadow: 0 6px 20px rgba(201,168,76,0.4); }

    /* ── HERO ── */
    .hero {
      min-height: 100vh;
      background: linear-gradient(135deg, rgba(13,27,42,0.85) 0%, rgba(27,42,59,0.75) 100%),
                  url('https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=1800') center/cover no-repeat;
      display: flex; align-items: center; position: relative; overflow: hidden;
    }
    .hero::after {
      content: ''; position: absolute; bottom: 0; left: 0; right: 0; height: 80px;
      background: linear-gradient(to top, #fff, transparent);
    }
    .hero-title { font-size: clamp(2.5rem,6vw,4.5rem); color: #fff; font-weight: 900; line-height: 1.1; }
    .hero-title span { color: var(--gold); }
    .hero-sub { color: rgba(255,255,255,0.85); font-size: 1.2rem; font-weight: 300; max-width: 560px; }

    /* ── SEARCH BOX ── */
    .search-box {
      background: rgba(255,255,255,0.98);
      border-radius: 16px;
      padding: 2rem;
      box-shadow: 0 20px 60px rgba(0,0,0,0.25);
      margin-top: 2rem;
    }
    .search-box .form-select, .search-box .form-control {
      border-radius: 10px; border: 2px solid #e8e0d0; font-size: .95rem; padding: .75rem 1rem;
    }
    .search-box .form-select:focus, .search-box .form-control:focus {
      border-color: var(--gold); box-shadow: 0 0 0 3px rgba(201,168,76,.15);
    }
    .btn-search {
      background: var(--dark); color: #fff; border-radius: 10px;
      padding: .75rem 2rem; font-weight: 700; font-size: 1rem;
      width: 100%; transition: all .3s;
    }
    .btn-search:hover { background: var(--gold); color: var(--dark); transform: translateY(-2px); }

    /* ── STATS ── */
    .stats-section { background: var(--dark); padding: 4rem 0; }
    .stat-item { text-align: center; }
    .stat-num { font-family: 'Playfair Display', serif; font-size: 3rem; color: var(--gold); font-weight: 900; }
    .stat-label { color: rgba(255,255,255,0.7); font-size: .95rem; letter-spacing: 1px; text-transform: uppercase; }

    /* ── PROPIEDADES DESTACADAS ── */
    .section-title { font-size: 2.5rem; color: var(--dark); }
    .section-title span { color: var(--gold); }
    .divider { width: 60px; height: 4px; background: var(--gold); border-radius: 2px; margin: 1rem 0 2rem; }

    .prop-card {
      border: none; border-radius: 16px; overflow: hidden;
      box-shadow: 0 4px 20px rgba(0,0,0,0.08);
      transition: transform .3s, box-shadow .3s;
    }
    .prop-card:hover { transform: translateY(-8px); box-shadow: 0 16px 40px rgba(0,0,0,0.15); }
    .prop-card img { height: 220px; object-fit: cover; transition: transform .4s; }
    .prop-card:hover img { transform: scale(1.05); }
    .prop-card .card-body { padding: 1.25rem; }
    .badge-venta    { background: var(--gold); color: var(--dark); font-weight: 700; }
    .badge-arriendo { background: var(--mid); color: #fff; font-weight: 700; }
    .prop-price { font-family: 'Playfair Display', serif; font-size: 1.4rem; color: var(--dark); font-weight: 700; }
    .prop-meta span { color: #666; font-size: .88rem; margin-right: 1rem; }
    .btn-ver {
      background: var(--dark); color: #fff; border-radius: 8px; font-weight: 700;
      padding: .5rem 1.25rem; transition: all .3s; font-size: .9rem;
    }
    .btn-ver:hover { background: var(--gold); color: var(--dark); }

    /* ── SERVICIOS ── */
    .services-section { background: var(--light); padding: 6rem 0; }
    .service-card {
      background: #fff; border-radius: 16px; padding: 2.5rem 2rem; text-align: center;
      box-shadow: 0 4px 20px rgba(0,0,0,0.06); transition: transform .3s, box-shadow .3s;
      height: 100%;
    }
    .service-card:hover { transform: translateY(-6px); box-shadow: 0 12px 35px rgba(0,0,0,0.12); }
    .service-icon { font-size: 2.8rem; color: var(--gold); margin-bottom: 1.25rem; }
    .service-card h5 { font-size: 1.2rem; color: var(--dark); margin-bottom: .75rem; }

    /* ── CTA ── */
    .cta-section {
      background: linear-gradient(135deg, var(--dark) 0%, var(--mid) 100%);
      padding: 6rem 0; position: relative; overflow: hidden;
    }
    .cta-section::before {
      content: ''; position: absolute; top: -50%; right: -10%;
      width: 600px; height: 600px; border-radius: 50%;
      background: rgba(201,168,76,0.06); pointer-events: none;
    }

    /* ── FOOTER ── */
    footer { background: #060e17; color: rgba(255,255,255,0.7); padding: 4rem 0 2rem; }
    footer h5 { font-family: 'Playfair Display', serif; color: var(--gold); margin-bottom: 1.25rem; }
    footer a { color: rgba(255,255,255,0.6); text-decoration: none; transition: color .2s; }
    footer a:hover { color: var(--gold); }
    .footer-brand { font-family: 'Playfair Display', serif; font-size: 1.8rem; color: var(--gold); }
    .footer-bottom { border-top: 1px solid rgba(255,255,255,0.1); padding-top: 1.5rem; margin-top: 3rem; font-size: .88rem; }

    /* ── SCROLL TOP ── */
    #scrollTop {
      position: fixed; bottom: 2rem; right: 2rem; z-index: 999;
      background: var(--gold); color: var(--dark); border: none; border-radius: 50%;
      width: 48px; height: 48px; font-size: 1.2rem; display: none;
      align-items: center; justify-content: center; cursor: pointer;
      box-shadow: 0 4px 15px rgba(201,168,76,0.5); transition: all .3s;
    }
    #scrollTop:hover { transform: translateY(-3px); }
    #scrollTop.show { display: flex; }

    /* ── ANIMACIONES ── */
    .fade-up { opacity: 0; transform: translateY(30px); transition: opacity .6s ease, transform .6s ease; }
    .fade-up.visible { opacity: 1; transform: translateY(0); }
  </style>
</head>
<body>

<!-- ══════════════════════════════════════════════════
     NAVBAR
══════════════════════════════════════════════════ -->
<nav class="navbar navbar-expand-lg fixed-top">
  <div class="container">
    <a class="navbar-brand" href="${pageContext.request.contextPath}/index.jsp">
      <i class="fas fa-building me-2"></i>InmoVista
    </a>
    <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
      <i class="fas fa-bars text-white"></i>
    </button>
    <div class="collapse navbar-collapse" id="navMenu">
      <ul class="navbar-nav ms-auto align-items-center gap-1">
        <li class="nav-item"><a class="nav-link" href="#propiedades">Propiedades</a></li>
        <li class="nav-item"><a class="nav-link" href="#servicios">Servicios</a></li>
        <li class="nav-item"><a class="nav-link" href="#contacto">Contacto</a></li>
        <c:choose>
          <c:when test="${not empty sessionScope.usuario}">
            <li class="nav-item">
              <a class="nav-link" href="${pageContext.request.contextPath}/dashboard">
                <i class="fas fa-user-circle me-1"></i>${sessionScope.usuario.nombre}
              </a>
            </li>
            <li class="nav-item">
              <a class="btn btn-gold ms-2" href="${pageContext.request.contextPath}/logout">Salir</a>
            </li>
          </c:when>
          <c:otherwise>
            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/login">Iniciar Sesión</a></li>
            <li class="nav-item"><a class="btn btn-gold ms-2" href="${pageContext.request.contextPath}/registro">Registrarse</a></li>
          </c:otherwise>
        </c:choose>
      </ul>
    </div>
  </div>
</nav>

<!-- ══════════════════════════════════════════════════
     HERO
══════════════════════════════════════════════════ -->
<section class="hero" style="padding-top:80px;">
  <div class="container">
    <div class="row align-items-center g-5">
      <div class="col-lg-6">
        <p class="text-warning fw-600 mb-2 text-uppercase letter-spacing-2" style="letter-spacing:3px;font-size:.9rem;">
          <i class="fas fa-star me-2"></i>Inmobiliaria de Confianza
        </p>
        <h1 class="hero-title mb-3">
          Encuentra tu<br><span>Hogar Ideal</span><br>Hoy
        </h1>
        <p class="hero-sub mb-4">
          Más de 500 propiedades disponibles en las mejores ciudades de Colombia.
          Compra, arrienda o invierte con los mejores asesores del país.
        </p>
        <div class="d-flex gap-3 flex-wrap">
          <a href="#buscar" class="btn btn-gold btn-lg px-4">
            <i class="fas fa-search me-2"></i>Buscar Propiedad
          </a>
          <a href="${pageContext.request.contextPath}/registro" class="btn btn-outline-light btn-lg px-4">
            <i class="fas fa-user-plus me-2"></i>Registrarse Gratis
          </a>
        </div>
      </div>

      <!-- SEARCH BOX -->
      <div class="col-lg-6" id="buscar">
        <div class="search-box">
          <h4 class="mb-1" style="font-size:1.4rem;">Búsqueda Rápida</h4>
          <p class="text-muted mb-3" style="font-size:.9rem;">Encuentra la propiedad perfecta en segundos</p>
          <form action="${pageContext.request.contextPath}/propiedades" method="get">
            <input type="hidden" name="accion" value="buscar"/>
            <div class="row g-3">
              <div class="col-6">
                <select name="tipo" class="form-select">
                  <option value="">Tipo de inmueble</option>
                  <option value="casa">🏠 Casa</option>
                  <option value="apartamento">🏢 Apartamento</option>
                  <option value="terreno">🌿 Terreno</option>
                  <option value="local">🏪 Local Comercial</option>
                  <option value="finca">🌄 Finca</option>
                </select>
              </div>
              <div class="col-6">
                <select name="operacion" class="form-select">
                  <option value="">¿Comprar o Arrendar?</option>
                  <option value="venta">💰 Comprar</option>
                  <option value="arriendo">🔑 Arrendar</option>
                </select>
              </div>
              <div class="col-12">
                <input type="text" name="ciudad" class="form-control" placeholder="📍 Ciudad (ej: Bogotá, Medellín…)"/>
              </div>
              <div class="col-6">
                <input type="number" name="precioMin" class="form-control" placeholder="Precio mínimo"/>
              </div>
              <div class="col-6">
                <input type="number" name="precioMax" class="form-control" placeholder="Precio máximo"/>
              </div>
              <div class="col-12">
                <button type="submit" class="btn-search">
                  <i class="fas fa-search me-2"></i>Buscar Propiedades
                </button>
              </div>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- ══════════════════════════════════════════════════
     STATS
══════════════════════════════════════════════════ -->
<section class="stats-section">
  <div class="container">
    <div class="row g-4 text-center">
      <div class="col-6 col-md-3">
        <div class="stat-num">500+</div>
        <div class="stat-label">Propiedades</div>
      </div>
      <div class="col-6 col-md-3">
        <div class="stat-num">1.2k</div>
        <div class="stat-label">Clientes Felices</div>
      </div>
      <div class="col-6 col-md-3">
        <div class="stat-num">15+</div>
        <div class="stat-label">Ciudades</div>
      </div>
      <div class="col-6 col-md-3">
        <div class="stat-num">10+</div>
        <div class="stat-label">Años de Experiencia</div>
      </div>
    </div>
  </div>
</section>

<!-- ══════════════════════════════════════════════════
     PROPIEDADES DESTACADAS
══════════════════════════════════════════════════ -->
<section class="py-6 py-5" id="propiedades">
  <div class="container">
    <div class="fade-up">
      <p class="text-uppercase fw-bold" style="color:var(--gold);letter-spacing:3px;font-size:.85rem;">Lo más destacado</p>
      <h2 class="section-title">Propiedades <span>Destacadas</span></h2>
      <div class="divider"></div>
    </div>

    <div class="row g-4">
      <!-- CARD 1 -->
      <div class="col-md-6 col-lg-4 fade-up">
        <div class="prop-card card h-100">
          <div class="overflow-hidden">
            <img src="https://images.unsplash.com/photo-1568605114967-8130f3a36994?w=600" class="card-img-top w-100" alt="Casa"/>
          </div>
          <div class="card-body d-flex flex-column">
            <div class="d-flex justify-content-between align-items-start mb-2">
              <span class="badge badge-venta rounded-pill px-3 py-2">En Venta</span>
              <span class="badge bg-light text-dark rounded-pill px-3 py-2">🏠 Casa</span>
            </div>
            <h5 class="card-title mb-1">Casa Moderna en Laureles</h5>
            <p class="text-muted small mb-2"><i class="fas fa-map-marker-alt me-1" style="color:var(--gold)"></i>Medellín, Laureles</p>
            <div class="prop-meta mb-2">
              <span><i class="fas fa-bed me-1"></i>4 hab</span>
              <span><i class="fas fa-bath me-1"></i>3 baños</span>
              <span><i class="fas fa-vector-square me-1"></i>180 m²</span>
            </div>
            <div class="prop-price mt-auto mb-3">$ 450.000.000</div>
            <a href="${pageContext.request.contextPath}/propiedades?accion=detalle&id=1" class="btn btn-ver w-100">
              Ver Detalles <i class="fas fa-arrow-right ms-1"></i>
            </a>
          </div>
        </div>
      </div>

      <!-- CARD 2 -->
      <div class="col-md-6 col-lg-4 fade-up" style="transition-delay:.1s">
        <div class="prop-card card h-100">
          <div class="overflow-hidden">
            <img src="https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=600" class="card-img-top w-100" alt="Apto"/>
          </div>
          <div class="card-body d-flex flex-column">
            <div class="d-flex justify-content-between align-items-start mb-2">
              <span class="badge badge-arriendo rounded-pill px-3 py-2">En Arriendo</span>
              <span class="badge bg-light text-dark rounded-pill px-3 py-2">🏢 Apartamento</span>
            </div>
            <h5 class="card-title mb-1">Apartamento Ejecutivo Centro</h5>
            <p class="text-muted small mb-2"><i class="fas fa-map-marker-alt me-1" style="color:var(--gold)"></i>Bogotá, La Candelaria</p>
            <div class="prop-meta mb-2">
              <span><i class="fas fa-bed me-1"></i>2 hab</span>
              <span><i class="fas fa-bath me-1"></i>2 baños</span>
              <span><i class="fas fa-vector-square me-1"></i>75 m²</span>
            </div>
            <div class="prop-price mt-auto mb-3">$ 2.500.000/mes</div>
            <a href="${pageContext.request.contextPath}/propiedades?accion=detalle&id=2" class="btn btn-ver w-100">
              Ver Detalles <i class="fas fa-arrow-right ms-1"></i>
            </a>
          </div>
        </div>
      </div>

      <!-- CARD 3 -->
      <div class="col-md-6 col-lg-4 fade-up" style="transition-delay:.2s">
        <div class="prop-card card h-100">
          <div class="overflow-hidden">
            <img src="https://images.unsplash.com/photo-1449158743715-0a90ebb6d2d8?w=600" class="card-img-top w-100" alt="Finca"/>
          </div>
          <div class="card-body d-flex flex-column">
            <div class="d-flex justify-content-between align-items-start mb-2">
              <span class="badge badge-venta rounded-pill px-3 py-2">En Venta</span>
              <span class="badge bg-light text-dark rounded-pill px-3 py-2">🌄 Finca</span>
            </div>
            <h5 class="card-title mb-1">Finca Recreacional Eje Cafetero</h5>
            <p class="text-muted small mb-2"><i class="fas fa-map-marker-alt me-1" style="color:var(--gold)"></i>Montenegro, Quindío</p>
            <div class="prop-meta mb-2">
              <span><i class="fas fa-bed me-1"></i>6 hab</span>
              <span><i class="fas fa-bath me-1"></i>4 baños</span>
              <span><i class="fas fa-vector-square me-1"></i>5000 m²</span>
            </div>
            <div class="prop-price mt-auto mb-3">$ 650.000.000</div>
            <a href="${pageContext.request.contextPath}/propiedades?accion=detalle&id=5" class="btn btn-ver w-100">
              Ver Detalles <i class="fas fa-arrow-right ms-1"></i>
            </a>
          </div>
        </div>
      </div>
    </div>

    <div class="text-center mt-5 fade-up">
      <a href="${pageContext.request.contextPath}/propiedades?accion=listar" class="btn btn-outline-dark btn-lg px-5 rounded-pill fw-bold">
        Ver Todas las Propiedades <i class="fas fa-arrow-right ms-2"></i>
      </a>
    </div>
  </div>
</section>

<!-- ══════════════════════════════════════════════════
     SERVICIOS
══════════════════════════════════════════════════ -->
<section class="services-section" id="servicios">
  <div class="container">
    <div class="text-center mb-5 fade-up">
      <p class="text-uppercase fw-bold" style="color:var(--gold);letter-spacing:3px;font-size:.85rem;">¿Qué ofrecemos?</p>
      <h2 class="section-title">Nuestros <span>Servicios</span></h2>
      <div class="divider mx-auto"></div>
    </div>
    <div class="row g-4">
      <div class="col-md-6 col-lg-3 fade-up">
        <div class="service-card">
          <div class="service-icon"><i class="fas fa-home"></i></div>
          <h5>Compra y Venta</h5>
          <p class="text-muted small">Asesoría completa para la compra o venta de tu propiedad con los mejores términos.</p>
        </div>
      </div>
      <div class="col-md-6 col-lg-3 fade-up" style="transition-delay:.1s">
        <div class="service-card">
          <div class="service-icon"><i class="fas fa-key"></i></div>
          <h5>Arriendo</h5>
          <p class="text-muted small">Encuentra el arriendo ideal o publica tu propiedad con contratos seguros y transparentes.</p>
        </div>
      </div>
      <div class="col-md-6 col-lg-3 fade-up" style="transition-delay:.2s">
        <div class="service-card">
          <div class="service-icon"><i class="fas fa-calendar-check"></i></div>
          <h5>Visitas Agendadas</h5>
          <p class="text-muted small">Agenda citas para visitar propiedades en el horario que más te convenga.</p>
        </div>
      </div>
      <div class="col-md-6 col-lg-3 fade-up" style="transition-delay:.3s">
        <div class="service-card">
          <div class="service-icon"><i class="fas fa-file-contract"></i></div>
          <h5>Gestión Documental</h5>
          <p class="text-muted small">Carga tus documentos de forma segura y haz seguimiento del proceso de compra o arriendo.</p>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- ══════════════════════════════════════════════════
     CTA
══════════════════════════════════════════════════ -->
<section class="cta-section" id="contacto">
  <div class="container text-center position-relative">
    <div class="fade-up">
      <p class="text-warning text-uppercase fw-bold mb-2" style="letter-spacing:3px;font-size:.85rem;">¿Listo para empezar?</p>
      <h2 class="text-white mb-3" style="font-size:2.8rem;">Tu propiedad ideal está<br><span style="color:var(--gold)">a un clic de distancia</span></h2>
      <p class="text-white-50 mb-4 fs-5">Regístrate gratis y accede a todas las herramientas que necesitas</p>
      <div class="d-flex justify-content-center gap-3 flex-wrap">
        <a href="${pageContext.request.contextPath}/registro" class="btn btn-gold btn-lg px-5 rounded-pill fw-bold">
          <i class="fas fa-user-plus me-2"></i>Crear Cuenta Gratis
        </a>
        <a href="${pageContext.request.contextPath}/propiedades?accion=buscar" class="btn btn-outline-light btn-lg px-5 rounded-pill fw-bold">
          <i class="fas fa-search me-2"></i>Ver Propiedades
        </a>
      </div>
    </div>
  </div>
</section>

<!-- ══════════════════════════════════════════════════
     FOOTER
══════════════════════════════════════════════════ -->
<footer>
  <div class="container">
    <div class="row g-4">
      <div class="col-lg-4">
        <div class="footer-brand mb-3"><i class="fas fa-building me-2"></i>InmoVista</div>
        <p style="font-size:.92rem;">Tu aliado de confianza en el mercado inmobiliario colombiano. Más de 10 años conectando personas con sus hogares ideales.</p>
        <div class="d-flex gap-3 mt-3">
          <a href="#"><i class="fab fa-facebook-f fa-lg"></i></a>
          <a href="#"><i class="fab fa-instagram fa-lg"></i></a>
          <a href="#"><i class="fab fa-whatsapp fa-lg"></i></a>
          <a href="#"><i class="fab fa-linkedin-in fa-lg"></i></a>
        </div>
      </div>
      <div class="col-md-4 col-lg-2">
        <h5>Propiedades</h5>
        <ul class="list-unstyled" style="font-size:.92rem;">
          <li class="mb-2"><a href="#">Casas en Venta</a></li>
          <li class="mb-2"><a href="#">Apartamentos</a></li>
          <li class="mb-2"><a href="#">Terrenos</a></li>
          <li class="mb-2"><a href="#">Locales</a></li>
          <li class="mb-2"><a href="#">Fincas</a></li>
        </ul>
      </div>
      <div class="col-md-4 col-lg-2">
        <h5>Empresa</h5>
        <ul class="list-unstyled" style="font-size:.92rem;">
          <li class="mb-2"><a href="#">Nosotros</a></li>
          <li class="mb-2"><a href="#">Servicios</a></li>
          <li class="mb-2"><a href="#">Blog</a></li>
          <li class="mb-2"><a href="#">Trabaja con nosotros</a></li>
        </ul>
      </div>
      <div class="col-md-4 col-lg-4">
        <h5>Contacto</h5>
        <ul class="list-unstyled" style="font-size:.92rem;">
          <li class="mb-2"><i class="fas fa-map-marker-alt me-2" style="color:var(--gold)"></i>Calle 72 # 10-34, Bogotá, Colombia</li>
          <li class="mb-2"><i class="fas fa-phone me-2" style="color:var(--gold)"></i>+57 (601) 234-5678</li>
          <li class="mb-2"><i class="fas fa-envelope me-2" style="color:var(--gold)"></i>info@inmovista.com.co</li>
          <li class="mb-2"><i class="fas fa-clock me-2" style="color:var(--gold)"></i>Lun – Sáb: 8am – 6pm</li>
        </ul>
      </div>
    </div>
    <div class="footer-bottom text-center">
      <p class="mb-0">&copy; 2025 InmoVista. Todos los derechos reservados. | Diseñado con ❤️ en Colombia</p>
    </div>
  </div>
</footer>

<!-- Scroll Top Button -->
<button id="scrollTop" title="Volver arriba"><i class="fas fa-chevron-up"></i></button>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
  // Scroll top
  const scrollBtn = document.getElementById('scrollTop');
  window.addEventListener('scroll', () => {
    scrollBtn.classList.toggle('show', window.scrollY > 400);
  });
  scrollBtn.addEventListener('click', () => window.scrollTo({ top: 0, behavior: 'smooth' }));

  // Intersection Observer para animaciones
  const observer = new IntersectionObserver((entries) => {
    entries.forEach(e => { if (e.isIntersecting) e.target.classList.add('visible'); });
  }, { threshold: 0.15 });
  document.querySelectorAll('.fade-up').forEach(el => observer.observe(el));

  // Navbar scroll behavior
  window.addEventListener('scroll', () => {
    const nav = document.querySelector('.navbar');
    nav.style.boxShadow = window.scrollY > 50 ? '0 2px 20px rgba(0,0,0,0.3)' : 'none';
  });
</script>
</body>
</html>
