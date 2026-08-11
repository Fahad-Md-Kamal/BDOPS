# B-DOPS — Feature Guide

**Bangladesh Dengue Outbreak Prevention Surveillance System**

*A screen-by-screen walkthrough of every user-facing flow in the mobile app, grouped by feature area. Written for anyone who wants to understand what the product actually does on-screen — product owners, QA, new developers, and designers — without reading Dart or Python.*

Related: [Architecture](04-architecture.md) · [Backend API Reference](05-backend-api-reference.md) · [Mobile App Guide](07-mobile-app-guide.md)

---

## 1. Onboarding & Identity

**Splash → Login → Registration → Profile**

- **Splash screen** (`splesh_screen.dart`) — shows the B-DOPS brand for a few seconds while, in the background, the app checks for a stored refresh token and silently re-authenticates a returning user, then routes straight into the outbreak map. A first-time user is routed to Login instead.
- **Login** (`login.dart`) — email + password. On success, the access/refresh JWT pair is stored on-device and the user lands on the outbreak map.
- **Registration** (`registration.dart`) — email, National ID, and password. National ID is a required, validated field (minimum length enforced both client- and server-side) since it's the system's real-world identity anchor, not just an app account.
- **Profile** (`profile.dart`) — the logged-in user's own editable profile: name fields and a profile photo (captured or picked from gallery, auto-resized server-side on upload). A user cannot change their own role flags here — that's an administrator-only action (see §6).

---

## 2. Reporting & Tracking a Dengue Case

This is the system's primary citizen-facing loop, and the one place all five user roles eventually intersect.

### 2.1 Outbreak Map (`cluster_view.dart`) — the home screen
A full-screen Google Map is the first thing every user sees after logging in. It shows:
- Clustered markers for **approved** raised cases (unapproved/pending cases are not shown publicly — see §2.4).
- An optional overlay of patient **warned areas** (see §4), toggled on/off.

This screen is deliberately map-first rather than list-first: the product's premise is spatial awareness of risk, not a feed.

### 2.2 Submitting a Case (`caseSubmitForm.dart`)
A citizen who spots a suspected breeding site (stagnant water, an uncovered container, etc.) follows a three-step in-app flow:
1. **Photograph it** — camera or gallery, via the device image picker.
2. **Automated check** — the photo is immediately sent to the backend's larva-detection endpoint; the app shows the annotated result (bounding boxes around anything the classifier flagged) back to the user before they proceed.
3. **Pin the location** — the user drops a marker on an embedded Google Map at the exact site, then submits. This creates a new case in the **pending/unapproved** queue.

### 2.3 Case List & Detail (`casesList.dart`, `caseDetail.dart`)
- **List**: a paginated feed of submitted cases with a solved/unsolved status indicator, letting any user see reporting activity and jump into detail. Entry point for starting a new submission.
- **Detail**: shows the reported photo, location, and status. For **General Users**, this is read-only. For **Authorities**, additional actions appear: **Approve** (publishes it to the public map) or **dismiss**, and **Assign** (routes it into the task workflow, §3). For **Staff/Authority**, a **Mark Solved / Not Solved** toggle is available once work is underway.

### 2.4 Charts & Reports (`casesChart.dart`)
A bar chart of case volume by month gives authorities an at-a-glance trend view, alongside a **Download Report** button that requests a server-generated PDF of all approved cases (photo, status, reporter, dates) — intended for offline review or handing to an oversight body.

---

## 3. Case Assignment & Field Task Workflow

This is the internal coordination loop that turns an approved case into completed field work — only visible to Staff and Authority users.

- **Assignments list** (`assignments_list.dart`) — an Authority sees every assignment; a Staff member sees only the ones routed to them. Authorities can create a new assignment from here, tying an approved case to a specific staff member.
- **Assignment creation** (`assignment_creation_form.dart`) — a bottom-sheet form: pick the case, pick an active staff member to assign it to.
- **Assignment detail** (`assignment_detail.dart`) — shows the linked case, lets an Authority reassign the staff member via dropdown, and lists the task checklist for this assignment. Staff use this screen to mark tasks done one by one as they complete field work.
- **Add task** (`task_form.dart`) — a bottom-sheet form to add a new checklist item to an assignment (e.g. "site treated," "notice issued," "re-inspected").

The result: an Authority can see, at a glance, exactly how far along every dispatched response is — without leaving the app.

---

## 4. Patient Tracking & Public Warning Zones

Separate from citizen-reported cases, this module tracks *confirmed* dengue patients and the places they've been — restricted to Staff/Authority users.

- **Patient list** (`patinet_list.dart`) — every tracked patient, with positive/recovered status.
- **Register a patient** (`patinent_form.dart`) — name and date of birth (via a date picker), plus one or more "visited area" pins on an embedded map.
- **Patient detail** (`patient_detail.dart`) — the patient's record plus their map of warned areas, with the ability to add more visited locations or delete the record entirely.

These warned areas feed the optional overlay on the main outbreak map (§2.1), giving the public visibility into confirmed-risk zones independent of the citizen-report layer. (Note: this is currently a *passive* map layer, not an active proximity alert — see [Known Issues §8.3](09-known-issues-and-technical-debt.md#83-warned-areas-are-stored-but-not-actively-used-for-alerting).)

---

## 5. Community Forum

A moderated public discussion space, open to every role.

- **Blog list** (`blogs_list.dart`) — "Forum Gossips" feed of posts, with a search field and a login-gated **write post** action.
- **Write / edit a post** (`blog_form.dart`, `blog_update_form.dart`) — title, body text, and an optional image.
- **Post detail** (`blog_detail.dart` / `blog_detail_header.dart`) — full post view with nested comments.
- **Comments** (`comments_represent_view.dart`) — one level of threaded replies; the original comment author or an Authority can delete a comment.

New posts are **not visible publicly until an Authority approves them** — the write flow succeeds immediately for the author, but the post only appears in others' feeds post-moderation.

---

## 6. Specialist Consultation (Chat)

- **Specialist directory** (`specialist_list.dart`) — a paginated list of users flagged as medical Specialists.
- **Chat** (`specialist_chat.dart`) — opens a real-time 1:1 conversation with the selected specialist. Technically, this loads a server-rendered chat page inside an in-app WebView (the actual real-time messaging runs over a Django Channels WebSocket on the server) rather than a fully native chat UI — see [Architecture](04-architecture.md) for why, and [Known Issues §7.3](09-known-issues-and-technical-debt.md#73-webview-dependent-features-should-become-native) for the plan to make this native.

---

## 7. Donations

- **Start a donation** (`donation_session_form.dart`) — enter a donor name and amount.
- **Checkout** (`donation_webform.dart`) — an embedded WebView runs Stripe's hosted checkout; the app watches for the success/cancel redirect to know the outcome.
- **Donation history** (`donation_list.dart`) — a paginated ledger of past donations, visible to any user for transparency.

---

## 8. User & Staff Administration

Authority/administrator-only screens for managing who has access to what.

- **Staff/user list** (`staff_list.dart`) — every registered account, with a shortcut to register a new one.
- **User detail** (`user_detail.dart`) — view/edit another user's profile, plus a checklist of role toggles (**Authority**, **Staff**, **Specialist**, **General User**) — this is the only place role assignment happens in the product; it is not self-service (§1).

---

## 9. Feature Map by Role

A quick reference for who sees what, expanding on the actor breakdown in the [Stakeholder Overview](01-stakeholder-overview.md#who-uses-it):

| Feature area | General User | Specialist | Staff | Authority |
|---|:---:|:---:|:---:|:---:|
| Submit a case, view map, forum, chat, donate | ✅ | ✅ | ✅ | ✅ |
| Respond to specialist chats | — | ✅ | — | — |
| Approve/dismiss a case | — | — | — | ✅ |
| Mark a case solved | — | — | ✅ | ✅ |
| Create/reassign an assignment | — | — | — | ✅ |
| Complete assignment tasks | — | — | ✅ | ✅ |
| Register/view patients & warned areas | — | — | ✅ | ✅ |
| Moderate forum posts | — | — | — | ✅ |
| Manage user roles | — | — | — | ✅ (Administrator) |
