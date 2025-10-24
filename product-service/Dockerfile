FROM eclipse-temurin:21-jre

# Set environment variables
ENV SERVER_PORT=8082
ENV MYSQL_HOST=mysql
ENV MYSQL_PORT=3306
ENV MYSQL_DB=productdb
ENV MYSQL_USER=root
ENV MYSQL_PASSWORD=password
ENV EUREKA_HOST=discovery-server

# Create a directory for the application
WORKDIR /app

# Copy the JAR file
ARG JAR_FILE=target/*.jar
COPY ${JAR_FILE} app.jar

# Set memory and GC options
ENTRYPOINT ["java", \
    "-XX:+UseG1GC", \
    "-XX:+UseContainerSupport", \
    "-XX:MaxRAMPercentage=75", \
    "-jar", \
    "/app/app.jar"]

# Document the port
EXPOSE 8082
