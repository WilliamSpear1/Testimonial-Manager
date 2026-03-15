# -----------------------------------
# Stage 1: Build the Application with Gradle.
# -----------------------------------
FROM gradle:8.14-jdk21 AS builder

WORKDIR /app

COPY --chown=gradle:gradle gradlew . .

RUN ./gradlew clean bootJar --no-daemon

# -----------------------------------
# Stage 2: Run the application with a lightweight JRE.
# -----------------------------------
FROM eclipse-temurin:21-jre-alpine

WORKDIR /app

RUN addgroup -S spring && adduser -S spring -G spring

USER spring:spring

COPY --from=builder /app/build/libs/*.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]