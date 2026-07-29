FROM maven:3.9.16-eclipse-temurin-25 AS builder

WORKDIR /app

# 1. Copy parent pom
COPY pom.xml ./

# 2. Copy POMs for ALL modules defined in parent <modules>
COPY common/pom.xml ./common/
COPY product/pom.xml ./product/
COPY inventory/pom.xml ./inventory/
COPY notification/pom.xml ./notification/
COPY order/pom.xml ./order/
COPY payment/pom.xml ./payment/
COPY user/pom.xml ./user/

# 3. Copy source code ONLY for the ones actually being built
COPY common/src ./common/src
COPY product/src ./product/src

# 4. Build product (and required dependencies like common)
RUN mvn clean package -pl product -am -DskipTests

# --- Runner Stage ---
FROM eclipse-temurin:25-jdk AS runner

WORKDIR /app

COPY --from=builder /app/product/target/product-0.0.1-SNAPSHOT.jar ./app.jar

EXPOSE 4007

ENTRYPOINT ["java", "-jar", "app.jar"]