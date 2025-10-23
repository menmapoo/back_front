# 🐳 Backend Dockerfile
FROM openjdk:17-jdk-slim
WORKDIR /app

# Copy Maven wrapper and source code
COPY .mvn .mvn
COPY mvnw pom.xml ./
COPY src ./src

# Package the app
RUN ./mvnw clean package -DskipTests

# Expose Spring Boot port
EXPOSE 9090

# Run the JAR
CMD ["java", "-jar", "target/SpringDataRest-0.0.1-SNAPSHOT.jar"]
