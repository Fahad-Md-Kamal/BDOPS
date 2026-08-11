# B-DOPS
### Bangladesh Dengue Outbreak Prevention Surveillance System

**Program Overview — for Government Reviewers, Partner Organizations & Tender Evaluation**

---

## What is B-DOPS?

B-DOPS is a mobile-first public health platform that turns ordinary citizens into the first line of dengue outbreak detection. Any resident can photograph a suspected mosquito breeding site and drop a pin on its location from their phone; the system runs an automated visual check for larvae, routes credible reports to health authorities for approval, and tracks the response — from assigning field staff, to confirming the site is cleared, to warning the public about known risk areas.

It is a **civic reporting + government response coordination system**, not just a data-collection app: the same platform that receives a citizen's photo also gives an authority a queue to approve it, a way to dispatch staff, a checklist for staff to complete the job, and a public map showing the result.

---

## The Problem

Dengue outbreaks in Bangladesh are driven by small, distributed breeding sites — stagnant water in containers, construction sites, drains — that appear across dense urban areas faster than municipal inspection teams can survey them. Two gaps repeat every outbreak season:

1. **Detection lag** — sites are usually found by inspectors *after* people are already falling sick, rather than by the residents who walk past them every day.
2. **Coordination lag** — once a site or a confirmed patient is known, there is no shared system connecting the *report*, the *authority responsible for it*, the *field team sent to act*, and *the public who should be warned*.

B-DOPS is designed to close both gaps in a single platform, rather than solving detection and response as two separate systems that never talk to each other.

---

## Vision & Objectives

- Let **any citizen** report a suspected breeding site in under a minute, from a phone, with photo and GPS location — no training required.
- Give reports an **automated first-pass visual check** for larvae, so health authorities spend their time on credible reports rather than sorting noise.
- Give **health authorities** one place to review, approve, and assign every report.
- Give **field staff** a simple task checklist tied to each case they're sent to resolve.
- Maintain a **registry of confirmed patients** and the places they've been, so the public in those areas can be warned.
- Keep the public engaged through a **moderated community forum** and **direct chat access to medical specialists** — not just a one-way reporting tool.
- Provide a **donation channel** so the public can directly fund outbreak response.
- Give oversight bodies **trend charts and exportable reports** on demand.

---

## Who Uses It

| Role | In plain terms |
|---|---|
| **Citizen (General User)** | Reports suspected sites, views the outbreak map, reads and discusses forum content, chats with specialists, donates |
| **Medical Specialist** | Everything a citizen can do, plus responds to health questions from the public via in-app chat |
| **Field Staff** | Receives cases assigned by an authority, works through an on-site task checklist, marks work done |
| **Health Authority** | Reviews and approves/dismisses citizen reports, assigns cases to field staff, moderates public forum content, reviews analytics and reports |
| **System Administrator** | Manages user accounts and role assignments, full back-office access |

Every capability in the system is scoped to one of these five roles — a citizen cannot approve a case, and a field staff member only ever sees the cases assigned to them, not the full queue.

---

## What It Does

**Citizen Reporting & Detection.** A resident photographs a suspected breeding site; the system runs an automated visual larva check on the image, then the resident pins the exact location on a map and submits it. This becomes a candidate case for authority review.

**Outbreak Mapping.** The app's home screen is a live map of approved cases and known patient risk areas, giving both the public and authorities a real-time picture of where risk is concentrated.

**Patient Tracking & Public Warnings.** Authorities maintain a registry of confirmed dengue-positive patients and the locations they're known to have visited, layered onto the same map as a distinct public warning zone.

**Case Assignment & Field Response.** An approved case becomes an assignment routed to a specific staff member, with a task checklist (e.g., site treated, notice issued, site confirmed clear) — closing the loop from report to resolution.

**Community Forum.** A moderated space for public-health awareness content and discussion; posts are reviewed by an authority before appearing publicly.

**Specialist Consultation.** Citizens can browse available medical specialists and chat with them directly in real time, rather than relying only on a photo-based self-check.

**Donations.** The public can contribute funds directly toward outbreak response through an integrated payment flow.

**Analytics & Reporting.** Authorities get a monthly case-trend chart in-app and can generate a downloadable report of all approved cases for offline review or submission to oversight bodies.

---

## Why This Matters for a Government Partnership

- It is a **complete loop**, not a one-sided reporting app: every citizen report has a defined path to an authority decision and a field response, which is the piece most citizen-reporting tools omit.
- It **reduces the burden on inspection teams** by pre-filtering reports with automated detection before they reach a human reviewer.
- It **generates its own oversight data** — trend charts and exportable reports — without requiring a separate reporting system bolted on afterward.
- It is built as a **mobile-first, low-friction** tool, matching how the target reporting population — the general public — actually uses technology.
- The **architecture is modular** (reporting, patient tracking, response coordination, public engagement, funding are separable components), so it can be adopted incrementally — for example, piloted in a single municipality's reporting and mapping features before expanding to the full response-coordination workflow.

---

## Program Roadmap

The current build is a feature-complete pilot-ready system. Ahead of a formal government deployment, the recommended path is:

1. **Pilot deployment** in a defined municipality or district, with the existing feature set.
2. **Infrastructure hardening** for production-grade hosting, data security, and uptime (see the Management Briefing for the summary, and Technical Documentation for the full checklist).
3. **Localization** — Bangla-language interface alongside English, for broader public adoption.
4. **Push notifications** so authorities and field staff are alerted the moment a case needs attention, without needing to keep the app open.
5. **Expanded analytics** — regional risk heat-maps, authority response-time tracking, and resolution-rate reporting, for program-level oversight.
6. **Offline-tolerant reporting**, so a citizen can submit a report in low-connectivity areas and have it sync once back online.
7. **National-scale infrastructure** — moving from a single-region deployment to a horizontally scalable, multi-region hosting model as adoption grows.

---

## Appendix: Supporting Diagrams

The following diagrams (in `/diagrams` in the project repository) support this overview with visual detail:

- **Use Case Diagram** — every actor (Citizen, Specialist, Staff, Authority, Administrator) mapped against exactly what they can do in the system.
- **Sequence Diagrams** — step-by-step walkthroughs of key workflows: raising a case, approving a case, assignment and task processing, and forum posting.

### Glossary
- **Raised Case** — a citizen-submitted report of a suspected mosquito breeding site.
- **Warned Area** — a geo-location linked to a confirmed patient, used to alert the public.
- **Assignment** — the routing of an approved case to a specific staff member for field action.
- **Authority** — a health-program administrator role with approval and oversight permissions.

For the full technical/domain glossary (including terms used in the developer-facing documents), see [Glossary](10-glossary.md).
