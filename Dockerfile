# ── Stage 1: Build the WAR with Maven ──────────────────────────────────────
FROM maven:3.9-eclipse-temurin-11 AS build

WORKDIR /app

# Copy pom.xml first so Maven can cache dependencies (faster rebuilds)
COPY pom.xml .
RUN mvn dependency:go-offline -q

# Copy all source code and build
COPY src ./src
RUN mvn clean package -DskipTests -q

# ── Stage 2: Deploy WAR on Tomcat 10 ───────────────────────────────────────
FROM tomcat:10.1-jdk11

# Remove default Tomcat ROOT app
RUN rm -rf /usr/local/tomcat/webapps/ROOT

# Copy our built WAR as ROOT (so app runs at /, not /Foodie)
COPY --from=build /app/target/Foodie.war /usr/local/tomcat/webapps/ROOT.war

# Expose port 8080
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]
