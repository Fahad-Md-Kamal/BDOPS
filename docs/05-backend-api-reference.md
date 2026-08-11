# B-DOPS — Backend API Reference

**Bangladesh Dengue Outbreak Prevention Surveillance System**

*Every Django REST Framework endpoint, grouped by feature app, with the request/response shape and the business logic behind each. Written for backend developers, mobile developers integrating against the API, and technical reviewers.*

Related: [Architecture](04-architecture.md) · [Database Schema](06-database-schema.md) · [Known Issues & Technical Debt](09-known-issues-and-technical-debt.md)

---

## Conventions Used Throughout

- All endpoints return JSON via Django REST Framework.
- List endpoints use `LimitOffsetPagination` (page size 10) and return the standard DRF envelope: `{"count", "next", "previous", "results"}`.
- **Authentication**: JWT bearer token (`djangorestframework-simplejwt`), JWT-in-cookie (`dj-rest-auth`), HTTP Basic, and Session auth are *all* enabled simultaneously at the project level (`REST_FRAMEWORK['DEFAULT_AUTHENTICATION_CLASSES']` in `config/settings.py`) — a client can use whichever is convenient, but this also means the API surface accepts more auth methods than a typical mobile-only API needs.
- **Authorization**: `DEFAULT_PERMISSION_CLASSES` is commented out in `settings.py`, so any view without an explicit `permission_classes` falls back to DRF's open default (`AllowAny`). Each section below states explicitly whether the endpoint sets its own permission class or relies on this default — the latter is flagged, since several of those are unintentional gaps tracked in [Known Issues §2.3](09-known-issues-and-technical-debt.md#23-authorization-gaps--several-endpoints-rely-on-drfs-open-default).

---

## 1. Identity — `/user/`

| Endpoint | Method | View | Permission | Behavior |
|---|---|---|---|---|
| `/user/join/` | POST | `UserRegisterApiView` | *default (open)* — intentional, this is registration | Creates a user via `UserCreateSerializer`; validates `nid` (≥13 chars) and password (≥6 chars); forces `is_general_user=True` |
| `/user/login/` | POST | `TokenObtainPairView` (SimpleJWT) | *default (open)* — intentional | Issues a JWT access + refresh pair from email/password |
| `/user/token/refresh/` | POST | `TokenRefreshView` | *default (open)* — intentional | Exchanges a valid refresh token for a new access token |
| `/user/list/` | GET | `UserListAPIView` | `IsAuthenticated` | Lists/searches users; filterable by `is_staff`, `is_authority`, `is_general_user`, `is_specialist`; search on `email`/`nid` |
| `/user/<pk>/` | GET/PUT/PATCH/DELETE | `UserDetailAPIView` | *default (open)* | Serializer switches on `request.user.is_staff`: staff get `UserAdminDetailSerializers` (full fields, including role flags — this is how role assignment happens, see [Feature Guide §8](03-feature-guide.md#8-user--staff-administration)); non-staff get `UserDetailSerializer` (self-service, role fields read-only) |

**Business logic:** the custom `User` model uses `email` as `USERNAME_FIELD` and `nid` (National ID) as a required, unique field — the system's identity model is anchored to a real-world government ID, not just an email/username pair. Password reset is **not implemented** — `dj-rest-auth`'s reset URLs are commented out in `userApp/urls.py` with a TODO; today, a locked-out user needs an administrator to intervene via Django Admin directly.

---

## 2. Cases — `/case/`

| Endpoint | Method | View | Permission | Behavior |
|---|---|---|---|---|
| `/case/` | GET/POST | `CaseCreateListApiView` | *default (open)* — flagged in Known Issues | List/create; filters on `is_solved`/`is_approved`, search on `id`; `perform_create` sets `user=request.user` |
| `/case/<pk>/` | GET/PUT/PATCH/DELETE | `CaseDetailApiView` | *default (open)* | View/approve/resolve/remove a case; `perform_update` re-sets `user` |
| `/case/check-image/` | POST | `ImageCheckApiView` | *default (open)* | Runs the OpenCV larva-detection check — see below |
| `/case/chart-data/` | GET | `CasesChartData` | *default (open)* | Aggregates case counts by month (`"%B %y"`), no date-range bound |
| `/case/report/` | GET | `generate_report` (plain Django view, not DRF) | *default (open)* | Renders `casesApp/templates/casesApp/cases_report.html` for all `is_approved=True` cases, converts to PDF via `pdfkit`, returns as a downloadable attachment |

**Business logic — larva detection:** `ImageCheckerSerializer.create()` loads a pre-trained Haar-cascade classifier from `casesApp/cascade/cascade.xml` via OpenCV, converts the submitted image to greyscale, and runs `cv2.CascadeClassifier.detectMultiScale(img_grey, 1.01, 7)`. Any detected regions are boxed in red on the image, which is then stored as a `DetectedImage`; if nothing is detected, the original image is stored unmodified. This is a classical computer-vision heuristic (not a trained deep-learning model), and should be understood — including in any government evaluation — as a **triage aid that reduces obviously-empty submissions**, not a certified diagnostic detector. Its false-positive/negative rate has not been benchmarked in this codebase.

**Business logic — approval/resolution:** `RaisedCase.is_approved` and `is_solved` are independent booleans, not a single status enum — a case can be solved without being approved (e.g. resolved informally before authority review) or approved without being solved (published to the map, response still in progress). See [Database Schema §2](06-database-schema.md#2-entity-catalogue) for the full field list.

---

## 3. Patient Tracking — `/patient/`

| Endpoint | Method | View | Permission | Behavior |
|---|---|---|---|---|
| `/patient/create/` | POST | `PatientInfoCreateApiView` | *default (open)* — flagged, see below | `stored_by=request.user` |
| `/patient/list/` | GET | `PatientInfoListApiView` | *default (open)* | List patients |
| `/patient/detail/<pk>/` | GET/PUT/PATCH/DELETE | `PatientInfoRetrieveApiView` | *default (open)* | Nests `warned_areas` (read-only) |
| `/patient/warned-area/create/` | GET/POST | `WarnedAreaCreateView` | *default (open)* | Despite the name, also lists (it's a `ListCreateAPIView`) |
| `/patient/warned-area/list/` | GET | `WarnedAreaListView` | *default (open)* | List all warned areas |
| `/patient/warned-area/detail/<pk>/` | GET/PUT/PATCH/DELETE | `WarnedAreaRetrieveView` | *default (open)* | View/update/remove a warned area |

**Important:** this is the app with the most sensitive data (real health status tied to a name and date of birth) and, currently, the weakest access control — none of its views set `permission_classes`, and there is a `# TODO: Only Staff users can input this data.` comment directly in `patientTracking/views.py` acknowledging the gap. See [Known Issues §2.3](09-known-issues-and-technical-debt.md#23-authorization-gaps--several-endpoints-rely-on-drfs-open-default) and [§11 Data Governance](09-known-issues-and-technical-debt.md#11-data-governance--compliance-🔴-for-a-government-context) before any pilot handles real patient data.

**Business logic:** `WarnedArea` rows are stored purely as geolocation data tied to a patient; there is no proximity/radius calculation anywhere in this app today — the map simply renders every warned-area point. See [Database Schema §5](06-database-schema.md#5-geospatial-design-postgis) for the proposed fix.

---

## 4. Assignments & Tasks — `/assignment/`

| Endpoint | Method | View | Permission | Behavior |
|---|---|---|---|---|
| `/assignment/create/` | POST | `AssgnmenCreateApiView` | *default (open)* | `created_by=request.user` |
| `/assignment/list/` | GET | `AssgnmentListApiView` | *default (open)* | Staff (non-authority) see only `assign_to == request.user`; everyone else sees all |
| `/assignment/detail/<pk>/` | GET/PUT/PATCH/DELETE | `AssgnmentDetailApiView` | *default (open)* | Update includes nested task updates — see caveat below |
| `/assignment/task/create/` | GET/POST | `TaskCreateView` | *default (open)* | List/create tasks |
| `/assignment/task/<pk>/` | GET/PUT/PATCH/DELETE | `TaskDetailView` | *default (open)* | View/update/remove a task |

**Business logic:** `assign_to` is restricted at the serializer level to `User.objects.filter(is_staff=True, is_active=True)` — an assignment can only be routed to an active staff account, enforced server-side regardless of what the client sends.

**Known bug:** `AssignmentDetailSerializer.update()` pops the nested `assignment_tasks` array from the request and zip-updates existing `Task` rows **by list position, not by task ID**. If the client's array order doesn't exactly match the server's stored order, this silently applies an update to the wrong task. See [Known Issues §3.1](09-known-issues-and-technical-debt.md#31-task-updates-are-matched-by-list-position-not-by-id) for the fix.

---

## 5. Forum — `/forum/`

| Endpoint | Method | View | Permission | Behavior |
|---|---|---|---|---|
| `/forum/blog/list/` | GET | `BlogListAPIView` | `IsAuthenticatedOrReadOnly` | Staff see all posts (admin serializer, exposes `is_approved`); everyone else sees `is_approved=True` only |
| `/forum/blog/write/` | POST | `BlogCreateAPIView` | `IsAuthenticated` | `author=request.user` |
| `/forum/blog/<pk>/` | GET/PUT/PATCH/DELETE | `BlogRetrieveUpdateDestroyAPIView` | *default (open)* | Serializer switches on `is_staff` |
| `/forum/blog/comment/write/` | POST | `CommentCreateAPIView` | *default (open)* | `author=request.user`; accepts `parent_comment` for one level of reply nesting |
| `/forum/blog/comment/list/` | GET | `CommentListAPIView` | *default (open)* | **Not filtered by blog** — returns every comment across every post (see caveat below) |
| `/forum/blog/comment/detail/<pk>/` | GET/PUT/PATCH/DELETE | `CommentDetailAPIView` | *default (open)* | Includes nested `replies` |

**Business logic — moderation:** `BlogPost.is_approved` defaults to `False`. This is the entire moderation mechanism — there's no separate review-queue model, just a filtered read on the same table for non-staff users.

**Caveat:** `CommentListAPIView`'s queryset isn't scoped to a `blog` parameter, so calling it directly returns the entire comment table rather than one post's comments. It works today only because the mobile client fetches comments through the blog-detail nested serializer instead — see [Known Issues §3.4](09-known-issues-and-technical-debt.md#34-comment-list-endpoint-isnt-scoped-to-its-parent-post).

---

## 6. Donations — `/donation/`

| Endpoint | Method | View | Permission | Behavior |
|---|---|---|---|---|
| `/donation/` | POST | `DonationSessionView` | *default (open)* | Creates a Stripe Checkout session via `DonationSessionSerializer.get_client_session()` |
| `/donation/list-create/` | GET/POST | `DonationListApiView` | *default (open)* | Separate ledger list/create, independent of the Stripe flow |

**Business logic:** `DonationSessionSerializer.get_client_session()` calls `stripe.checkout.Session.create()` with a single USD line item priced from the submitted amount, product name "BDOPS," and **hardcoded** `success_url`/`cancel_url` pointing at placeholder domains (`https://success.com/...`, `https://cancel.com/`) rather than environment-configured real endpoints.

**Known data-integrity gap:** `DonationSessionSerializer.create()` returns `validated_data` rather than persisting a `Donation` row, and there is no Stripe webhook wired up. A completed payment today does **not** automatically produce a ledger entry — the only way a `Donation` row is created is through the entirely separate `/donation/list-create/` POST, meaning the payment processor and the payment ledger are disconnected. See [Known Issues §3.2](09-known-issues-and-technical-debt.md#32-stripe-checkout-sessions-never-reliably-become-donation-records).

---

## 7. Chat — `/chat/` + WebSocket

| Endpoint | Method | View | Permission | Behavior |
|---|---|---|---|---|
| `/chat/` | GET | `views.index` | none (plain Django view) | Lists all users — marked in-code as test-only/unused |
| `/chat/<my_id>/<room_user_id>/<token>/` | GET | `views.room` | none | Renders the server-side chat page loaded by the mobile app's WebView; 404s if either user doesn't exist |
| `/chat/api/` | GET | `MessageListView` (DRF) | *default (open)* | Message history, filterable by `thread` |
| `ws/chat/<user_id>/` | WebSocket | `ChatConsumer` | Custom (see below) | Real-time bidirectional messaging |

**Business logic — connection auth:** `TokenAuthMiddleware` (`chat/channelsmiddleware.py`) reads a `token` query parameter, validates it with `UntypedToken`, then manually decodes it (`jwt.decode(..., algorithms=["HS256"])`) and injects the raw user ID — **not** a `User` object — into `scope['user']`. An invalid/expired token causes the middleware to silently return `None` (the connection is dropped without a clear client-side error) rather than raising `DenyConnection`.

**Business logic — threads:** `ChatConsumer.connect()` resolves the two participants and calls `Thread.objects.get_or_create_personal_thread()` (`chat/managers.py`), which finds-or-creates a `thread_type='personal'` thread containing exactly those two users. The channel-layer group name is built as `f"presonal_thread_{thread.id}"` — **note the typo is load-bearing**: both the consumer and any future code touching this group name must reproduce the exact same misspelling, or messages silently stop being delivered to that group. See [Known Issues §6.1](09-known-issues-and-technical-debt.md#61-naming-issues-that-are-more-than-cosmetic).

**Message flow:** `receive()` handles two commands — `fetch_messages` (returns the thread's full history) and a default send (persists via `Message.objects.create` then broadcasts to the group, which every connected participant's consumer relays to their client as a `new_message` event).
