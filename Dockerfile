FROM maven:3.9-eclipse-temurin-17 AS build

WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn -B clean package dependency:copy-dependencies -DincludeScope=runtime

FROM eclipse-temurin:17-jre

WORKDIR /app

COPY --from=build /app/target/Battleship-1.0-SNAPSHOT.jar app.jar
COPY --from=build /app/target/dependency/ lib/

ENTRYPOINT ["java", "-cp", "app.jar:lib/*", "iscteiul.ista.App"]