# Microservices Architecture Repository (Java / Spring Boot)

Welcome to the central repository for our Spring Boot microservices ecosystem. This project uses a Maven multi-module structure, containing **6 core microservices** along with **1 shared common module**.

---

## 📦 Services Overview & Status

| Module / Service | Type | Current Stage | Key Responsibilities |
| :--- | :--- | :--- | :--- |
| **`common-module`** | Shared Module | 🟡 Active Maintenance | Shared DTOs, response wrappers, custom exceptions, security filters, and utilities. |
| **`product-service`** | Core Microservice | 🚧 **IN PROGRESS** (Active) | Catalog management, SKU tracking, category trees, product attributes, and pricing. |
| **`inventory-service`** | Core Microservice | 📋 Planned | Stock reservations, multi-warehouse stock tracking, and low-stock alerts. |
| **`order-service`** | Core Microservice | 📋 Planned | Order creation, shopping cart management, status state machines, and saga orchestration. |
| **`payment-service`** | Core Microservice | 📋 Planned | Payment gateway integrations (Stripe/PayPal), transaction logging, and refunds. |
| **`notification-service`** | Core Microservice | 📋 Planned | Async events processing, transactional emails, SMS, and push notifications. |
| **`user-service`** | Core Microservice | 📋 Planned | User authentication/authorization (OAuth2/JWT), user profiles, and address management. |
