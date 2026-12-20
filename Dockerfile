FROM maven:3.9-eclipse-temurin-17
WORKDIR /APP
COPY . .
RUN mvn clean package -DskipTests
EXPOSE 8080
dockerfile
CMD {"java", "-jar, "target/app.jar"
