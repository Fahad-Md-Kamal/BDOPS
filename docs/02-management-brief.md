# B-DOPS — Management Briefing

**Bangladesh Dengue Outbreak Prevention Surveillance System**

*Audience: company/project management, sponsors, and other non-technical decision-makers overseeing this project.*

---

## Executive Summary

B-DOPS is a Django + Flutter mobile platform for citizen-reported dengue outbreak detection and government response coordination: citizens report suspected breeding sites with a photo and location, an automated check flags likely larvae, health authorities approve and assign cases to field staff, and confirmed patients are tracked with public warning zones. It also includes a moderated community forum, in-app chat with medical specialists, and a donation channel.

**Bottom line:** the system is functionally complete for a pilot demonstration and covers the full workflow described in the original scope — citizen reporting, authority approval, staff dispatch, patient tracking, public engagement, and reporting. It originated as an academic capstone build, which means the *functionality* is done but the *production configuration* is not — see Risk Posture below before this is demoed to a government evaluator or deployed with real user data.

---

## What's Been Delivered

| Capability | Status |
|---|---|
| Citizen reporting with photo + GPS | Delivered |
| Automated larva detection on submitted photos | Delivered |
| Authority case review / approve / dismiss | Delivered |
| Case-to-staff assignment with task checklists | Delivered |
| Confirmed-patient registry & public warning zones | Delivered |
| Outbreak map (citizen reports + patient warning zones) | Delivered |
| Community forum with moderation | Delivered |
| Real-time chat with medical specialists | Delivered |
| Donations with card payment processing | Delivered |
| Monthly trend charts & exportable PDF reports | Delivered |
| Android mobile app (iOS project scaffolded) | Delivered |
| Push notifications | Not yet built |
| Bangla-language interface | Not yet built |
| Production-grade hosting/security configuration | Not yet done — see below |

This is a full-scope build against the original five user roles (Citizen, Specialist, Field Staff, Authority, Administrator) and every workflow tied to them.

---

## Risk Posture — Read Before Any External Demo or Pilot

This is the one section in this briefing that needs management attention *now*, independent of any bidding timeline:

1. **A live Stripe payment key and the application's cryptographic secret key are committed directly in the source code**, visible to anyone with repository access. These should be rotated and moved to secure configuration immediately — this is a five-minute fix with real exposure if left as-is, regardless of what happens with the tender.
2. The application currently runs in **developer/debug mode** with permissive settings (open network access, verbose error pages) appropriate for a student project, not a public-facing government system.
3. The database is currently a **lightweight file-based database** suitable for development, not for the concurrent, multi-user load a real deployment would see.
4. A handful of endpoints — notably around patient data — **do not yet enforce role restrictions as tightly as intended** (there's a developer note in the code flagging this directly).

**None of this is a sign of a flawed system** — it is exactly the gap between "a working prototype" and "a production system," which every project has to cross once. The Technical Documentation includes the full remediation checklist for the development team; the honest framing here is: *do not treat the current build as safe to expose publicly with real citizen or patient data until that checklist is closed.*

---

## Recommendation & Next Steps

1. **Immediate**: rotate the exposed keys (see above) — this can happen today, independent of any other decision.
2. **Before a government demo/pilot**: complete the hardening checklist (production database, secure configuration, tightened endpoint permissions, HTTPS enforcement) — this is scoped as roughly one focused development sprint, not a rebuild.
3. **For the tender submission**: the Stakeholder Overview document is written to be shared externally as-is; it describes the program in outcome terms rather than implementation detail.
4. **Post-award / pilot planning**: budget for the roadmap items in the Stakeholder Overview (push notifications, Bangla localization, offline support, national-scale infrastructure) as a phase-two scope, not a prerequisite to piloting.

---

## Technology Investment Summary

The system uses widely adopted, well-supported open-source technology (Django/Python on the backend, Flutter/Dart for the single cross-platform mobile app, Google Maps and Stripe for mapping and payments) rather than niche or proprietary frameworks — this keeps hiring, maintenance, and long-term support costs predictable, and avoids vendor lock-in. Full technical detail is in the Technical Documentation for anyone evaluating this from an engineering-management perspective.

---

## Related Documents

- [Stakeholder Overview](01-stakeholder-overview.md) — the externally shareable, non-technical program description
- [Architecture](04-architecture.md), [Database Schema](06-database-schema.md), and [Known Issues & Technical Debt](09-known-issues-and-technical-debt.md) — the detailed technical basis for the risk posture and hardening checklist referenced above
