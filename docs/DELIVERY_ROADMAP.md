# Delivery Roadmap and Acceptance Criteria

## Milestone 0 — Foundation
- Confirm repository, product requirements, brand tokens and architecture.
- Agree data classification, roles, consent model and security baseline.
- Acceptance: reviewed specification and no secrets committed.

## Milestone 1 — Connected platform shell
- Responsive website shell
- Android app shell
- Admin dashboard shell with protected route placeholders
- Shared design tokens and navigation patterns
- Acceptance: builds locally, navigation works, responsive layouts and accessibility checks pass.

## Milestone 2 — Accounts and profiles
- Authentication provider selected and configured
- Patient and professional profile flows
- Role-based authorization and database Row Level Security
- Acceptance: automated tests prove one user cannot read another user's private records.

## Milestone 3 — Services and booking
- District/service availability catalogue
- Booking, status, cancellation and pricing flows
- Provider schedules and admin controls
- Acceptance: end-to-end booking tests and audit events pass.

## Milestone 4 — Verification and safety
- Certificate upload and extraction assistance
- Human review and official checks where available
- Provider ID cards and privacy-safe QR verification
- Consent, incident reporting and grievance workflows
- Acceptance: no provider is bookable before required approval; QR reveals only approved public verification data.

## Milestone 5 — Clinical and operational capabilities
- Records, visit summaries, reminders, family access and support
- Lab, physiotherapy and music therapy workflows where legally permitted
- Acceptance: role/consent tests, clinical workflow review and operational sign-off.

## Milestone 6 — Release readiness
- Security review, backup/restore drill, accessibility and performance testing
- Legal/compliance review, support process and district readiness
- Release only after real-device testing and operational sign-off.

## Cost policy
Prefer free/open-source options and free tiers. Before enabling any service that may charge (SMS/OTP, maps, AI, storage, hosting, payment processing), document its free limits, pricing and alternatives. Never promise lifetime-free third-party services.
