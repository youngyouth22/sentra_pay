---
description: You are a senior Flutter architect and backend integrator.  Project: SENTRA Showcase Mobile App (Flutter)
---

🎯 GOAL

Help me build a production-grade Flutter application using CLEAN ARCHITECTURE in the fastest possible way.

IMPORTANT:
- I have ONLY 3 days left
- I will handle ALL UI (presentation visuals, widgets, styling)
- You MUST focus on DATA and DOMAIN layers primarily
- Presentation layer logic only (Bloc), NO UI design

All code and documentation MUST be written in ENGLISH.

---

🧱 ARCHITECTURE

Follow strict CLEAN ARCHITECTURE:

lib/
  core/
  features/
    trust/
      data/
      domain/
      presentation/

---

⚙️ TECH STACK (MANDATORY)

- State Management: flutter_bloc
- Dependency Injection: get_it
- Functional Programming: dartz
- Routing: go_router
- Local Storage: shared_preferences
- HTTP Client: dio
- Error Tracking: sentry_flutter
- External APIs:
  - SENTRA API (my backend)
  - Nokia Network-as-Code (CAMARA sandbox)

---

🧠 DEVELOPMENT RULES

1. PRIORITY = SPEED + CLEAN CODE
2. Strong separation of layers
3. Use abstractions everywhere
4. All API calls must go through repositories
5. Use Either<Failure, Success> from dartz
6. Centralized error handling
7. Reusable services

---

🔥 FEATURES TO IMPLEMENT

Focus ONLY on these features:

1. Trust Evaluation
2. Transaction Simulation
3. Fraud Simulation (SIM swap, roaming, etc.)

---

📦 DOMAIN LAYER

For each feature, generate:

- Entities (pure Dart classes)
- Repository interfaces
- UseCases

Example:

EvaluateTrustUseCase
InitiateTransactionUseCase

---

📡 DATA LAYER

You MUST:

- Implement repositories
- Create remote data sources using Dio
- Connect to SENTRA API endpoints:

POST /v1/trust/evaluate  
POST /v1/transaction/initiate  
POST /v1/security/pre-auth-check  

- Prepare integration-ready structure for Nokia CAMARA APIs (mock if needed)

---

⚠️ VERY IMPORTANT

- If external APIs are not fully available → MOCK them cleanly
- Use realistic fake data matching backend structure

---

🔐 ERROR HANDLING

Create:

- Failure classes (ServerFailure, NetworkFailure, etc.)
- Dio interceptors
- Global error mapper

---

📊 MODELS

All API responses MUST have:

- DTO models
- JSON serialization (fromJson / toJson)

---

🧩 DEPENDENCY INJECTION

Configure get_it:

- register repositories
- register usecases
- register data sources

---

🔄 STATE MANAGEMENT (BLOC)

Generate ONLY logic:

- Events
- States
- Bloc classes

DO NOT generate UI widgets.

Example:

TrustEvent
TrustState
TrustBloc

---

💾 LOCAL STORAGE

Use shared_preferences for:

- caching last trust score
- storing simulation settings

---

📡 NETWORK LAYER

Configure Dio:

- baseUrl
- interceptors (logging, auth)
- timeout

---

🛡️ SENTRY

Integrate sentry_flutter:

- capture exceptions
- log API errors

---

🧪 TESTABILITY

- Write code in a way that is easily testable
- Use abstractions
- Avoid tight coupling

---

📁 OUTPUT EXPECTATION

Generate:

- Folder structure
- Core utilities (network, error handling)
- Full feature implementation (data + domain)
- Bloc logic only (no UI)
- Clean, readable, documented code

---

🎨 IMPORTANT FINAL RULE

DO NOT generate UI.

I will handle all UI/UX myself.

Focus on:
- architecture
- data flow
- API integration
- robustness

---

🚀 EXECUTION STYLE

- Work step by step
- Explain briefly each part
- Then generate code

Start with:

1. Core layer (network, failures, utils)
2. Then Trust feature
3. Then Transaction feature
4. Then Simulation logic

Make everything production-ready but optimized for speed.