FROM eclipse-temurin:21-jre-noble
LABEL maintainer="sdy"

ARG JAR_FILE=build/libs/data-jpa-main.jar

ENV CUSTOM_NAME default

COPY ${JAR_FILE} app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]