<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"/>
  <title>Error – InmoVista</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Nunito:wght@400;700&display=swap" rel="stylesheet"/>
  <style>
    :root{--gold:#C9A84C;--dark:#0D1B2A;}
    body{font-family:'Nunito',sans-serif;background:var(--dark);min-height:100vh;display:flex;align-items:center;justify-content:center;color:#fff;text-align:center;}
    .err-code{font-family:'Playfair Display',serif;font-size:8rem;color:var(--gold);line-height:1;}
    .btn-home{background:var(--gold);color:var(--dark);border:none;border-radius:30px;padding:.75rem 2.5rem;font-weight:700;font-size:1rem;}
  </style>
</head>
<body>
<div>
  <div class="err-code">404</div>
  <h3 class="mt-2 mb-3">Página no encontrada</h3>
  <p class="text-white-50 mb-4">Lo sentimos, la página que buscas no existe o ha sido movida.</p>
  <a href="index.jsp" class="btn-home">← Volver al inicio</a>
</div>
</body>
</html>
