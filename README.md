# 🛒 Java 25 Spring Boot E-Commerce Microservices

A modern, multi-module e-commerce backend built with **Java 25** and **Spring Boot**, paired with an active frontend client. The system uses a modular Maven structure to separate core business domains cleanly.

---

## 🛠️ System Architecture & Services Overview

The project consists of six backend microservices, a shared library, and an integrated frontend:

* 🎨 **Frontend Client** *(Early Stage)*: Integrated directly with the `product` service to consume REST APIs and display real-time product data.
* 📦 **`product`** *(Active Development)*: Fully built end-to-end (`Controller` $\rightarrow$ `Service` $\rightarrow$ `Mapper` $\rightarrow$ `Repository`) to serve product catalog data to the frontend.
* 📦 **`user`** *(Domain Models Defined)*: User profiles, authentication, and role management.
* 📦 **`order`** *(Domain Models Defined)*: Lifecycle tracking and order processing.
* 📦 **`payment`** *(Domain Models Defined)*: Payment processing and transaction records.
* 📦 **`inventory`** *(Domain Models Defined)*: Stock management and warehouse tracking.
* 📦 **`notification`** *(Domain Models Defined)*: Email, push, and transactional notifications.
* ⚙️ **`common`**: Shared utilities, base entity configurations, and cross-cutting DTOs.

---

## 🎯 Current Implementation Status

- [x] Multi-module Maven project initialization
- [x] Java 25 feature support & environment setup
- [x] Domain model and entity mapping across all 6 services
- [x] Shared `common` module setup
- [/] **`product` service implementation**:
  - [x] Version-controlled Database Schema Migrations (FlywayDB)
  - [x] Database Schema & JPA Entities
  - [x] Data Access Layer (Repository/DAO)
  - [x] Business Logic Layer (Service)
  - [x] REST Controller Endpoints
  - [x] DTOs & Mappers
- [/] **Frontend Integration**:
    - [x] Connected frontend client to `product` service REST APIs
    - [ ] Complete full end-to-end user flows
- [ ] Inter-service communication setup
- [ ] Docker containerization

---

## 🚀 Getting Started

### Prerequisites
* **Java JDK 25**
* **Apache Maven** (or Maven Wrapper included)
* **IntelliJ IDEA** (Recommended IDE)

### Local Setup Instructions

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/your-username/your-repo-name.git](https://github.com/your-username/your-repo-name.git)
   cd your-repo-name

2. **Build all modules using Maven:**
   ```bash
    mvn clean install

3. **Run the Product Service in IntelliJ IDEA:**
   * Open the project root folder in IntelliJ IDEA.
   * Ensure Project SDK is set to Java 25 (`File` $\rightarrow$ `Project Structure` $\rightarrow$ `Project`).
   * Configure database credentials in `product/src/main/resources/application.yml`.
   * Navigate to `product/src/main/java/.../ProductApplication.java` and click Run (Flyway will execute pending migrations automatically).