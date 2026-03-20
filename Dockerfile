FROM maven:3.9.6-eclipse-temurin-11 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

FROM tomcat:9.0-jdk11
RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=build /app/target/InmobiliariaApp.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 8080
CMD ["catalina.sh", "run"]
```

4. Click **"Commit changes"**

---

## 🛠️ PASO 2 — Agrega variable PORT en Railway

1. En Railway click en tu servicio **InmobiliariaApp_Render-**
2. Click en **"Variables"**
3. Click **"New Variable"**
4. Agrega:

| Variable | Valor |
|---|---|
| `PORT` | `8080` |

5. Railway hace redeploy automáticamente

---

## 🛠️ PASO 3 — Si sigue fallando, verifica en Railway Settings

1. Click **"Settings"**
2. Busca **"Build"**
3. Asegúrate que dice:
```
Builder: Dockerfile
Dockerfile Path: /Dockerfile
