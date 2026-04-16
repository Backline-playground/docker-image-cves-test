# Multi-stage Docker build
# Stage 1: Builder - uses full JDK for compilation
FROM amazoncorretto:17.0.8 AS builder

WORKDIR /app
COPY pom.xml .
COPY src ./src

# In real project this would use mvnw; simplified for test
RUN yum install -y maven && mvn clean package -q

# Stage 2: Runtime - uses smaller base image
FROM amazoncorretto:17.0.8-alpine AS runtime

WORKDIR /app
COPY --from=builder /app/target/*.jar /app/app.jar

EXPOSE 8080

CMD ["java", "-jar", "/app/app.jar"]
