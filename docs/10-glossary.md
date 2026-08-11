# B-DOPS — Glossary

**Bangladesh Dengue Outbreak Prevention Surveillance System**

*Domain and technical terms used across this documentation set, in one place so no other document has to re-explain them.*

---

## Domain Terms

| Term | Meaning |
|---|---|
| **Raised Case** | A citizen-submitted report of a suspected mosquito breeding site — a photo plus a map location. Model: `RaisedCase`. |
| **Detected Image** | The output of the automated larva check on a submitted photo — the original or annotated (boxed) image, stored separately from the case itself. Model: `DetectedImage`. |
| **Approval** | An Authority's decision to publish a raised case to the public outbreak map (`is_approved=True`). Independent of whether the case has been *solved*. |
| **Solved** | A raised case whose underlying issue has been physically addressed (`is_solved=True`) — independent of whether it was ever *approved*. |
| **Assignment** | The routing of an approved case to a specific Staff member for field action. Model: `Assignment`. |
| **Task** | A single checklist item within an assignment (e.g. "site treated"). Model: `Task`. |
| **Patient (PatientInfo)** | A confirmed dengue-positive individual tracked by health authorities — distinct from a citizen who merely reports a case. |
| **Warned Area** | A geo-location tied to a confirmed patient (e.g. a place they visited while infectious), rendered as a public risk layer on the map. Model: `WarnedArea`. |
| **Authority** | The health-program administrator role (`is_authority=True`) — approves cases, creates assignments, moderates the forum. |
| **Staff** | The field-response role (`is_staff=True`) — receives assignments, completes tasks. |
| **Specialist** | The medical-consultation role (`is_specialist=True`) — responds to citizen chat requests. |
| **General User** | The default citizen role (`is_general_user=True`) granted on self-registration. |
| **Thread** | A chat room between users; `thread_type` is `personal` (1:1) or `group`. |
| **Personal Thread** | A `Thread` between exactly two users — the type used for specialist consultation. Note the group-name typo `presonal_thread_<id>` baked into the channel-layer code (see [Backend API Reference §7](05-backend-api-reference.md#7-chat--chat--websocket)). |

---

## Technical Terms

| Term | Meaning |
|---|---|
| **DRF** | Django REST Framework — the library used to build B-DOPS's JSON API on top of Django. |
| **ASGI** | Asynchronous Server Gateway Interface — the Python standard that lets Django serve both regular HTTP (via DRF) and WebSockets (via Channels) from one application. |
| **Django Channels** | The library that adds WebSocket/ASGI support to Django; powers the real-time chat feature. |
| **Channel Layer** | The message-passing backend Channels uses to broadcast events between WebSocket connections (e.g. a new chat message to everyone in a room). Currently in-memory (single-process only); Redis-backed in the target architecture. |
| **JWT (JSON Web Token)** | The token format used for API authentication — an access token (short-lived) and a refresh token (longer-lived), issued at login and carried on subsequent requests. |
| **Haar Cascade** | A classical (pre-deep-learning) computer-vision technique for detecting object shapes in an image via a cascade of simple feature classifiers; used here (via OpenCV) as the larva-detection heuristic. Not a trained neural network. |
| **PostGIS** | A spatial-data extension for PostgreSQL, adding geographic types (points, polygons) and indexed distance/containment queries. The target replacement for B-DOPS's plain lat/lng decimal columns — see [Database Schema §5](06-database-schema.md#5-geospatial-design-postgis). |
| **GeoDjango** | Django's built-in ORM layer for PostGIS (`django.contrib.gis`) — lets Django models use spatial fields (`PointField`) and spatial querysets without writing raw SQL. |
| **GiST Index** | The index type PostgreSQL uses for spatial data — makes "find everything within N meters" queries fast instead of a full table scan. |
| **SRID 4326** | The standard numeric identifier for the WGS-84 coordinate system — the same one GPS hardware and Google Maps already use, so no coordinate conversion is needed between the mobile app and a PostGIS column. |
| **Haversine Distance** | The formula for calculating distance between two lat/lng points on a sphere — what the system would compute in application code today, absent a spatial database, to answer any "how far apart" question. |
| **DRF Pagination Envelope** | The standard response shape DRF list endpoints return: `{"count", "next", "previous", "results"}`. Mirrored on the mobile side by the `pagination.dart` model. |
| **Provider (Flutter)** | The state-management package used throughout the mobile app, built on `ChangeNotifier` — not to be confused with the "Authority/Staff/Specialist" role concept above, which is unrelated. |
| **Null Safety** | A Dart language feature (default since Dart 2.12) that makes nullable vs. non-nullable types a compile-time distinction. The B-DOPS mobile app predates this (`sdk: ">=2.7.0 <3.0.0"`), which is why so many modernization items in [Known Issues](09-known-issues-and-technical-debt.md) and the [Mobile App Guide](07-mobile-app-guide.md) trace back to one root migration. |
| **Webhook (Stripe)** | A server-to-server callback Stripe sends when a payment event happens (e.g. `checkout.session.completed`) — the mechanism missing today that would let a completed payment reliably create a `Donation` record (see [Backend API Reference §6](05-backend-api-reference.md#6-donations--donation)). |
