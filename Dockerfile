#Etapa 1: Construyo el JAR

# Imagen
FROM maven:3.8.3-openjdk-17 AS build

# Directorio de trabajo dentro del contenedor
WORKDIR /app

# Copio el pom.xml para poder copiar las dependencias en el proyecto.
COPY pom.xml /app
RUN mvn dependency:go-offline

# Copio el código para crear el .jar en el contenedor.
COPY src ./src
RUN mvn clean package -DskipTests

# Verifico que se haya creado el .jar
RUN ls -la /app/target

# Etapa 2: Construyo la imagen que va al contenedor
# A partir de lo anterior, construyo mi contenedor con la imagen de jdk en la distribución Alpine
FROM eclipse-temurin:17-jdk

WORKDIR /app

COPY --from=build /app/target/grupo13-0.0.1-SNAPSHOT.jar /app/ticketera.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "/app/ticketera.jar"]