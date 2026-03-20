# ── Etapa 1: Compilar con Maven ──────────────────────────────
FROM maven:3.9.6-eclipse-temurin-11 AS build

WORKDIR /app

# Copiar archivos del proyecto
COPY pom.xml .
COPY src ./src

# Compilar y generar el WAR
RUN mvn clean package -DskipTests

# ── Etapa 2: Desplegar en Tomcat 9 ───────────────────────────
FROM tomcat:9.0-jdk11

# Limpiar apps por defecto de Tomcat
RUN rm -rf /usr/local/tomcat/webapps/*

# Copiar el WAR generado
COPY --from=build /app/target/InmobiliariaApp.war /usr/local/tomcat/webapps/ROOT.war

# Puerto que expone Tomcat
EXPOSE 8080

# Iniciar Tomcat
CMD ["catalina.sh", "run"]
