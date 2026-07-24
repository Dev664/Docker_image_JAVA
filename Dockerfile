# Build the application with a JDK image.
FROM eclipse-temurin:21-jdk AS build
WORKDIR /app
COPY src ./src
RUN mkdir -p out && javac -d out src/main/java/com/example/App.java

# Run it with a compact JRE image.
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/out ./out
ENTRYPOINT ["java", "-cp", "/app/out", "com.example.App"]
