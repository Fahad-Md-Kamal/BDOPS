# B-DOPS — Deployment & Setup

**Bangladesh Dengue Outbreak Prevention Surveillance System**

*How to run the system today, the environment variables it should be configured with, and the containerized setup it doesn't have yet but should. Written for developers setting up a local environment and for whoever owns infrastructure/DevOps.*

Related: [Architecture](04-architecture.md) · [Known Issues & Technical Debt](09-known-issues-and-technical-debt.md)

---

## 1. Current Local Setup (Backend)

This reflects what's actually in the repository today — a manual, five-step process with no automation:

```bash
# 1. Create and activate a virtual environment
cd api
python -m venv env
source env/bin/activate        # Windows: env\Scripts\activate

# 2. Install dependencies
pip install -r requirements.txt

# 3. Apply database migrations
python manage.py makemigrations
python manage.py migrate

# 4. Create an administrator account
python manage.py createsuperuser

# 5. Run the development server
python manage.py runserver 0.0.0.0:8000
```

Binding to `0.0.0.0:8000` (rather than `127.0.0.1`) is intentional here — the mobile app running on a physical device or emulator on the same network needs to reach the backend via the host machine's LAN IP, since there's no tunnel/proxy setup in this project.

**Also required on the host but not installable via `pip`:** the `wkhtmltopdf` binary (for PDF report generation, used by `django-wkhtmltopdf`/`pdfkit`) must be installed separately at the OS level — it is not bundled by the Python package.

---

## 2. Current Local Setup (Mobile)

```bash
cd bdopsApp
flutter pub get
flutter run
```

Before running, edit `lib/shared/const.dart` to point `baseUrl` at your backend (the LAN IP from step 5 above, or the deployed URL) — see [Mobile App Guide §9](07-mobile-app-guide.md#9-environment-configuration) for why this is a manual edit today rather than a build parameter.

---

## 3. Environment Variables (Target State)

None of these exist today — `config/settings.py` hardcodes every value below directly in source. This table is the target state once [Known Issues §2.1](09-known-issues-and-technical-debt.md#21-secrets-are-hardcoded-and-committed-to-source-control) is addressed, using `django-environ` (already a natural fit, not yet a dependency) to load them.

| Variable | Purpose | Current hardcoded value (to be replaced) |
|---|---|---|
| `SECRET_KEY` | Django cryptographic signing key | Literal string in `settings.py` — **rotate on migration**, it is exposed in this repository |
| `DEBUG` | Debug mode toggle | `True` unconditionally |
| `ALLOWED_HOSTS` | Comma-separated allowed hostnames | `['*']` unconditionally |
| `CORS_ALLOWED_ORIGINS` | Comma-separated allowed client origins | `CORS_ORIGIN_ALLOW_ALL = True` unconditionally |
| `DATABASE_URL` | PostgreSQL connection string | SQLite file path |
| `STRIPE_SECRET_KEY` | Stripe API key | Literal test key in `settings.py` — **rotate on migration** |
| `STRIPE_SUCCESS_URL` / `STRIPE_CANCEL_URL` | Post-checkout redirect targets | Hardcoded placeholder domains (`https://success.com/...`, `https://cancel.com/`) |
| `JWT_SIGNING_KEY` | JWT signing secret (can reuse `SECRET_KEY` or be separate) | Reuses `SECRET_KEY` today |
| `REDIS_URL` | Channels layer backend (once migrated off in-memory) | Not configured — `InMemoryChannelLayer` in use |
| `EMAIL_*` (host/port/credentials) | Required once password-reset email is implemented | Not configured — password reset isn't implemented yet |

A `.env.example` file (committed, no real values) documenting this table should ship alongside the change that introduces it, so onboarding a new environment is copy-and-fill rather than archaeology through `settings.py`.

---

## 4. Mobile Build Configuration

Once the SDK/dependency modernization in [Known Issues §7](09-known-issues-and-technical-debt.md#7-mobile-app-modernization-🟠-high-xl-effort) has happened, the recommended target is `--dart-define`-based configuration instead of the hand-edited `const.dart`:

```bash
flutter run --dart-define=API_BASE_URL=http://192.168.1.10:8000
flutter build apk --dart-define=API_BASE_URL=https://api.bdops.gov.bd
```

This removes the "did you accidentally commit your local IP" failure mode entirely and gives a clean dev/staging/production split without maintaining separate flavor configs.

---

## 5. Proposed Containerized Setup (Not Yet Implemented)

There is currently **no `Dockerfile` and no `docker-compose.yml`** anywhere in the repository ([Known Issues §4.2](09-known-issues-and-technical-debt.md#42-no-containerization-no-cicd-🟠)). The shape this should take:

```yaml
# docker-compose.yml — proposed
services:
  db:
    image: postgis/postgis:15-3.4   # PostgreSQL + PostGIS, see Database Schema §5
    environment:
      POSTGRES_DB: bdops
      POSTGRES_USER: bdops
      POSTGRES_PASSWORD: ${DB_PASSWORD}
    volumes:
      - db_data:/var/lib/postgresql/data

  redis:
    image: redis:7-alpine            # Channels layer, see Architecture §6

  api:
    build: ./api
    env_file: ./api/.env
    depends_on: [db, redis]
    ports: ["8000:8000"]
    command: daphne -b 0.0.0.0 -p 8000 config.asgi:application

volumes:
  db_data:
```

Notes on this proposal:
- `daphne` (already a dependency) serves both the synchronous DRF views and the Channels WebSocket consumer from one ASGI process — no separate WSGI/ASGI split needed.
- The `postgis/postgis` image bundles the `GDAL`/`GEOS`/`PROJ` system libraries the [Database Schema §5.5](06-database-schema.md#55-operational-cost-of-this-choice) geospatial migration requires, which is the single biggest reason to containerize *before or alongside* that migration rather than after — installing those libraries by hand on every developer's machine and the production host is exactly the kind of friction containers exist to remove.
- A `Dockerfile` for the `api/` service should install `wkhtmltopdf` at build time (§1) so PDF report generation doesn't depend on host-level setup either.

---

## 6. CI/CD (Not Yet Implemented)

No CI configuration exists in the repository today. Minimum viable pipeline once [Known Issues §5](09-known-issues-and-technical-debt.md#5-testing--quality-assurance-🟠-high-xl-effort--but-foundational) has real test coverage to run:

```yaml
# .github/workflows/backend.yml — proposed, minimal
name: Backend CI
on: [pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    services:
      postgres:
        image: postgis/postgis:15-3.4
        env: { POSTGRES_PASSWORD: postgres }
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with: { python-version: "3.11" }
      - run: pip install -r api/requirements.txt
      - run: python api/manage.py test
      - run: flake8 api/
```

A parallel `flutter test` + `flutter analyze` job should run for `bdopsApp/` once the null-safety migration ([Mobile App Guide §8](07-mobile-app-guide.md#8-toolchain-status-read-before-adding-new-packages)) makes the toolchain current enough for `actions/setup-flutter` to target a supported channel.
