FROM maven:3.9.12-eclipse-temurin-25 as build
WORKDIR /app
COPY . .
RUN mvm -B release:update-version
RUN mvm clean package

FROM eclipse-temurin:25-jre
WORKDIR /app
COPY --from=build /app/target/*.jar /app/app.jar
CMD ["java","-jar","/app/app.jar"]
