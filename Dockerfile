# Use slim OpenJDK 21 base image
FROM openjdk:21-jdk-slim

# Set working directory
WORKDIR /app

# Accept Spring profile as a build-time and runtime env var (default: prod)
ARG SPRING_PROFILES_ACTIVE=prod
ENV SPRING_PROFILES_ACTIVE=${SPRING_PROFILES_ACTIVE}

# Set Consul configuration via JAVA_OPTS
ENV JAVA_OPTS="-Dspring.cloud.consul.host=a114c082990c641fb92c43b27d822539-215352215.ap-south-1.elb.amazonaws.com -Dspring.cloud.consul.port=80"

# Copy Gradle wrapper and config files
COPY gradlew gradlew.bat build.gradle settings.gradle ./
COPY gradle/wrapper/ ./gradle/wrapper/

# Make Gradle wrapper executable
RUN chmod +x gradlew

# Copy the source code
COPY src/ src/

# Build the Spring Boot application
RUN ./gradlew clean build --no-daemon

# Create app directory and copy JAR
RUN mkdir -p /app && \
    cp build/libs/hotel_email-0.0.1-SNAPSHOT.jar /app/app.jar

# Expose application port
EXPOSE 8096

# Run the application with Consul and Spring profile
ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -jar /app/app.jar --server.port=8096 --spring.profiles.active=${SPRING_PROFILES_ACTIVE}"]
