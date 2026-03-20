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
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Nunito:wght@300;400;600;700&display=swap" rel="stylesheet"/>
  <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
  <style>
    :root{--gold:#C9A84C;--dark:#0D1B2A;--sidebar-w:250px;}
    body{font-family:'Nunito',sans-serif;background:#F0F2F5;}
    .sidebar{position:fixed;top:0;left:0;width:var(--sidebar-w);height:100vh;background:var(--dark);z-index:1000;overflow-y:auto;}
    .sidebar-brand{padding:1.5rem;border-bottom:1px solid rgba(255,255,255,.08);font-family:'Playfair Display',serif;font-size:1.3rem;color:var(--gold);}
    .menu-label{color:rgba(255,255,255,.3);font-size:.7rem;text-transform:uppercase;letter-spacing:2px;padding:.75rem 1.5rem .2rem;}
    .menu-item a{display:flex;align-items:center;gap:.8rem;padding:.7rem 1.5rem;color:rgba(255,255,255,.7);text-decoration:none;font-weight:600;font-size:.9rem;transition:all .2s;border-left:3px solid transparent;}
    .menu-item a:hover,.menu-item a.active{background:rgba(201,168,76,.12);color:var(--gold);border-left-color:var(--gold);}
    .topbar{margin-left:var(--sidebar-w);background:#fff;padding:1rem 2rem;display:flex;align-items:center;justify-content:space-between;box-shadow:0 2px 8px rgba(0,0,0,.06);position:sticky;top:0;z-index:100;}
    .main-content{margin-left:var(--sidebar-w);padding:2rem;}
    .stat-card{background:#fff;border-radius:16px;padding:1.5rem;box-shadow:0 4px 15px rgba(0,0,0,.06);display:flex;align-items:center;gap:1.25rem;}
    .stat-icon{width:56px;height:56px;border-radius:14px;display:flex;align-items:center;justify-content:center;font-size:1.4rem;flex-shrink:0;}
    .stat-num{font-family:'Playfair Display',serif;font-size:2rem;font-weight:900;color:var(--dark);line-height:1;}
    .stat-label{color:#888;font-size:.83rem;margin-top:.2rem;}
    .chart-card{background:#fff;border-radius:16px;padding:1.75rem;box-shadow:0 4px 15px rgba(0,0,0,.06);}
    .chart-title{font-family:'Playfair Display',serif;font-size:1.1rem;color:var(--dark);font-weight:700;margin-bottom:1.5rem;}
    .print-btn{background:var(--gold);color:var(--dark);border:none;border-radius:10px;padding:.6rem 1.5rem;font-weight:700;cursor:pointer;transition:all .3s;}
    .print-btn:hover{background:#b8941f;transform:translateY(-2px);}
    @media print{.sidebar,.topbar,.print-btn{display:none!important;} .main-content{margin-left:0!important;}}
  </style>
</head>
<body>

<!-- SIDEBAR -->
<nav class="sidebar">
  <div class="sidebar-brand"><i class="fas fa-building me-2"></i>InmoVista</div>
  <div style="padding:1rem 0;">
    <div class="menu-label">Principal</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/dashboard"><i class="fas fa-tachometer-alt"></i> Dashboard</a></div>
    <div class="menu-label">Propiedades</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/propiedades?accion=formulario"><i class="fas fa-plus-circle"></i> Nueva Propiedad</a></div>
    <div class="menu-label">Clientes</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/citas"><i class="fas fa-calendar-alt"></i> Solicitudes Citas</a></div>
    <div class="menu-label">Reportes</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/dashboard?accion=reportes" class="active"><i class="fas fa-chart-bar"></i> Reportes</a></div>
    <div class="menu-label">Cuenta</div>
    <div class="menu-item"><a href="${pageContext.request.contextPath}/logout"><i class="fas fa-sign-out-alt"></i> Cerrar Sesión</a></div>
  </div>
</nav>

<!-- TOPBAR -->
<div class="topbar">
  <span style="font-family:'Playfair Display',serif;font-size:1.3rem;font-weight:700;">📊 Reportes</span>
  <div class="d-flex align-items-center gap-3">
    <button class="print-btn" onclick="window.print()">
      <i class="fas fa-print me-2"></i>Imprimir Reporte
    </button>
    <span class="badge rounded-pill px-3 py-2" style="background:var(--gold);color:var(--dark);">INMOBILIARIA</span>
    <strong>${sessionScope.usuario.nombreCompleto}</strong>
  </div>
</div>

<!-- MAIN -->
<div class="main-content">

  <!-- STATS -->
  <div class="row g-3 mb-4">
    <div class="col-6 col-lg-3">
      <div class="stat-card">
        <div class="stat-icon" style="background:#fff3cd;"><i class="fas fa-home" style="color:var(--gold)"></i></div>
        <div>
          <div class="stat-num">${propiedades.size()}</div>
          <div class="stat-label">Mis Propiedades</div>
        </div>
      </div>
    </div>
    <div class="col-6 col-lg-3">
      <div class="stat-card">
        <div class="stat-icon" style="background:#d4edda;"><i class="fas fa-calendar-check" style="color:#28a745"></i></div>
        <div>
          <div class="stat-num">${citas.size()}</div>
          <div class="stat-label">Total Citas</div>
        </div>
      </div>
    </div>
    <div class="col-6 col-lg-3">
      <div class="stat-card">
        <div class="stat-icon" style="background:#cce5ff;"><i class="fas fa-check-circle" style="color:#004085"></i></div>
        <div>
          <div class="stat-num">
            <c:set var="aprobadas" value="0"/>
            <c:forEach var="c" items="${citas}">
              <c:if test="${c.estado == 'aprobada'}">
                <c:set var="aprobadas" value="${aprobadas + 1}"/>
              </c:if>
            </c:forEach>
            ${aprobadas}
          </div>
          <div class="stat-label">Citas Aprobadas</div>
        </div>
      </div>
    </div>
    <div class="col-6 col-lg-3">
      <div class="stat-card">
        <div class="stat-icon" style="background:#f8d7da;"><i class="fas fa-clock" style="color:#721c24"></i></div>
        <div>
          <div class="stat-num">
            <c:set var="pendientes" value="0"/>
            <c:forEach var="c" items="${citas}">
              <c:if test="${c.estado == 'pendiente'}">
                <c:set var="pendientes" value="${pendientes + 1}"/>
              </c:if>
            </c:forEach>
            ${pendientes}
          </div>
          <div class="stat-label">Citas Pendientes</div>
        </div>
      </div>
    </div>
  </div>

  <!-- CHARTS -->
  <div class="row g-4 mb-4">
    <div class="col-lg-6">
      <div class="chart-card">
        <div class="chart-title"><i class="fas fa-chart-pie me-2" style="color:var(--gold)"></i>Propiedades por Tipo</div>
        <canvas id="chartTipo" height="260"></canvas>
      </div>
    </div>
    <div class="col-lg-6">
      <div class="chart-card">
        <div class="chart-title"><i class="fas fa-chart-bar me-2" style="color:var(--gold)"></i>Propiedades por Operación</div>
        <canvas id="chartOperacion" height="260"></canvas>
      </div>
    </div>
  </div>

  <!-- TABLA PROPIEDADES -->
  <div class="chart-card mb-4">
    <div class="chart-title"><i class="fas fa-home me-2" style="color:var(--gold)"></i>Listado de Mis Propiedades</div>
    <div class="table-responsive">
      <table class="table table-hover" style="font-size:.9rem;">
        <thead style="font-size:.78rem;text-transform:uppercase;color:#aaa;">
          <tr><th>Título</th><th>Tipo</th><th>Operación</th><th>Ciudad</th><th>Precio</th><th>Estado</th></tr>
        </thead>
        <tbody>
          <c:forEach var="p" items="${propiedades}">
            <tr>
              <td><strong>${p.titulo}</strong></td>
              <td>${p.tipoLabel}</td>
              <td><span class="badge ${p.operacionBadgeClass} rounded-pill px-2">${p.operacionLabel}</span></td>
              <td>${p.ciudad}</td>
              <td style="color:var(--gold);font-weight:700;">${p.precioFormateado}</td>
              <td>
                <c:choose>
                  <c:when test="${p.disponible}"><span class="badge bg-success rounded-pill">Disponible</span></c:when>
                  <c:otherwise><span class="badge bg-secondary rounded-pill">No disponible</span></c:otherwise>
                </c:choose>
              </td>
            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>
  </div>

  <!-- TABLA CITAS -->
  <div class="chart-card">
    <div class="chart-title"><i class="fas fa-calendar-alt me-2" style="color:var(--gold)"></i>Historial de Citas</div>
    <div class="table-responsive">
      <table class="table table-hover" style="font-size:.9rem;">
        <thead style="font-size:.78rem;text-transform:uppercase;color:#aaa;">
          <tr><th>Cliente</th><th>Propiedad</th><th>Fecha</th><th>Hora</th><th>Estado</th></tr>
        </thead>
        <tbody>
          <c:choose>
            <c:when test="${empty citas}">
              <tr><td colspan="5" class="text-center text-muted py-3">No hay citas registradas</td></tr>
            </c:when>
            <c:otherwise>
              <c:forEach var="cita" items="${citas}">
                <tr>
                  <td><strong>${cita.nombreCliente}</strong></td>
                  <td>${cita.titulopropiedad}</td>
                  <td>${cita.fechaCita}</td>
                  <td>${cita.horaCita}</td>
                  <td><span class="badge ${cita.estadoBadgeClass} rounded-pill px-2">${cita.estadoLabel}</span></td>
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
<script>
  const gold = '#C9A84C', dark = '#0D1B2A';

  // Contar tipos de propiedades
  const tipos = {};
  const operaciones = { venta: 0, arriendo: 0 };

  <c:forEach var="p" items="${propiedades}">
    const tipo_${p.id} = '${p.tipoLabel}';
    tipos[tipo_${p.id}] = (tipos[tipo_${p.id}] || 0) + 1;
    if ('${p.operacion}' === 'venta') operaciones.venta++;
    else operaciones.arriendo++;
  </c:forEach>

  // Gráfica tipos
  new Chart(document.getElementById('chartTipo'), {
    type: 'doughnut',
    data: {
      labels: Object.keys(tipos),
      datasets: [{
        data: Object.values(tipos),
        backgroundColor: [gold, dark, '#888', '#17a2b8', '#28a745'],
        borderWidth: 0
      }]
    },
    options: {
      plugins: { legend: { position: 'bottom' } },
      cutout: '60%'
    }
  });

  // Gráfica operaciones
  new Chart(document.getElementById('chartOperacion'), {
    type: 'bar',
    data: {
      labels: ['En Venta', 'En Arriendo'],
      datasets: [{
        label: 'Propiedades',
        data: [operaciones.venta, operaciones.arriendo],
        backgroundColor: [gold, dark],
        borderRadius: 10
      }]
    },
    options: {
      plugins: { legend: { display: false } },
      scales: { y: { beginAtZero: true, grid: { color: '#f0f2f5' }, ticks: { stepSize: 1 } } }
    }
  });
</script>
</body>
</html>
