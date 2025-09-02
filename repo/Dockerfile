# ------------------------------
# Etapa 1: Build
# ------------------------------
FROM eclipse-temurin:21-jdk-alpine AS build

# Instala git e maven wrapper dependencies
RUN apk add --no-cache git bash curl

# Define diretório de trabalho
WORKDIR /opt/build

COPY ./quarkus-quickstarts ./quarkus-quickstarts

# Vai para o projeto getting-started
WORKDIR /opt/build/quarkus-quickstarts/getting-started

# Build do uber-jar
RUN ./mvnw clean package -Dquarkus.package.type=uber-jar

# ------------------------------
# Etapa 2: Runtime seguro
# ------------------------------
FROM eclipse-temurin:21-jre-alpine-3.20

# Define diretório da aplicação
WORKDIR /opt/app

RUN addgroup -S quarkus && adduser -S quarkus -G quarkus \
    && chown -R quarkus:quarkus /opt/app

# Copia o uber-jar do build
COPY quarkus-quickstarts/getting-started/target/*-runner.jar /opt/app/app.jar

# Usa usuário não-root
USER quarkus

# Expõe porta padrão Quarkus
EXPOSE 8080

# Comando para rodar a aplicação
ENTRYPOINT ["java","-jar","/opt/app/app.jar"]