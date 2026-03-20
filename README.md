# InmobiliariaApp — Deploy en Render

## Pasos para subir a Render

1. Sube este proyecto a GitHub
2. En Render → New → Web Service
3. Conecta tu repositorio de GitHub
4. Configuración:
   - **Environment:** Docker
   - **Build Command:** (automático con Dockerfile)
   - **Port:** 8080
5. Click Deploy

## Base de datos
La app usa Clever Cloud MySQL (ya configurado en ConexionDBOnline.java)
No necesitas configurar nada extra en Render.

## URL final
https://tu-app.onrender.com
