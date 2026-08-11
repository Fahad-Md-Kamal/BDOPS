# B-DOPS — Database Schema

**Bangladesh Dengue Outbreak Prevention Surveillance System**

*Every table, an entity-relationship diagram, and the geospatial design for the system's location data. Written for backend developers and anyone planning the SQLite → PostgreSQL migration.*

Related: [Architecture](04-architecture.md) · [Backend API Reference](05-backend-api-reference.md) · [Known Issues & Technical Debt](09-known-issues-and-technical-debt.md)

---

## 1. Entity-Relationship Diagram

```mermaid
erDiagram
    User ||--o{ RaisedCase : "raises / approves"
    User ||--o{ DetectedImage : "checks"
    User ||--o{ Assignment : "assign_to / created_by"
    User ||--o{ PatientInfo : "stored_by"
    User ||--o{ BlogPost : "authors"
    User ||--o{ Comment : "authors"
    User }o--o{ Thread : "participates in"
    User ||--o{ Message : "sends"

    DetectedImage ||--o| RaisedCase : "feeds into"
    RaisedCase ||--o{ Assignment : "issue_case"
    Assignment ||--o{ Task : "assignment_tasks"
    PatientInfo ||--o{ WarnedArea : "warned_areas"
    BlogPost ||--o{ Comment : "blog_comment"
    Comment ||--o{ Comment : "parent_comment / replies"
    Thread ||--o{ Message : "thread"

    User {
        int id PK
        string email UK
        string nid UK
        string username
        date date_of_birth
        string first_name
        string last_name
        image image
        bool is_active
        bool is_superuser
        bool is_staff
        bool is_authority
        bool is_specialist
        bool is_general_user
        datetime timestamp
    }
    DetectedImage {
        int id PK
        int user_id FK
        image image
        datetime timestamp
    }
    RaisedCase {
        int id PK
        int user_id FK
        int detected_image_id FK
        int updated_by_id FK
        decimal lat
        decimal lng
        bool is_solved
        bool is_approved
        datetime timestamp
    }
    Assignment {
        int id PK
        int issue_case_id FK
        int assign_to_id FK
        int created_by_id FK
        datetime timestamp
    }
    Task {
        int id PK
        int assignment_id FK
        string task_name
        bool is_done
        datetime timestamp
    }
    PatientInfo {
        int id PK
        string name
        date date_of_birth
        bool identified_positive
        bool is_still_positive
        int stored_by_id FK
        datetime timestamp
    }
    WarnedArea {
        int id PK
        int patient_id FK
        decimal lat
        decimal lng
        datetime timestamp
    }
    BlogPost {
        int id PK
        int author_id FK
        string title
        text content
        image content_image
        bool is_approved
        datetime timestamp
    }
    Comment {
        int id PK
        int author_id FK
        int blog_id FK
        int parent_comment_id FK
        text content
        datetime timestamp
    }
    Thread {
        int id PK
        string name
        string thread_type
        datetime timestamp
    }
    Message {
        int id PK
        int thread_id FK
        int sender_id FK
        text message
        datetime timestamp
    }
    Donation {
        int id PK
        string donated_by
        int amount
        datetime timestamp
    }
```

*(`Donation` has no foreign keys into the rest of the schema — see §2 and [Known Issues §9.3](09-known-issues-and-technical-debt.md#93-donation-records-have-no-link-to-a-real-user).)*

This matches `diagrams/ERD/ERD.png` and `diagrams/Class Diagram/` in the repository, rendered here as text so it stays diffable and reviewable in pull requests.

---

## 2. Entity Catalogue

| Entity | App | Purpose | Notable fields |
|---|---|---|---|
| **User** | `userApp` | Central identity; custom model (`AbstractBaseUser` + `PermissionsMixin`), not Django's default | `email` (USERNAME_FIELD), `nid` (unique National ID, required), five boolean role flags |
| **DetectedImage** | `casesApp` | The output of the larva-detection check on an uploaded photo | `image` (auto-thumbnailed to 600×450 on save) |
| **RaisedCase** | `casesApp` | A citizen-submitted breeding-site report | `lat`/`lng` (`DecimalField(22,16)` — see §5), `is_solved`, `is_approved` as independent flags |
| **Assignment** | `userAssignments` | Routes an approved case to a staff member | `assign_to` restricted at serializer level to active staff |
| **Task** | `userAssignments` | A checklist item within an assignment | `is_done` boolean |
| **PatientInfo** | `patientTracking` | A confirmed dengue patient record | `identified_positive`, `is_still_positive` — real health status data |
| **WarnedArea** | `patientTracking` | A location tied to a patient, for public risk mapping | `lat`/`lng`, same precision/indexing issue as `RaisedCase` |
| **BlogPost** | `forumApp` | A community forum post | `is_approved` defaults `False` — the entire moderation mechanism |
| **Comment** | `forumApp`/`commentApp` | A comment or reply on a post | `parent_comment` self-FK, nullable — one level of reply threading |
| **Thread** | `chat` | A chat room between users | `thread_type` (`personal`/`group`), `users` M2M |
| **Message** | `chat` | A single chat message | `thread`, `sender` |
| **Donation** | `donation_app` | A donation ledger entry | `donated_by` is free text, **not** an FK to `User` |

All models inherit a shared abstract base (`config/abstract_model.py::BaseAbstractModel`) contributing `timestamp` (auto_now_add) and `updated` (auto_now), plus `posted_on`/`updated_on` formatted-date properties. Default ordering across the schema is `-timestamp` (newest first).

---

## 3. Role Model

Rather than a normalized roles/permissions table, role is five independent booleans on `User`: `is_authority`, `is_specialist`, `is_staff`, `is_general_user`, `is_superuser`. This is simple and fast to query but allows logically invalid combinations (nothing prevents a user being both `is_general_user` and `is_authority`), and doesn't compose with Django's built-in `Group`/`Permission` system even though that system is already installed (`django.contrib.auth` is in `INSTALLED_APPS`). See [Known Issues §9.1](09-known-issues-and-technical-debt.md#91-roles-as-boolean-flags-rather-than-a-normalized-model) for the proposed normalization path.

---

## 4. Indexing — Current State

Beyond primary keys and the unique constraints on `User.email`/`User.nid`, **no explicit indexes exist** on any foreign key lookup pattern or on the `lat`/`lng` fields that back every map query. Django auto-indexes `ForeignKey` columns by default, so FK joins are covered — but the fields actually used to filter/sort in the highest-traffic queries (`RaisedCase.is_approved`, `RaisedCase.is_solved`, and both apps' `lat`/`lng` pairs) have no index at all today. This is inexpensive to fix immediately (`db_index=True` + a migration) independent of any larger geospatial migration.

---

## 5. Geospatial Design (PostGIS)

This is the most consequential schema change on the roadmap, so it gets its own section rather than a single bullet point.

### 5.1 Why plain lat/lng isn't enough

`RaisedCase` and `WarnedArea` both store location as two independent `DecimalField(max_digits=22, decimal_places=16)` columns. This works for *displaying* a point on a map, but it cannot efficiently answer the two queries the product actually needs:

- *"Which raised cases fall within 500m of this warned area?"* — the mechanism behind the currently-unimplemented proximity-alert feature ([Known Issues §8.3](09-known-issues-and-technical-debt.md#83-warned-areas-are-stored-but-not-actively-used-for-alerting)).
- *"Which cases are visible in the map's current viewport?"* — today the mobile client loads all approved cases and clusters them client-side; at national scale this doesn't hold up.

Both require **distance/containment math to run inside the database**, which a `DecimalField` pair cannot do without pulling every row into application code and computing Haversine distance in a loop — correct at small scale, but neither indexable nor scalable.

### 5.2 Target design

Adopt **PostGIS** (the spatial extension for PostgreSQL) together with **GeoDjango** (Django's built-in ORM integration for it, `django.contrib.gis`) as part of the SQLite → PostgreSQL migration already planned in [Known Issues §4.1](09-known-issues-and-technical-debt.md#41-database-sqlite-in-the-checked-in-configuration-🔴) — doing both migrations together avoids touching this data twice.

```python
# casesApp/models.py — target state
from django.contrib.gis.db import models as gis_models

class RaisedCase(BaseAbstractModel):
    location = gis_models.PointField(geography=True, srid=4326)
    is_solved = models.BooleanField(default=False)
    is_approved = models.BooleanField(default=False)
    # ...
```

- `geography=True` tells PostGIS to do calculations in meters over the Earth's actual curvature, rather than treating lat/lng as flat Cartesian coordinates — important given how far Bangladesh's populated area extends across longitude.
- `srid=4326` is the standard WGS-84 coordinate system that GPS hardware (and Google Maps) already outputs — no conversion needed on the mobile side.
- A `GiST` index is created automatically on a `PointField`, giving `ST_DWithin` (radius) and bounding-box queries genuine index support instead of a full table scan.

### 5.3 Keeping the mobile API contract stable

The Flutter app currently expects `lat`/`lng` as two separate JSON fields (see [Mobile App Guide](07-mobile-app-guide.md)). Changing the underlying column doesn't have to break that contract — expose the same shape from the serializer:

```python
class RaisedCaseSerializer(serializers.ModelSerializer):
    lat = serializers.FloatField(source='location.y')
    lng = serializers.FloatField(source='location.x')

    def create(self, validated_data):
        lat = validated_data.pop('location', {}).get('y')
        lng = validated_data.pop('location', {}).get('x')
        validated_data['location'] = Point(lng, lat, srid=4326)
        return super().create(validated_data)
```

This means the migration is additive from the mobile client's point of view — no app release is required in lockstep with the backend change.

### 5.4 Example proximity query this unlocks

```python
from django.contrib.gis.geos import Point
from django.contrib.gis.measure import D

nearby_cases = RaisedCase.objects.filter(
    location__distance_lte=(warned_area.location, D(m=500)),
    is_approved=True,
)
```

This single indexed query replaces what would otherwise be a full-table Haversine loop in application code, and is the concrete implementation path for the proximity-alerting feature described in the Feature Guide and Known Issues.

### 5.5 Operational cost of this choice

PostGIS/GeoDjango isn't free complexity-wise — it requires the `GDAL`, `GEOS`, and `PROJ` system libraries on every machine that runs Django (dev laptops, CI runners, and the production host), which is a heavier dependency footprint than plain PostgreSQL. This should be reflected in the [Deployment & Setup](08-deployment-and-setup.md) instructions and the Docker base image once one exists. Given this system's core purpose is spatial outbreak analysis, that cost is justified — the alternative (staying on plain decimals) means permanently building proximity/clustering features as ad-hoc application code instead of standard, indexed database queries.

---

## 6. Multi-Tenancy / Data Partitioning

There is currently no per-region or per-authority data partitioning — all `RaisedCase`/`PatientInfo` rows live in one flat table regardless of which jurisdiction they belong to. If this system is deployed across multiple municipalities or districts with separate health authorities, consider adding a `jurisdiction`/`region` foreign key early (before data volume makes a retrofit painful), since several roadmap items in the [Stakeholder Overview](01-stakeholder-overview.md#program-roadmap) (regional heat-maps, per-authority reporting) assume this dimension exists.
