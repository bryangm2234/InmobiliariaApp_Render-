<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Reportes – InmoVista</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Nunito:wght@400;600;700&display=swap" rel="stylesheet"/>
  <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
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
    .stat-card{background:#fff;border-radius:14px;padding:1.5rem;box-shadow:0 4px 15px rgba(0,0,0,.06);text-align:center;}
    .stat-num{font-family:'Playfair Display',serif;font-size:2.5rem;font-weight:900;color:var(--dark);}
    .chart-card{background:#fff;border-radius:16px;padding:1.5rem;box-shadow:0 4px 15px rgba(0,0,0,.06);}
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
    <div class="menu-item"><a href="${pageContext.request.contextPath}/admin?accion=propiedades"><i class="fas fa-home"></i> Propiedades</a></div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/admin?accion=reportes" class="active"><i class="fas fa-chart-bar"></i> Reportes</a></div>
    <div class="menu-label">Cuenta</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/logout"><i class="fas fa-sign-out-alt"></i> Cerrar Sesión</a></div>
  </div>
</nav>
<div class="topbar">
  <span style="font-family:'Playfair Display',serif;font-size:1.3rem;font-weight:700;">Reportes del Sistema</span>
  <span class="badge bg-danger px-3 py-2 rounded-pill">ADMIN</span>
</div>
<div class="main-content">
  <!-- STATS -->
  <div class="row g-3 mb-4">
    <div class="col-6 col-md-3">
      <div class="stat-card">
        <div class="stat-num" style="color:var(--gold);">${totalPropiedades}</div>
        <div class="text-muted" style="font-size:.85rem;">Propiedades Activas</div>
      </div>
    </div>
    <div class="col-6 col-md-3">
      <div class="stat-card">
        <div class="stat-num" style="color:#17a2b8;">${totalClientes}</div>
        <div class="text-muted" style="font-size:.85rem;">Clientes Registrados</div>
      </div>
    </div>
    <div class="col-6 col-md-3">
      <div class="stat-card">
        <div class="stat-num" style="color:#28a745;">${totalInmobiliarias}</div>
        <div class="text-muted" style="font-size:.85rem;">Inmobiliarias</div>
      </div>
    </div>
    <div class="col-6 col-md-3">
      <div class="stat-card">
        <div class="stat-num" style="color:#dc3545;">${totalCitas}</div>
        <div class="text-muted" style="font-size:.85rem;">Citas Pendientes</div>
      </div>
    </div>
  </div>

  <!-- CHARTS -->
  <div class="row g-4">
    <div class="col-lg-6">
      <div class="chart-card">
        <h6 style="font-family:'Playfair Display',serif;" class="mb-3">Distribución de Usuarios</h6>
        <canvas id="chartUsuarios" height="250"></canvas>
      </div>
    </div>
    <div class="col-lg-6">
      <div class="chart-card">
        <h6 style="font-family:'Playfair Display',serif;" class="mb-3">Resumen General</h6>
        <canvas id="chartResumen" height="250"></canvas>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
  const gold = '#C9A84C', dark = '#0D1B2A';

  new Chart(document.getElementById('chartUsuarios'), {
    type: 'doughnut',
    data: {
      labels: ['Clientes', 'Inmobiliarias', 'Administradores'],
      datasets: [{
        data: [${totalClientes}, ${totalInmobiliarias}, 1],
        backgroundColor: [gold, dark, '#888'],
        borderWidth: 0
      }]
    },
    options: { plugins: { legend: { position: 'bottom' } }, cutout: '65%' }
  });

  new Chart(document.getElementById('chartResumen'), {
    type: 'bar',
    data: {
      labels: ['Propiedades', 'Clientes', 'Inmobiliarias', 'Citas Pend.'],
      datasets: [{
        label: 'Total',
        data: [${totalPropiedades}, ${totalClientes}, ${totalInmobiliarias}, ${totalCitas}],
        backgroundColor: [gold, '#17a2b8', dark, '#dc3545'],
        borderRadius: 8
      }]
    },
    options: {
      plugins: { legend: { display: false } },
      scales: { y: { beginAtZero: true, grid: { color: '#f0f2f5' } } }
    }
  });
</script>
</body>
</html>
