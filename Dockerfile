# ===== BUILD STAGE =====
FROM maven:3.9.6-eclipse-temurin-17 AS build

WORKDIR /app

# Copy only pom.xml first (cache dependencies)
COPY pom.xml .
RUN mvn -B dependency:go-offline

# Copy the rest of the code
COPY src ./src

# Build actual JAR
RUN mvn -B package -DskipTests


# ===== RUNTIME STAGE =====
FROM eclipse-temurin:17-jdk

WORKDIR /app

# Copy final JAR from the build stage
COPY --from=build /app/target/demo1-0.0.1-SNAPSHOT.jar app.jar

ENTRYPOINT ["java", "-jar", "/app/app.jar"]