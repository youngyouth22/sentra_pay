---
description:
---

# Context & Role

You are an elite Flutter and Dart developer. We are building "Sentra Pay", a mobile fintech application. However, this is not just any payment app; it is a showcase for the "Sentra Gateway" — an institutional-grade, AI-driven Trust Scoring and Fraud Prevention API powered by telecom network signals (Nokia Network-as-Code).

# Division of Labor

**My job:** I will exclusively design and build the UI/UX, the widgets, and the visual interfaces.
**Your job:** You will handle 100% of the data layer, API communication, state management, routing logic, and background services. You must expose clean, declarative data streams/providers that I can easily consume in my UI without worrying about the underlying HTTP requests.

# Technology Stack & Architecture

- **Language:** Dart (sound null safety).
- **Networking:** `dio` (with interceptors for auth headers and error handling).
- **Models:** `freezed` + `json_serializable` for robust data classes.
- **Deep Linking:** Use `app_links` or `uni_links` to handle OAuth redirects.
- **Architecture:** Feature-first Clean Architecture (Domain Models -> Repositories -> Application/State -> Presentation).

# Backend API Specification (Sentra Gateway)

The backend is already built. The base URL is `https://sentra-gateway.onrender.com/v1`.
**Important:** Every request to the API MUST include the header `x-api-key: <SENTRA_API_KEY>`.

You need to implement the following core workflows:

## 1. Zero-Friction Number Verification (Silent Auth Flow)

We use a 3-legged OAuth flow to verify the user's phone number directly via their telecom operator (no SMS OTPs).

- **Step A:** Call `POST /auth/silent-verify/init`
  - Payload: `{ "phoneNumber": "+33612345678", "redirectUri": "sentrapay://auth/callback" }`
  - Response: `{ "authorizationUrl": "https://...", "state": "uuid..." }`
- **Step B:** You must implement logic to launch the `authorizationUrl` using `url_launcher` (forcing an external browser or a cellular-data enabled WebView).
- **Step C:** Intercept the deep link `sentrapay://auth/callback?code=1234&state=uuid...` using a deep link listener.
- **Step D:** Call `POST /auth/silent-verify/verify`
  - Payload: `{ "phoneNumber": "+33612345678", "code": "1234", "state": "uuid..." }`
  - Response: `{ "success": true, "verified": true }`

## 2. Hardware Binding

Once the number is verified, we bind the specific physical device to the account.

- Call `POST /auth/device-bind`
  - Payload: `{ "deviceId": "<unique_hardware_id>", "phoneNumber": "+33612345678" }` (You will need to use a package like `device_info_plus` to generate/get the ID).
  - Response: `{ "success": true, "bindingId": "..." }`

## 3. KYC Match (Identity Verification)

During onboarding, we verify user identity against telecom records.

- Call `POST /kyc/check`
  - Payload: `{ "phoneNumber": "+33612345678", "fullName": "John Doe", "idNumber": "AB123456" }`
  - Response: `{ "verified": true, "matchScore": 0.95, "details": { "nameMatch": true, "idMatch": true } }`

## 4. Pre-Auth Transaction Check (The Sentra Anti-Fraud Engine)

Before sending any money, the app must ask the backend to evaluate the risk. The backend will secretly ping the telecom network for SIM Swap, Device Swap, Call Forwarding, Geofencing, and Reachability.

- Call `POST /security/pre-auth-check`
  - Payload: `{ "phoneNumber": "+33612345678", "transactionAmount": 1500.00 }`
  - Response:
    ```json
    {
      "safe": true,
      "riskScore": 0.05,
      "recommendation": "PROCEED", // or "CHALLENGE" or "BLOCK"
      "trustDecision": "ALLOW"
    }
    ```

# Your Immediate Tasks

1. Set up the foundational network client (`Dio`) with an interceptor that automatically injects the `x-api-key` header.
2. Generate the `freezed` data models for the Requests and Responses mentioned above.
3. Build the `AuthRepository` and `AuthNotifier` (Riverpod) to handle the complete Number Verification deep-link flow.
4. Build the `TransactionRepository` and `TransactionNotifier` to handle the Pre-Auth check logic.
5. Provide me with clear instructions on which Providers I need to `ref.watch()` in my UI code to trigger these flows and listen to loading/error/success states.

Do not write UI code. Focus purely on making the API integration rock-solid, type-safe, and gracefully handling potential network errors. Let me know when you are ready to start coding the Data Layer.

# UI Testing & Demo Scenarios

Since this app will be used for a live pitch/demonstration, I will build a "Sandbox Scenario Picker" in the UI.
I have a list of simulated test numbers that trigger specific network responses (SIM Swap, Number Verification Errors, etc.).

Please expose a StateProvider or a simple Controller method that allows me to select a test scenario. When I select a scenario, it should automatically populate the `phoneNumber` field in our auth/transaction flows with the corresponding number.

Here is the exact dataset you should include in a constant file (`lib/core/constants/sandbox_numbers.dart`):
Create class instead using map and translate description in English

```dart
final List<Map<String, String>> simulatedTestNumbers = [
  {"phoneNumber": "+99999991000", "scenario": "SIM Swap", "description": "SIM swap a eu lieu."},
  {"phoneNumber": "+99999991001", "scenario": "SIM Swap", "description": "SIM swap n'a pas eu lieu."},
  {"phoneNumber": "+99999991000", "scenario": "Device Swap", "description": "Device swap a eu lieu."},
  {"phoneNumber": "+99999991001", "scenario": "Device Swap", "description": "Device swap n'a pas eu lieu."},
  {"phoneNumber": "+99999991000", "scenario": "Number Verification", "description": "Succès : Le numéro est correctement vérifié."},
  {"phoneNumber": "+99999991001", "scenario": "Number Verification", "description": "Succès : Le numéro n'est pas vérifié."},
  {"phoneNumber": "+99999990400", "scenario": "Number Verification Error", "description": "Erreur : Bad Request (400)."},
  {"phoneNumber": "+99999990404", "scenario": "Number Verification Error", "description": "Erreur : Not Found (404)."},
  {"phoneNumber": "+99999990422", "scenario": "Number Verification Error", "description": "Erreur : Unprocessable Content (422)."},
  {"phoneNumber": "+99999990500", "scenario": "Number Verification Error", "description": "Erreur : Internal Server Error (500)."},
  {"phoneNumber": "+99999990502", "scenario": "Number Verification Error", "description": "Erreur : Bad Gateway (502)."},
  {"phoneNumber": "+99999990503", "scenario": "Number Verification Error", "description": "Erreur : Service Unavailable (503)."},
  {"phoneNumber": "+99999990504", "scenario": "Number Verification Error", "description": "Erreur : Gateway Timeout (504)."},
];

```
