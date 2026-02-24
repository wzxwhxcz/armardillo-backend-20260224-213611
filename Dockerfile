FROM eclipse-temurin:11-jdk AS builder

WORKDIR /workspace

COPY gradlew gradlew
COPY gradlew.bat gradlew.bat
COPY build.gradle build.gradle
COPY settings.gradle settings.gradle
COPY framework.jar framework.jar
COPY gradle gradle
COPY libs libs
COPY src src
COPY base base
COPY arsc arsc
COPY dex2c dex2c
COPY dex2jar dex2jar
COPY dexlib2 dexlib2
COPY Plugin Plugin

RUN chmod +x ./gradlew && ./gradlew --no-daemon clean jar -x test

RUN mkdir -p /out/plugins && \
    cp build/libs/Ultima-1.0-SNAPSHOT.jar /out/Ultima.jar && \
    find Plugin -path "*/build/libs/*.jar" -type f -exec cp {} /out/plugins/ \;

FROM eclipse-temurin:11-jre

RUN apt-get update && \
    apt-get install -y --no-install-recommends openssl tini && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /opt/armadillo

COPY --from=builder /out/Ultima.jar /opt/armadillo/Ultima.jar
COPY --from=builder /out/plugins /opt/armadillo/plugins
COPY --from=builder /workspace/framework.jar /opt/armadillo/framework.jar
COPY docker/app-data-seed /opt/armadillo/app-data-seed
COPY docker/entrypoint.sh /opt/armadillo/entrypoint.sh

RUN chmod +x /opt/armadillo/entrypoint.sh

ENV ARM_PROFILE=docker \
    ARM_DATA_DIR=/app/data \
    TZ=Asia/Shanghai

VOLUME ["/app/data"]

EXPOSE 8000 8080 15000 16000

ENTRYPOINT ["/usr/bin/tini", "--", "/opt/armadillo/entrypoint.sh"]
