FROM maven;3.9-eclipse-temurin-17
WORKDIR /APP
COPY . .
RUN mvn clean package -DskipTests
EXPOSE 8080
CMD { ''JAVA'' ''jar, ''target/app.jar''}
