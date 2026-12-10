FROM eclipse-temurin:25-jdk-alpine AS build
WORKDIR /app
COPY .mvn/ .mvn

COPY mvnw pom.xml ./

RUN  chmod +x mvnw && ./mvnw dependency:go-offline
COPY src ./src

RUN ./mvnw clean verify

FROM eclipse-temurin:25-jdk-alpine

WORKDIR /app

COPY --from=build /app/target/*jar app.jar

EXPOSE 7071

ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75.0", "-XX:+UseSerialGC", "-jar", "app.jar"]