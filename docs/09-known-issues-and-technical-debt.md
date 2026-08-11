# B-DOPS — Known Issues & Technical Debt

**Bangladesh Dengue Outbreak Prevention Surveillance System**

*A detailed, prioritized catalogue of technical debt, correctness issues, and enhancement opportunities across the backend, mobile app, infrastructure, and process. Written for the development team and technical decision-makers planning the path from prototype to production.*

Related: [Stakeholder Overview](01-stakeholder-overview.md) · [Management Briefing](02-management-brief.md) · [Architecture](04-architecture.md) · [Database Schema](06-database-schema.md) · [Deployment & Setup](08-deployment-and-setup.md)

---

## How to Read This Document

Every recommendation is tagged with a **priority** and an **effort** estimate so it can be triaged into sprints directly.

**Priority**
- 🔴 **Critical** — a live security/data-integrity risk, or something that will visibly break in front of users or reviewers. Fix before any public demo or pilot.
- 🟠 **High** — a correctness bug or structural gap that will cause real incidents once there's real usage.
- 🟡 **Medium** — quality, maintainability, or scale debt that isn't urgent but compounds if deferred.
- 🟢 **Low** — polish, modernization, or forward-looking investment.

**Effort**: **S** (hours), **M** (a few days), **L** (1–2 weeks), **XL** (a dedicated phase/multi-week workstream).

---

## 1. Priority Matrix — Everything at a Glance

| # | Item | Priority | Effort | Section |
|---|---|---|---|---|
| 1 | Rotate & externalize hardcoded `SECRET_KEY` and Stripe key | 🔴 | S | §2.1 |
| 2 | Disable `DEBUG`, restrict `ALLOWED_HOSTS`, restrict CORS | 🔴 | S | §2.2 |
| 3 | Add explicit permission classes to open endpoints (patient data especially) | 🔴 | M | §2.3 |
| 4 | Fix task-update-by-position bug in `AssignmentDetailSerializer` | 🟠 | S | §3.1 |
| 5 | Fix Stripe donation flow so payment confirmation persists a `Donation` record | 🟠 | M | §3.2 |
| 6 | Migrate SQLite → PostgreSQL | 🔴 | M | §4.1 |
| 7 | Add automated test coverage (currently ~0%) | 🟠 | XL | §5 |
| 8 | Replace `print()` debugging with structured logging + error tracking | 🟠 | M | §6 |
| 9 | Add CI/CD pipeline (none exists today) | 🟠 | M | §6.3 |
| 10 | Containerize backend (no Dockerfile exists today) | 🟡 | M | §4.2 |
| 11 | Move Channels to Redis-backed layer for horizontal scaling | 🟡 | S | §4.3 |
| 12 | Modernize Flutter/Dart toolchain (pre-null-safety, EOL packages) | 🟠 | XL | §7 |
| 13 | Replace deprecated `charts_flutter` package | 🟠 | M | §7.2 |
| 14 | Replace WebView-based chat with native implementation | 🟡 | L | §7.3 |
| 15 | Replace WebView-based Stripe Checkout with native SDK | 🟡 | M | §7.3 |
| 16 | Add push notifications | 🟡 | L | §8.1 |
| 17 | Add offline case-submission queuing | 🟡 | L | §8.2 |
| 18 | Normalize role model from boolean flags to a proper roles table | 🟡 | M | §9.1 |
| 19 | Add DB indexes for map/geo queries | 🟡 | S | §9.2 |
| 20 | Reduce excessive lat/lng decimal precision | 🟢 | S | §9.2 |
| 21 | Implement patient/warned-area proximity alerting (currently just stored, not acted on) | 🟠 | L | §8.3 |
| 22 | Add API documentation (OpenAPI/Swagger) | 🟡 | S | §10.1 |
| 23 | Add environment-based configuration (`.env` / `django-environ`) | 🔴 | S | §2.1 |
| 24 | Data governance policy for patient health data | 🔴 | M | §11 |
| 25 | Fix in-code typos affecting protocol contracts (`presonal_thread`, etc.) | 🟢 | S | §6.1 |

---

## 2. Security & Configuration (🔴 Critical — address first)

### 2.1 Secrets are hardcoded and committed to source control
`api/config/settings.py` contains a literal Django `SECRET_KEY` and a live-looking Stripe secret key (`stripe.api_key = "sk_test_..."`), both committed directly to the repository. There is no `.env` file, no `django-environ`/`python-decouple` usage, and no `local_settings.py` pattern despite `.gitignore` already anticipating one.

**Fix:**
- Rotate both keys immediately — treat them as compromised the moment this repository is shared with anyone external (including a tender evaluator).
- Introduce `django-environ` (or `python-decouple`) and load `SECRET_KEY`, the Stripe key, database credentials, and JWT signing config from environment variables.
- Add a `.env.example` documenting required variables without real values.
- Verify no secret has ever been pushed to a public remote; if so, purge it from Git history, not just the latest commit.

### 2.2 Development-mode settings are the checked-in defaults
`DEBUG = True`, `ALLOWED_HOSTS = ['*']`, and `CORS_ORIGIN_ALLOW_ALL = True` are all unconditional in `settings.py` — there's no environment-based split between dev/staging/prod.

**Fix:** Read `DEBUG`, `ALLOWED_HOSTS`, and CORS origins from environment variables, defaulting to the secure setting (`DEBUG=False`, explicit host list, explicit CORS allow-list) so a missing environment variable fails safe rather than fails open.

### 2.3 Authorization gaps — several endpoints rely on DRF's open default
`REST_FRAMEWORK['DEFAULT_PERMISSION_CLASSES']` is commented out in `settings.py`, so any view that doesn't explicitly set `permission_classes` is effectively `AllowAny`. Confirmed instances of this today:

| Endpoint | Risk |
|---|---|
| `POST /case/` (raise a case) | Unauthenticated users can currently create cases |
| `/patient/*` (all patient endpoints) | No permission classes set at all — anyone can create/read/update/delete confirmed-patient health records; there's a `# TODO: Only Staff users can input this data.` comment in `patientTracking/views.py` acknowledging this gap directly |
| `/assignment/*` | No explicit permission classes — assignment creation/viewing isn't restricted to authorities as the workflow intends |

**Fix:** Set a secure project-wide default (`IsAuthenticated`) in `DEFAULT_PERMISSION_CLASSES`, then layer role-specific permission classes per view (e.g. a custom `IsAuthorityOrReadOnly`, `IsStaffUser`) rather than relying on serializer-level `perform_create` logic alone to imply access control. This is especially urgent for `patientTracking`, since patient health data is the most sensitive data category in the system.

### 2.4 Password reset flow is stubbed, not implemented
`userApp/views.py` and `userApp/urls.py` both have TODOs for password reset/change (`dj_rest_auth.urls` password-reset include is commented out). There is currently no way for a user who forgets their password to recover their account except an administrator manually resetting it via Django Admin.

**Fix:** Wire up `dj-rest-auth`'s password reset flow (it's already a dependency) with an email backend.

---

## 3. Correctness Bugs in Existing Logic (🟠 High)

### 3.1 Task updates are matched by list position, not by ID
`userAssignments`'s `AssignmentDetailSerializer.update()` pops the nested `assignment_tasks` array from the request and zip-updates existing `Task` rows **in whatever order they come back from the database**, matched positionally against the incoming list — not matched by each task's ID. If the client's array order differs even slightly from the server's stored order (a very plausible client-side sort, or a task added/removed elsewhere in the meantime), this **silently writes the wrong update to the wrong task**.

**Fix:** Match each incoming task dict to its existing row by `id` explicitly; reject (or ignore) task IDs in the payload that don't belong to the assignment being updated.

### 3.2 Stripe checkout sessions never reliably become donation records
`DonationSessionSerializer.create()` in `donation_app` returns `validated_data` rather than persisting anything, and its hardcoded `success_url`/`cancel_url` (`https://success.com/...`, `https://cancel.com/`) are placeholder domains that were clearly never wired to a real post-payment callback. A completed Stripe payment today does not automatically produce a `Donation` row — the only way a `Donation` gets created is through the entirely separate `/donation/list-create/` endpoint, meaning the payment ledger and the payment processor are **not connected**, and a user could complete a real charge with no corresponding record in the system (or vice versa, a record with no actual payment behind it).

**Fix:** Implement a Stripe webhook handler (`checkout.session.completed`) that creates the `Donation` record server-side once payment is confirmed, remove the disconnected `/donation/list-create/` POST path (or restrict it to staff-only manual entry), and set `success_url`/`cancel_url` to real in-app deep links or hosted pages via environment configuration.

### 3.3 Chart data aggregation has no year boundary
`CasesChartData` groups `RaisedCase` rows by `"%B %y"` (month + 2-digit year) — this is actually handled reasonably, but there's no time-window bound (e.g. "last 12 months"), so the endpoint's cost and payload size grow unbounded as historical data accumulates.

**Fix:** Add a rolling window filter (e.g. last 12 months) and consider pre-aggregating via a scheduled job if case volume grows.

### 3.4 Comment list endpoint isn't scoped to its parent post
`CommentListAPIView` in `forumApp/commentApp` returns all comments across all blog posts rather than filtering by the `blog` the client actually wants. This works today only because the mobile client fetches comments through the blog-detail nested serializer instead of this endpoint — meaning the endpoint is effectively dead code with the wrong contract, which is worse than not existing (it will silently misbehave the first time something calls it directly).

**Fix:** Either add a `blog` filter to the queryset (`django_filters`, consistent with other list views) or remove the endpoint if it's genuinely unused.

---

## 4. Infrastructure & Deployment (🔴/🟡)

### 4.1 Database: SQLite in the checked-in configuration 🔴
SQLite has no real concurrent-write story and no separate backup/replication story — it is a development convenience, not a deployment target for a multi-user system, let alone one handling health data.

**Fix:** Move to PostgreSQL (already the natural pairing for Django), managed via environment-configured `DATABASE_URL`. This also unlocks proper geo-indexing later (PostGIS) if the map features grow beyond simple lat/lng storage.

### 4.2 No containerization, no CI/CD 🟠
There is no `Dockerfile`, no `docker-compose.yml`, and no `.github/workflows` (or any CI config) anywhere in the repository. Deployment today is entirely manual (`python manage.py runserver`, per the README), and there is no automated test/lint gate on changes.

**Fix:**
- Add a `Dockerfile` for the Django app (and a `docker-compose.yml` covering the app, Postgres, and Redis for local dev parity with production).
- Add a CI pipeline (GitHub Actions is the natural fit given the repo host) running `manage.py test`, a linter (`flake8`/`ruff`), and eventually the Flutter test suite on every PR.
- This is a prerequisite for any credible claim of production-readiness in a government procurement context — reviewers will ask how deployments are validated before they ship.

### 4.3 Channel layer is in-memory only 🟡
`CHANNEL_LAYERS` uses `InMemoryChannelLayer`; the Redis-backed config (`channels_redis`, already a dependency) is present in `settings.py` but commented out. In-memory channel layers only work within a single process — chat breaks the moment the app runs behind more than one worker/instance, which is the normal case in production.

**Fix:** Switch to `channels_redis.core.RedisChannelLayer` and stand up a Redis instance in every environment (already present as a dependency, so this is close to a one-line change plus infra provisioning).

### 4.4 Media storage is local disk
`MEDIA_ROOT`/`MEDIA_URL` serve uploaded images (case photos, profile photos, blog images) from local disk. This doesn't survive redeploys on ephemeral infrastructure and won't scale across multiple app instances.

**Fix:** Move to object storage (S3-compatible) via `django-storages` once the app is containerized/multi-instance.

---

## 5. Testing & Quality Assurance (🟠 High, XL effort — but foundational)

Current state: **three of seven backend apps** (`userApp`, `forumApp`, `userAssignments`) have no `tests.py` at all. The four that do (`casesApp`, `chat`, `donation_app`, `patientTracking`) each contain only Django's 3-line auto-generated stub — **there is no actual automated test coverage anywhere in the backend**, and the Flutter side has only the default `widget_test.dart` scaffold, also unmodified from its generated template.

For a system that will handle real health data and be evaluated in a formal procurement process, this is the single largest gap between "working demo" and "trustworthy system." Recommended build order:

1. **Model/serializer unit tests** first — cheapest to write, catch the kind of logic bug found in §3.1 and §3.2 directly.
2. **API integration tests** per app — one happy-path + one permission-denied test per endpoint at minimum; this alone would have caught the open-permission issues in §2.3.
3. **WebSocket consumer tests** for chat (Channels ships a test harness for exactly this).
4. **Flutter widget/provider tests** for the core flows (login, case submission, assignment task toggling).
5. Wire all of the above into the CI pipeline from §4.2 so coverage doesn't regress silently.

---

## 6. Observability & Code Quality (🟠/🟡)

### 6.1 Debug output instead of logging
`chat/consumers.py` and `chat/channelsmiddleware.py` use bare `print()` statements for connection/message/error events (including print-only exception handling — caught exceptions are printed, not logged or re-raised). In any real deployment these are invisible (stdout from an ASGI worker isn't monitored) and unsearchable.

**Fix:** Replace with Python's `logging` module, configured with a `LOGGING` dict in `settings.py` (currently absent entirely), and integrate an error-tracking service (Sentry has a mature Django + Channels integration) so exceptions are surfaced actively rather than silently swallowed.

### 6.2 Naming issues that are more than cosmetic
- The chat channel-layer group name is built as `f"presonal_thread_{thread.id}"` — the typo (`presonal` for `personal`) is baked into a string used as a protocol contract between the consumer and channel layer. It works today only because both sides of the code use the same misspelled constant; any future refactor that "fixes the typo" on one side without the other will silently break chat. Extract it into a single named constant/function (`personal_thread_group_name(thread_id)`) used by every caller, and fix the spelling once, in one place.
- Similar minor typos exist in log strings (`Disonnected`, `Recieved message`) — low risk since they're just print statements today, but worth cleaning up as part of the logging migration in §6.1.
- View naming is inconsistent (`AssgnmenCreateApiView`, `AssgnmentListApiView` — missing letters in "Assignment") — harmless functionally, but worth a rename pass for maintainability since new developers will `grep` for the correctly spelled word and miss these.

### 6.3 No CI/lint gate
Related to §4.2 — without a lint step, style drift and the kind of typo above accumulate freely. Add `flake8`/`black`/`isort` (Python) and `dart format`/`flutter analyze` (Dart) as required CI checks.

---

## 7. Mobile App Modernization (🟠 High, XL effort)

This is the most structurally significant improvement area on the mobile side, and worth calling out clearly: **the Flutter app predates Dart's null-safety migration.**

### 7.1 Pre-null-safety Dart / ancient SDK constraint
`pubspec.yaml` pins `sdk: ">=2.7.0 <3.0.0"`. Dart 2.7 (late 2019) is from before sound null safety existed (introduced in Dart 2.12, 2021) and is far behind the current Dart 3.x line. This constrains which Flutter SDK versions can even build the app, and locks out any dependency that has since dropped legacy support.

**Fix:** This needs a dedicated migration effort, not an incremental bump — plan it as its own workstream: upgrade the SDK constraint, run `dart migrate`, and expect to touch most files that handle nullable API responses (a lot of the manual `fromJson` model code in §"Models" of the Technical Documentation will need explicit null handling it doesn't have today).

### 7.2 Dependencies are multiple major versions behind — several deprecated outright
| Package | Pinned | Current state |
|---|---|---|
| `provider` | ^4.3.1 | Current major is 6.x |
| `dio` | ^3.0.10 | Current major is 5.x (breaking API changes in interceptors/options) |
| `google_maps_flutter` | ^1.0.2 | Current major is 2.x |
| `webview_flutter` | ^0.3.22+1 | Current major is 4.x (complete platform-view rewrite) |
| `image_picker` | ^0.6.7+4 | Current major is 1.x |
| `charts_flutter` | ^0.9.0 | **Discontinued by Google** — no longer maintained; the community fork `community_charts_flutter` is the closest replacement, but a modern app should consider `fl_chart` or `syncfusion_flutter_charts` instead |
| `jwt_decoder`, `fluttertoast`, `progress_dialog`, `flutter_spinkit`, `url_launcher`, `datetime_picker_formfield` | all old majors | Lower risk individually, but each needs re-validation post-SDK-upgrade |

**Fix:** Sequence this as: SDK/null-safety migration first (§7.1), then dependency bumps one at a time (starting with the discontinued `charts_flutter`, since it has no upstream fixes available at all), verifying each screen that depends on the package before moving to the next.

### 7.3 WebView-dependent features should become native
Two core features are currently implemented as server-rendered HTML pages loaded inside a `WebView`, rather than native Flutter:
- **Specialist chat** loads `$baseUrl/chat/{userId}/{specialistId}/{token}/` in a WebView — meaning the "real-time chat" feature depends on the API server also being a working HTML-rendering server, and gets none of Flutter's native UI consistency, offline handling, or push-notification hooks.
- **Donations** inject Stripe Checkout JS into a WebView and scrape redirect URLs to detect success/cancel — fragile compared to Stripe's native mobile SDK (`flutter_stripe`), and doubles as a maintenance burden alongside the disconnected-payment bug in §3.2.

**Fix:** Once the WebSocket contract is stable (post the `personal_thread` naming fix in §6.2), build a native chat screen using the existing `chat/api/` message history endpoint plus a raw WebSocket client package. For payments, migrate to `flutter_stripe`'s native Payment Sheet, which also resolves the webhook/reconciliation problem in §3.2 more cleanly since the SDK returns a definitive success/failure result to the client.

### 7.4 No environment/flavor configuration
`shared/const.dart` hardcodes a single production base URL (with a commented-out local IP for development) — there's no build-flavor setup (dev/staging/prod) of the kind Flutter supports natively (`--dart-define`, flavors). Every developer switching between local and deployed backend has to hand-edit a source file and remember not to commit it.

**Fix:** Introduce `--dart-define`-based environment configuration (or a flavor setup) so the API base URL is a build-time parameter, not a hand-edited constant.

---

## 8. Feature-Level Improvements (🟠/🟡)

### 8.1 Push notifications (currently absent entirely)
No `firebase_messaging` or equivalent package exists anywhere in `pubspec.yaml`. Authorities and staff currently only find out about new/assigned cases by opening the app — for a system whose core value proposition is fast response coordination, this is a meaningful gap.

**Fix:** Integrate Firebase Cloud Messaging (or a Django-side equivalent like `django-push-notifications`) so case-approval, assignment, and task-update events trigger a push notification to the relevant role.

### 8.2 No offline tolerance
Case submission requires an active connection end-to-end (photo upload → detection check → case creation) in one synchronous flow; there's no local queuing if a citizen is in a low-connectivity area (a very plausible condition for the exact locations this system targets — dense, under-served urban areas).

**Fix:** Queue submissions locally (e.g. via `sqflite` or `hive`) when offline, and sync automatically on reconnect.

### 8.3 Warned areas are stored but not actively used for alerting
`WarnedArea` records (lat/lng tied to a confirmed patient) are stored and rendered on the map, but there's no proximity logic anywhere in the codebase that actually **alerts** a user whose reported case (or current location) falls near a warned area — the "public warning" part of the value proposition is currently a passive map layer, not an active alert.

**Fix:** Add a server-side or client-side proximity check (e.g. Haversine distance against active `WarnedArea` rows) that triggers a notification or in-app banner when a user is near a known-risk zone — this is a natural extension of the push-notification work in §8.1.

### 8.4 Search is present in the UI but not always functional
The forum blog list screen has a search UI element, but per the mobile research, it's currently a stub rather than wired to the backend's `SearchFilter` (which does exist on `BlogListAPIView`). Verify and complete this wiring — the backend capability already exists, so this is a client-side gap only.

---

## 9. Data Model Improvements (🟡/🟢)

### 9.1 Roles as boolean flags rather than a normalized model
The `User` model encodes role via five independent booleans (`is_authority`, `is_specialist`, `is_staff`, `is_general_user`, `is_superuser`) rather than a single role field or Django's `Group`/`Permission` system. This works at the current scale but has two real costs: it allows logically invalid combinations (nothing stops a user being both `is_general_user` and `is_authority` simultaneously), and every new role requires a new boolean column plus updates to every permission check that enumerates them.

**Fix:** Introduce a proper `Role` enum/model (or lean on Django's built-in `Group` + custom permissions) with a single source of truth for "what can this user do," and migrate the existing booleans to it incrementally (they can remain as computed properties during the transition to avoid a breaking API change).

### 9.2 Geo fields are plain decimals — no spatial index, no proximity queries
`lat`/`lng` fields across `RaisedCase` and `WarnedArea` use `DecimalField(max_digits=22, decimal_places=16)` — vastly more precision than GPS hardware provides (6–7 decimal places is already sub-meter accuracy) — with **no database index** of any kind on either field, despite both being the primary filter/sort criteria for map-rendering queries. More importantly, plain lat/lng columns make it impossible to efficiently answer the question this system's core value proposition actually depends on: *"which cases/citizens are near this warned area?"* (see §8.3 — that feature is currently unimplemented partly because of this).

**Fix:** This should be done as part of the SQLite → PostgreSQL migration (§4.1) rather than as a separate pass: adopt **PostGIS + GeoDjango** and store location as a `PointField` with a GiST spatial index, rather than reducing precision on a plain decimal pair as a stopgap. The full schema change, indexing strategy, and example proximity queries are specified in [Database Schema — §5](06-database-schema.md#5-geospatial-design-postgis).

### 9.3 Donation records have no link to a real user
`Donation.donated_by` is a free-text `CharField`, not a foreign key to `User` — meaning donations can't be reliably attributed, deduplicated, or connected to a donor's account for receipts/tax purposes.

**Fix:** Add an optional FK to `User` (nullable, for genuinely anonymous donations) alongside the free-text display name.

### 9.4 No soft-delete / audit trail for sensitive records
`RaisedCase`, `PatientInfo`, and `Assignment` all support hard `DELETE`, with no audit log of who deleted what or when — a real concern for a system whose data (confirmed patient records, case-resolution history) may need to support after-the-fact program review or, in a government context, formal audit.

**Fix:** Add a soft-delete flag (`is_deleted` + a manager that filters it out by default) or a lightweight audit log (Django's `contrib.admin.LogEntry` is already available since `django.contrib.admin` is installed, but nothing currently writes to it from the API layer, only from Django Admin actions).

---

## 10. API & Developer Experience (🟡)

### 10.1 No API documentation
There's no OpenAPI/Swagger schema, no Postman collection, and no docstrings on most views — the only "documentation" of the API surface is the endpoint list in the READMEs and this documentation set. Any external integrator (or a new developer) has to read view source to understand request/response shapes.

**Fix:** Add `drf-spectacular` (or `drf-yasg`) to auto-generate an OpenAPI schema and a browsable Swagger UI from the existing DRF views/serializers — this is largely "free" documentation given the codebase is already fully DRF-based.

### 10.2 Manual, undocumented local setup
The current setup process (per the root README) is five manual shell commands with no automation — fine for a solo capstone project, awkward for onboarding a team. Combined with the missing `.env.example` (§2.1) and missing Docker setup (§4.2), a new developer currently has no fast path to a working local environment.

**Fix:** Once §2.1 and §4.2 land, a `make setup` / `docker-compose up` should be the entire onboarding story.

---

## 11. Data Governance & Compliance (🔴 for a government context)

`PatientInfo` stores real health-status data (`identified_positive`, `is_still_positive`) tied to a name and date of birth, with associated location history (`WarnedArea`). This is sensitive personal health data by any reasonable standard, and currently:

- Has no documented retention policy (how long is a patient record kept after resolution?).
- Has no consent/disclosure model (does the patient know they're in this system, and who can see their movement history?).
- Has the weakest access control of any endpoint in the system today (§2.3).

**Fix:** Before any pilot involving real patient data, this needs an explicit data governance review — likely involving whoever owns health-data compliance on the government side — covering retention, access logging (§9.4), and disclosure/consent. This is as much a policy deliverable as a technical one, but the technical prerequisites (access control, audit logging) are listed above and should be treated as blocking, not optional.

---

## 12. Suggested Phasing

This is a lot of ground — here's a reasonable order of operations, building on the Management Briefing's recommendation of "roughly one focused sprint" for baseline hardening:

| Phase | Focus | Key items |
|---|---|---|
| **Phase 0** (days) | Stop the bleeding | Rotate secrets (§2.1), fix `DEBUG`/`ALLOWED_HOSTS`/CORS (§2.2) |
| **Phase 1** (1 sprint) | Production hardening | Environment config, PostgreSQL migration (§4.1), permission classes (§2.3), Redis channel layer (§4.3), basic CI (§4.2/§6.3) |
| **Phase 2** (1–2 sprints) | Correctness & trust | Fix known logic bugs (§3), add test coverage for critical paths (§5), logging/error tracking (§6.1), API docs (§10.1) |
| **Phase 3** (multi-sprint) | Mobile modernization | Dart null-safety migration (§7.1), dependency upgrades (§7.2), replace deprecated chart package |
| **Phase 4** (ongoing) | Feature depth | Push notifications (§8.1), proximity alerting (§8.3), offline support (§8.2), native chat/payments (§7.3) |
| **Phase 5** (before scale) | Governance & scale | Data governance policy (§11), audit logging (§9.4), containerized multi-instance deployment |

Phases 0–1 are the minimum bar for a credible government pilot; Phases 2–5 are what turns this from "a pilot that worked" into a system a health authority can depend on and defend under audit.
