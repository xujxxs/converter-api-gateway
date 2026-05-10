FROM gradle:jdk21 AS build
WORKDIR /app

COPY build.gradle settings.gradle gradlew ./
COPY src ./src
COPY gradle ./gradle

RUN ./gradlew build -x test

FROM eclipse-temurin:21-jre
WORKDIR /app

COPY --from=build /app/build/libs/api-gateway-0.0.1-SNAPSHOT.jar api-gateway.jar
EXPOSE 8080
CMD [ "java", "-jar", "api-gateway.jar" ]