# B-DOPS Documentation

**Bangladesh Dengue Outbreak Prevention Surveillance System**

Eleven documents, each scoped to one audience or one topic, so you can go straight to what's relevant rather than searching through a single combined file.

| # | Document | Audience | Contents |
|---|---|---|---|
| — | [README](README.md) | Everyone | This index |
| 01 | [Stakeholder Overview](01-stakeholder-overview.md) | Government reviewers, tender evaluators, partner organizations | The public-health case for the project, in plain language — problem, vision, roles, features, program roadmap. No code. |
| 02 | [Management Briefing](02-management-brief.md) | Company management, project sponsors | Executive summary, delivery status, risk posture, resourcing recommendation, next steps |
| 03 | [Feature Guide](03-feature-guide.md) | Product owners, QA, designers, new developers | Screen-by-screen walkthrough of every user-facing flow, grouped by feature, plus a feature × role matrix |
| 04 | [Architecture](04-architecture.md) | Developers, technical reviewers | System diagram (Mermaid), component responsibilities, repo layout, a worked end-to-end request-flow example, the tech stack |
| 05 | [Backend API Reference](05-backend-api-reference.md) | Backend/mobile developers | Every Django REST endpoint, grouped by app, with the business logic and known caveats behind each |
| 06 | [Database Schema](06-database-schema.md) | Backend developers | Every table, an ER diagram (Mermaid), the role model, indexing state, and a full PostGIS/geospatial migration plan |
| 07 | [Mobile App Guide](07-mobile-app-guide.md) | Mobile developers | Flutter state management, every provider/service/model, navigation, third-party integrations, and toolchain status |
| 08 | [Deployment & Setup](08-deployment-and-setup.md) | DevOps, developers setting up a local environment | Current manual setup steps, full environment-variable reference, proposed Docker Compose and CI configs |
| 09 | [Known Issues & Technical Debt](09-known-issues-and-technical-debt.md) | Development team, technical decision-makers | Prioritized catalogue of security fixes, correctness bugs, infrastructure gaps, and mobile modernization needs, with a phased roadmap |
| 10 | [Glossary](10-glossary.md) | Anyone | Domain terms (Raised Case, Warned Area, Assignment...) and technical terms (JWT, PostGIS, GeoDjango, Haar Cascade...) in one place |

## Where to Start

- **Evaluating this for a government tender or partnership?** Start with 01, then skim 03 for what the product actually does.
- **Deciding whether to fund/prioritize this internally?** Start with 02.
- **Joining the development team?** Read 04 → 06 → 07 in order, then keep 05 and 10 open as reference while you work. 09 tells you what's already known to need fixing before you go looking for it yourself.
- **Setting up a local environment?** Go straight to 08.

All documents describe the same system from different altitudes — if something looks inconsistent between them, docs 04–09 (the technical set) are the source of truth; 01–03 are simplified views derived from them.

Supporting UML diagrams (Use Case, ERD, Class, Component, Deployment, Sequence) live in [`/diagrams`](../diagrams) at the repository root and are referenced throughout.
