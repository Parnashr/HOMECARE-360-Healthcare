# HOMECARE 360 — Product Requirements

## Experience and brand
- Premium/classic visual language using Royal Navy, Teal, White and restrained Soft Gold.
- Minimal patient home screen with large service tiles: Doctor, Nurse, Lab Tests, Physiotherapy, Music Therapy and Other Services.
- Telugu-first voice guidance, optional English, microphone input and clear mute/skip controls.
- Support people with low literacy, older adults and users with accessibility needs.
- Address entry options: GPS pin, voice entry, manual address and saved addresses; user must be able to correct an inaccurate pin.

## User roles
- Patient / family caregiver
- Doctor
- Nurse
- Physiotherapist
- Music therapist
- Lab professional
- Service partner
- Customer support
- Administrator
- Medical director / quality and safety reviewer

Every role must have least-privilege access. Professional accounts remain restricted until credential review and approval.

## Patient features
- Mobile OTP sign-in (subject to provider cost and abuse controls)
- Patient and family profiles with appropriate consent and caregiver permissions
- Service discovery by district and actual provider availability
- Booking, rescheduling, cancellation and transparent pricing
- Booking status and provider arrival updates
- Digital prescriptions/reports/visit summaries where legally appropriate
- Reminders, help centre, feedback and grievance escalation
- Emergency guidance linking to official emergency numbers

## Professional features
- Profile and qualification uploads
- Certificate OCR/extraction to assist reviewers
- Manual/official-source verification and admin decision
- Availability, duty schedule, booking acceptance and visit status
- Secure clinical notes and handover where appropriate
- Incident reporting and quality review
- Provider identity card after approval

## Identity and QR
- Separate immutable identifiers for people, providers, certificates, bookings and payments.
- Example formats: HC-P-000001, HC-D-000001, HC-N-000001, HC-MT-000001, HC-BK-000001.
- QR code must open a secure verification page and must not contain private patient information.
- A verified badge or card is issued only after authorized approval.

## Admin and governance
- Manage users, professionals, certificates, services, districts and bookings
- Review exceptions and complaints
- Audit log for sensitive actions
- Pricing, refunds, cancellations and service availability controls
- Quality metrics and district rollout controls
- Medical director / quality team review workflows

## Safety, privacy and accessibility
- Explicit consent and role-based caregiver access
- Data minimization, retention and deletion/export processes
- Encryption in transit and at rest; secure secrets management
- Row Level Security for every exposed database table
- No service-role keys in mobile apps or browser code
- AI is not a clinician and cannot diagnose, prescribe or make final credential decisions
- Clear escalation for emergencies, safeguarding concerns and adverse incidents
- Accessibility: scalable text, screen-reader labels, high contrast, captions and voice support

## Delivery rule
The full scope is planned together, but each module must be implemented and tested before dependent modules are enabled. Do not advertise unverified services or unlaunched districts.
