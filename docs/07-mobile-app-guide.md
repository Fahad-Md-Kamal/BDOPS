# B-DOPS — Mobile App Guide

**Bangladesh Dengue Outbreak Prevention Surveillance System**

*The Flutter client's internal structure: state management, every provider and service, the model catalogue, navigation, and third-party integrations. Written for mobile developers.*

Related: [Feature Guide](03-feature-guide.md) (what each screen does) · [Architecture](04-architecture.md) · [Backend API Reference](05-backend-api-reference.md)

---

## 1. State Management

The app uses the **Provider** package (`provider: ^4.3.1`) with the `ChangeNotifier` pattern — no Bloc, Riverpod, or Redux. Seven providers are wired at the app root in `main.dart` via `MultiProvider`:

```mermaid
flowchart LR
    MultiProvider --> AuthProvider
    MultiProvider --> UserProvider
    MultiProvider --> ForumProvider
    MultiProvider --> AssignmentProvider
    MultiProvider --> DonationProvider
    MultiProvider --> CasesProvider
    MultiProvider --> PatientTrackerProvider
    AuthProvider -. "decodes user_id from JWT,\nfetches full profile" .-> UserProvider
```

Screens consume state via `Consumer<T>` or `Provider.of<T>(context)` / `context.read<T>()`. There is no dependency-injection framework beyond what `MultiProvider` gives natively.

---

## 2. Providers

| Provider | Backs | Responsibilities |
|---|---|---|
| `AuthProvider` | Login/session | Login, register, logout; JWT storage/refresh; decodes `user_id` from the JWT and triggers `UserProvider` to fetch the full profile |
| `UserProvider` | User list/detail | Fetch list/detail, update profile, local (optimistic) toggles for role flags — not persisted until an explicit "Update" action |
| `CasesProvider` | Case reporting | List/cluster/detail, image-check result, chart data, case state (`is_solved`/`is_approved`) toggling via a `CaseState` enum |
| `ForumProvider` | Forum | Blog list/detail, create/update/delete post, comment/reply create/delete |
| `PatientTrackerProvider` | Patient tracking | Patient list/detail, warned-area list/create, patient delete |
| `AssignmentProvider` | Assignments | Assignment list/detail/CRUD, nested task CRUD, task done-toggle |
| `DonationProvider` | Donations | Donation list, Stripe session creation, storing a completed donation |

---

## 3. Services (`services/`)

Thin `dio`-based HTTP wrappers, one per domain, each mapping fairly directly to the endpoints in the [Backend API Reference](05-backend-api-reference.md):

| Service | Talks to |
|---|---|
| `users_api_service.dart` | `/user/*` — register, login, refresh, detail, list (filterable by role), profile update (multipart, optional image) |
| `casesApiService.dart` | `/case/*` — list/detail, `check-image`, create, update (solved/approved), `chart-data` |
| `forum_api_service.dart` | `/forum/*` — blog CRUD, comment create/delete |
| `patientTrackingService.dart` | `/patient/*` — patient CRUD, warned-area create/list |
| `assignment_api_services.dart` | `/assignment/*` — assignment CRUD, nested task CRUD |
| `payment_api_service.dart` | `/donation/*` — Stripe session creation, donation list/store |

There's no shared base HTTP client class doing consistent header injection — most methods build the `Authorization: Bearer <token>` header inline per call rather than through a `dio` interceptor, which is worth consolidating (a single auth interceptor would also make the eventual token-refresh-on-401 flow easier to centralize).

---

## 4. Models (`models/`)

Plain Dart classes with **hand-written** `fromJson`/`toJson` (no `json_serializable`/code generation):

`user.dart` · `authData.dart` (AuthTokens, AuthError) · `CasesModels.dart` (CaseDetail, DetectedImage) · `assignment.dart` · `task.dart` · `blog_data.dart` (BlogPost) · `comments.dart` (CommentModel, Reply) · `donation.dart` · `patientTracking.dart` (PatientInfo, WarnedAreas) · `pagination.dart` (mirrors DRF's `count`/`next`/`previous`/`results` envelope) · `chartData.dart` (label/count pair)

Because the app predates Dart's null-safety migration (see §7), none of these classes have compiler-enforced null handling on API responses — a missing/null field from the backend is a runtime risk today, not a compile-time one.

---

## 5. Navigation

A static named-route table in `main.dart` (`MaterialApp.routes`), not `onGenerateRoute` or a router package (no `go_router`/`auto_route`). The initial route is the splash screen. Most screens receive data by having the caller pre-load a provider before navigating, rather than passing arguments; one screen (`UserDetailView`) uses a dedicated `ScreenArguments` class (`shared/ScreenArguments.dart`) passed via `Navigator.pushNamed(..., arguments:)`.

A single shared `AppSideNav` drawer (`shared/sidenav.dart`) is the app's primary navigation surface, with menu items conditionally rendered based on the logged-in user's role flags (`isAuthority`, `isStaff`, `isSpecialist`, `isGeneralUser`) — this is the mobile-side mirror of the [Feature Map by Role](03-feature-guide.md#9-feature-map-by-role).

---

## 6. Screens (`views/`)

See the [Feature Guide](03-feature-guide.md) for what each screen actually does from a user's perspective. For quick reference, the ~25 screens by directory:

```
views/
├── authentication/   login.dart, registration.dart, profile.dart
├── casesApp/         cluster_view.dart, casesList.dart, caseSubmitForm.dart,
│                     caseDetail.dart, casesChart.dart
├── chat/             specialist_list.dart, specialist_chat.dart
├── donation/         donation_session_form.dart, donation_webform.dart, donation_list.dart
├── forumApp/         blogs_list.dart, blog_detail.dart, blog_detail_header.dart,
│                     blog_form.dart, blog_update_form.dart, comments_represent_view.dart
├── patientTracker/   patinet_list.dart, patient_detail.dart, patinent_form.dart
├── userAssignments/  assignments_list.dart, assignment_detail.dart,
│                     assignment_creation_form.dart, task_form.dart
└── users/            staff_list.dart, user_detail.dart
```
*(File names above are copied as they appear in the repository, including existing typos such as `patinet_list.dart`/`patinent_form.dart` — flagging this here rather than silently "fixing" it in documentation, since a rename should happen as a deliberate refactor, not a doc discrepancy.)*

---

## 7. Third-Party Integrations

| Integration | Package | Used for |
|---|---|---|
| Maps | `google_maps_flutter` | Case + warned-area markers/clustering on the outbreak map; pin-drop on case submission and patient registration |
| Camera/gallery | `image_picker` | Case photos, profile photos, blog post images |
| Charts | `charts_flutter` | Monthly case-trend bar chart — **package is discontinued by Google**, see §7 below |
| In-app web content | `webview_flutter` | Specialist chat UI and Stripe Checkout are both server-rendered pages loaded in a WebView, not native implementations |
| Report export | `url_launcher` | Opens `$baseUrl/report/` to download the PDF case report |
| JWT handling | `jwt_decoder` | Client-side decode of the access token (to read `user_id`, expiry) |
| Local storage | `shared_preferences` | Persists JWT access/refresh tokens on-device |
| UX polish | `fluttertoast`, `progress_dialog`, `flutter_spinkit`, `font_awesome_flutter` | Toasts, loading dialogs/spinners, icons |

**Not present:** any push-notification package (e.g. `firebase_messaging`) — see [Known Issues §8.1](09-known-issues-and-technical-debt.md#81-push-notifications-currently-absent-entirely).

---

## 8. Toolchain Status (Read Before Adding New Packages)

`pubspec.yaml` pins `sdk: ">=2.7.0 <3.0.0"` — Dart 2.7 predates **sound null safety** (introduced in 2.12) and is multiple major SDK releases behind current Flutter. Practically, this means:

- Many current-generation packages (anything requiring Dart ≥2.12) **cannot** be added to this project as-is.
- `charts_flutter` (^0.9.0) has been discontinued by Google outright — there is no newer version to bump to; a replacement package (`fl_chart`, `syncfusion_flutter_charts`, or the community fork `community_charts_flutter`) requires the null-safety migration to happen first, since all realistic replacements are null-safe-only.
- `dio` (^3.0.10), `google_maps_flutter` (^1.0.2), and `webview_flutter` (^0.3.22+1) are all 2+ major versions behind current, with breaking API changes at every major bump.

The practical implication for any new mobile work: **treat the null-safety/SDK migration as a prerequisite**, not a parallel task, for anything that needs a modern package. See [Known Issues §7](09-known-issues-and-technical-debt.md#7-mobile-app-modernization-🟠-high-xl-effort) for the full modernization plan and suggested sequencing.

---

## 9. Environment Configuration

`shared/const.dart` hardcodes a single production `baseUrl` (with a commented-out local-IP line for development) — there is no Flutter build-flavor or `--dart-define` setup, so switching between a local backend and the deployed one today means hand-editing a source file. See [Deployment & Setup §4](08-deployment-and-setup.md#4-mobile-build-configuration) for the recommended fix.
