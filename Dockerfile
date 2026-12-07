FROM eclipse-temurin:21-jre AS assemble
WORKDIR /release
COPY release.part-* ./
RUN cat release.part-aa release.part-ab > app.jar

FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=assemble --chown=10001:10001 /release/app.jar /app/app.jar
USER 10001:10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/app/app.jar"]
