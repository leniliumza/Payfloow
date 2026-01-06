# payflow

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.
OVERVIEW
FlowPay/PayFlow Frontend is the Flutter-based client application for the FlowPay/Payflow accounting platform. It provides a clean, mobile-first and web-first user interface for South African small businesses to manage invoicing, payments, and accounting data.

This frontend is not the source of financial truth. All accounting rules, VAT logic, ledger posting, and reconciliation decisions are enforced by the Java backend. The frontend is responsible for presentation, orchestration, and user interaction only.

CORE PRINICIPLES
Before writing code, every developer must understand these rules:
1. Backend is the source of truth 
    - No balances are calculated client-side
    - No VAT logic lives in Flutter
    - No ledger or reconciliation decisions are made in the UI

2. Flutter renders decisions, it does not make them
    - The backend validates and posts financial events
    - Flutter displayes results and handles user flows

3. Riverpod manages state, not business rules
    - State = loading, success, error, draft input
    - Business rules = backend only

Breaking these principles will introduce accounting errors and is not acceptable.

TECHNOLOGY STACK
    - Framework: Flutter (Web + Mobile)
    - Language: Dart
    - State Management: Riverpod
    - Arcbitecture Pattern: Clean Architecture/ MVVM hybrid
    - HTTP: dio or http package 
    - Auth: JWT/ OAuth tokens provided by backend /* Might change thus to Firebase Auth + backend refresh */
    - Target Platforms:
        - Flutter Web
        - Android
        - iOS

PROJECT STRUCTURE

lib/
├── app/
│ ├── app.dart # App root
│ ├── router.dart # Navigation & routing
│
├── core/
│ ├── api/ # HTTP clients
│ ├── config/ # Environment & app config
│ ├── errors/ # Error models & mappers
│ ├── widgets/ # Shared UI components
│
├── features/
│ ├── auth/
│ ├── customers/
│ ├── invoices/
│ ├── payments/
│ ├── reports/
│
├── models/ # DTOs only (no logic)
├── repositories/ # API access layer
├── state/ # Riverpod providers & notifiers
└── main.dart # Entry point

STATE MANAGEMENT (Riverpod) 
/* Could add freezed unions to add type-safe states that cut boilerplate 30% to enforce immutability */

What Riverpod is used for 
    - UI loafing and error states
    - Draft form data (e.g. invoice creation)
    - Cached API responses
    - Session and authentication state

What Riverpod Must Not Do
    - Calculate totals
    - Apply VAT rules
    - Determine ledger behaviour
    - Perform reconciliation logic

Provider Types Used
    - Provider -> dependency injection
    - FutureProvider -> read-only API data
    - StateNotifierProvider -> user actions and commands

Data Flow
UI Widget -> Riverpod Notifier -> Repository -> API Client -> Java Backend

Widgets never call APIs directly 

API COMMUNICATION
    - REST-based communication
    - JSON request/response bodies
    - All write operations trigger backend validation

Example Endpoints 
    - POST /invoices
    - GET /reports/profit-loss
    - POST /payments
Errors returned by the backend are mapped to user-friendly messages in the UI

ERROR HANDLING STRATEGY
    - Network erros -> retry or show connectivity message
    - Validation erros -> display backend-provided message
    - Server errors -> generic error with support reference

Errirs are never silently ignored.
/* sentry_flutter + backend codes for real-tune crash grouping, user telemetry without reinventing wheels */

AUTHENTICATION & AUTHORIZATION
    - JWT tokens stored securely 
    - Token refresh handled transparently
    - UI elements gated by role (admin, accountant, viewer)

The backend enforces permissions. The frontend only reflects them.

UI GUIDELINES
    - Mobile-first layouts
    - Clear financilal language (no jargon where possible)
    - Explicit confirmations for destructive actions
    - No hidden automation

Accounting UX prioritses clarity over cleverness

OFFLINE & RESILIENCE (Planned)
Future phases may include: 
    - Request queuing when offline
    - Automatic retries
    - Conflict resolution via backend responses

Offline mode will never attempt to post ledger entries locally.
/* Could change the approach to use Hive + drift for sync; Local-first reads, conflict-free via backend timestamps */

TESTING 
    - Widget tests for UI behaviour
    - Provider tests for state transitions 
    - Mock API responses for error scenarios

No financial logic is tested in the frontend. That belongs to the backend test suite.

DEVELOPMENT RULES (STRICT)

    - No double for money
    - No VAT math in Dart
    - No widget-to-API shortcuts
    - No silent error handling

If unsure, ask before implementing.

GETTING STARTED

    1. Install Flutter SDK
    2. Clone the repository
    3. Configure environment variables
    4. Run: 
        flutter pub get
    
FINAL NOTE 
FlowPay Frontend in intentionally boring in its logic.
If something feels too simple, that is usually correct. If somehting feels clever, it probably does not belong here. 
Accounting software rewards discipline, not creativity. 


A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
