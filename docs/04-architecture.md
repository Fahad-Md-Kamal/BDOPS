# B-DOPS — Architecture

**Bangladesh Dengue Outbreak Prevention Surveillance System**

*System-level architecture, technology stack, repository layout, and a worked example of a request flowing end-to-end through the system. Written for developers and technical reviewers.*

Related: [Backend API Reference](05-backend-api-reference.md) · [Database Schema](06-database-schema.md) · [Mobile App Guide](07-mobile-app-guide.md) · [Deployment & Setup](08-deployment-and-setup.md)

---

## 1. System Diagram

```mermaid
flowchart TB
    subgraph Client["Flutter Mobile Client (Android / iOS)"]
        Screens["Screens (Provider state)"]
        Services["dio HTTP services"]
        Screens --> Services
    end

    subgraph API["Django REST API (config/)"]
        URLs["URL routing"]
        Views["DRF Views"]
        Serializers["Serializers"]
        Models["Models (ORM)"]
        Consumer["ChatConsumer (Channels/ASGI)"]
        URLs --> Views --> Serializers --> Models
    end

    DB[("Relational Database\n(SQLite dev / PostgreSQL target)")]
    Redis[("Redis\n(channel layer — target state)")]
    Stripe["Stripe Checkout"]
    OpenCV["OpenCV Haar-cascade\n(larva detection)"]
    WKHTML["wkhtmltopdf\n(PDF reports)"]

    Services -- "HTTPS / JSON, JWT bearer" --> URLs
    Services -- "WebSocket, JWT in query string" --> Consumer
    Models --> DB
    Consumer --> Redis
    Consumer --> Models
    Views --> OpenCV
    Views --> WKHTML
    Views --> Stripe

    AdminBrowser["Admin Browser"] -- "Django Admin (HTML)" --> Views
```

**Reading this diagram:** the mobile client talks to the API over two channels — synchronous REST calls (all screens except chat) and a persistent WebSocket (chat only). The API itself is a single Django project internally split into seven apps (see [Backend API Reference](05-backend-api-reference.md)), all sharing one database. Three external dependencies sit at the edge: Stripe for payment processing, OpenCV for the larva-detection heuristic, and `wkhtmltopdf` for PDF generation — none of these are optional at runtime today (there's no feature flag to disable them if unavailable).

---

## 2. Component Responsibilities

| Component | Directory | Responsibility |
|---|---|---|
| Users App | `api/userApp/` | Identity, authentication, roles, profiles |
| Cases App | `api/casesApp/` | Case reports, larva detection, approval/resolution, charts, PDF reports |
| Assignment App | `api/userAssignments/` | Case-to-staff assignment and task checklists |
| Patient Tracking App | `api/patientTracking/` | Confirmed-patient registry and geo-warned areas |
| Forum App | `api/forumApp/` (+ `commentApp/`) | Blog posts and threaded comments |
| Chat App | `api/chat/` | Real-time specialist consultation (WebSocket) |
| Donation App | `api/donation_app/` | Donations and Stripe payment sessions |
| Project config | `api/config/` | Settings, URL root, ASGI/WSGI entry points, Channels routing, shared abstract model |
| Mobile Client | `bdopsApp/lib/` | All user-facing screens, state, and API integration |

Each backend app is self-contained (own `models.py`, `serializers.py`, `views.py`, `urls.py`), mounted under its own URL prefix by `config/urls.py`. This mirrors the [Component Diagram](../diagrams/Component%20Diagram/) and [Class Diagram](../diagrams/Class%20Diagram/) in `/diagrams`.

---

## 3. Repository Layout

```
BDOPS/
├── api/                      Django backend
│   ├── config/               Project settings, URL root, ASGI/routing
│   ├── userApp/              Identity & auth
│   ├── casesApp/              Case reporting, detection, reports
│   │   └── cascade/           OpenCV Haar-cascade classifier data
│   ├── userAssignments/       Assignments & tasks
│   ├── patientTracking/       Patients & warned areas
│   ├── forumApp/              Blog posts
│   │   └── commentApp/        Comments (sub-app)
│   ├── chat/                  Real-time chat (Channels)
│   ├── donation_app/          Donations & Stripe
│   ├── static_files/, media_content/
│   └── requirements.txt, manage.py
├── bdopsApp/                 Flutter mobile client
│   ├── lib/
│   │   ├── models/, providers/, services/, shared/, utils/
│   │   ├── views/             Screens, grouped by feature
│   │   └── widgets/
│   ├── android/, ios/
│   └── pubspec.yaml
├── diagrams/                 UML diagrams (Use Case, ERD, Class, Component, Deployment, Sequence)
└── docs/                     This documentation set
```

---

## 4. Worked Example: Raising and Resolving a Case

To make the architecture concrete, here is one feature traced end-to-end through every layer — the flow described from the user's side in [Feature Guide §2](03-feature-guide.md#2-reporting--tracking-a-dengue-case).

```mermaid
sequenceDiagram
    participant U as Citizen (Flutter app)
    participant API as Django REST API
    participant CV as OpenCV cascade
    participant DB as Database
    participant A as Authority (Flutter app)
    participant S as Staff (Flutter app)

    U->>API: POST /case/check-image/ (photo)
    API->>CV: detectMultiScale(greyscale image)
    CV-->>API: bounding boxes (or none)
    API->>DB: save DetectedImage (annotated if matched)
    API-->>U: DetectedImage result

    U->>API: POST /case/ (lat, lng, detected_image)
    API->>DB: create RaisedCase (is_approved=False, is_solved=False)
    API-->>U: 201 Created

    A->>API: GET /case/ (review queue)
    API->>DB: fetch pending cases
    DB-->>API: RaisedCase rows
    API-->>A: list

    A->>API: PATCH /case/{id}/ (is_approved=True)
    API->>DB: update RaisedCase
    Note over DB: Case now visible on public map

    A->>API: POST /assignment/create/ (issue_case, assign_to=Staff)
    API->>DB: create Assignment
    API-->>A: 201 Created

    S->>API: GET /assignment/list/ (staff sees own only)
    API->>DB: filter assign_to=request.user
    DB-->>API: Assignment rows
    API-->>S: list

    S->>API: PATCH /assignment/task/{id}/ (is_done=True) [per task]
    API->>DB: update Task

    S->>API: PATCH /case/{id}/ (is_solved=True)
    API->>DB: update RaisedCase
    Note over DB: Case now shows resolved on the public map
```

Three things worth noting from this trace:
1. **Detection happens before persistence of a case** — the check-image call and the case-creation call are two separate requests; a citizen could theoretically submit a case with a photo that was never run through detection by calling `/case/` directly without calling `/case/check-image/` first, since the two aren't enforced as a single transaction (see [Known Issues](09-known-issues-and-technical-debt.md) for related authorization gaps).
2. **The map's two states** (pending vs. approved) are just one boolean flip (`is_approved`) triggered by an Authority — there's no separate "moderation queue" data structure, the same `RaisedCase` table serves both list views with different filters.
3. **Nothing in this flow pushes a notification** — the Authority only sees a new pending case by pulling `/case/` themselves, and the assigned Staff member only sees a new assignment by pulling `/assignment/list/` themselves. This is the concrete shape of the "no push notifications" gap noted in the other docs.

---

## 5. Real-Time Layer (Chat)

Chat is the one feature that doesn't fit the plain REST request/response model, so it gets its own transport:

```mermaid
flowchart LR
    Client["Flutter WebView\n(loads server-rendered chat page)"] -- "ws://.../ws/chat/{user_id}/?token=JWT" --> MW["TokenAuthMiddleware\n(decodes JWT → scope['user'])"]
    MW --> Consumer["ChatConsumer.connect()"]
    Consumer -- "get_or_create_personal_thread" --> DB[("Thread / Message tables")]
    Consumer -- "channel_layer.group_send" --> Group["Group: presonal_thread_&lt;id&gt;"]
    Group --> Consumer2["Other participant's ChatConsumer"]
    Consumer2 --> OtherClient["Other participant's app"]
```

This runs on Django Channels (ASGI) alongside the synchronous DRF views — both share the same Django process and models, but the WebSocket path is authenticated by a custom middleware rather than DRF's standard authentication classes (see [Backend API Reference §7](05-backend-api-reference.md#7-chat--chat--websocket) for the specifics, including the `presonal_thread` naming quirk baked into the group-name string).

---

## 6. Technology Stack

| Layer | Technology | Notes |
|---|---|---|
| Backend framework | Django 3.1 + Django REST Framework 3.11 | See [Known Issues](09-known-issues-and-technical-debt.md) re: version currency |
| Real-time | Django Channels (ASGI) | Currently `InMemoryChannelLayer`; Redis-backed config exists but is commented out |
| Auth | `djangorestframework-simplejwt`, `dj-rest-auth` (JWT cookie), Basic, Session | All enabled simultaneously at the project level |
| Database | SQLite (dev) → PostgreSQL + PostGIS (target) | See [Database Schema](06-database-schema.md) |
| Image processing | Pillow (thumbnailing), OpenCV (`opencv-python`) | Larva detection is a classical Haar-cascade, not a trained neural net |
| PDF generation | `django-wkhtmltopdf` / `pdfkit` | Requires the `wkhtmltopdf` binary on the host |
| Payments | Stripe Checkout | See known data-integrity caveat in [Known Issues §3.2](09-known-issues-and-technical-debt.md#32-stripe-checkout-sessions-never-reliably-become-donation-records) |
| Mobile client | Flutter/Dart, Provider, `dio` | See [Mobile App Guide](07-mobile-app-guide.md) |
| Maps | Google Maps SDK (`google_maps_flutter`) | Used for case pins, clustering, and warned-area overlays |

---

## 7. Deployment Topology (Current Design Intent)

Per `diagrams/Deployment Diagram/`: an Android/iOS client and an admin browser both call a single web server (Cloud Linux OS) hosting the Django API (views, serializers, models deployed together), backed by a separate database server. This is a standard single-region topology appropriate for a pilot. See [Deployment & Setup](08-deployment-and-setup.md) for the concrete setup steps and environment configuration, and [Known Issues §4](09-known-issues-and-technical-debt.md#4-infrastructure--deployment-🔴🟡) for the gap between this design intent and today's actual (containerless, CI-less) deployment process.
