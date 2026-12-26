# Implementation Status

Updated: 2026-12-26

## Completed foundations
- Responsive Telugu-first public website foundation with HOMECARE 360 brand palette and service overview.
- Supabase project created in Mumbai (ap-south-1).
- Core tables for profiles, roles, patients, addresses, services, providers, credentials, bookings, booking events and provider availability.
- Row Level Security enabled on exposed application tables with ownership/participant policies.
- Six initial service categories seeded, including Music Therapy.
- Auth-user trigger function hardened; booking-event actor lookup index added.
- Website phone-number +91 OTP interface, patient address form with optional GPS, service list and booking-history UI.
- Website restores an existing Supabase sign-in session after page reload and includes a logout control; browser-level session behavior still needs end-to-end testing.
- Provider onboarding UI and private certificate storage foundation (10 MB; PDF/JPEG/PNG/WebP).
- Provider verification fields and credential review fields protected against user self-approval.
- Added trusted admin authorization using a non-exposed private-schema helper and server/operator-only role assignment.
- Added admin-only RLS paths for provider profile verification, credential review, booking operations, and private certificate review access.
- Removed authenticated client write privileges on user_roles; clients can only read their own role rows.
- Added admin security setup instructions; no admin account has been assigned yet.
- Added a separate Telugu-first role-protected admin console foundation at apps/admin/index.html: OTP login, admin role gate, pending provider review, private certificate signed links, credential/provider review actions, booking status operations and an admin audit view. It uses the publishable key only and relies on database RLS for authorization.
- Added a booking status-change audit trigger that records actor, timestamp and old/new status in booking_events. Admins can read audit events; patient/provider visibility remains limited to booking participants. A duplicate permissive policy warning was resolved by merging the read policies.
- Provider availability calendar UI: providers can add date/time windows, set capacity (1–20), view their slots and pause/reactivate them.
- Atomic slot-reservation database function request_booking_for_slot: checks authenticated patient, address ownership, active service, verified provider, active future slot and capacity; advisory transaction lock serializes bookings for the same slot.
- Patient booking UI now loads available slots from a restricted provider/slot view and submits the selected slot through request_booking_for_slot.
- Added patient_bookable_slots as a security_invoker view. It returns only minimal professional display details and future active slots for verified providers.
- Tightened provider table privileges: removed broad anonymous access; authenticated clients receive only the column/table permissions needed by provider onboarding, provider calendar and the patient directory.
- Combined provider-profile SELECT rules so authenticated users can read their own profile and patients can read only verified provider profiles.
- Revoked PUBLIC/anon access to the patient bookable-slots view; SELECT is granted only to authenticated users.
- Updated Supabase checks after these changes: security, performance and health checks completed with no warning/critical findings.

## Verification status
- Confirmed database view exists and only authenticated has SELECT on it.
- Confirmed the Supabase issue checker returned no warning/critical findings after policy cleanup.
- No verified providers, active availability slots or slot bookings are currently present in the project. Therefore the patient slot UI will correctly show no available slots until verified providers add future availability.
- The booking function has not yet been exercised with authenticated test accounts or concurrent booking tests.
- Website JavaScript and real browser flows have not yet been end-to-end tested.

## Not yet complete
- Real SMS OTP delivery is not active. A supported SMS provider and India-specific compliance may involve charges; paid SMS remains disabled.
- Website OTP, address save/list, provider registration, private certificate upload and provider calendar have not been end-to-end tested with real authenticated test accounts.
- Admin console UI foundation and booking audit trail are committed; neither has been browser end-to-end tested. The first admin account still needs to be assigned manually by a trusted operator in Supabase SQL Editor; SMS OTP provider setup is also pending.
- Android native project files and APK are not generated; Flutter source has not yet been compiled.
- Website has not been deployed.
- Payments, live tracking, push/SMS/WhatsApp notifications and operational provider assignment are not complete.
- No real patient or provider data has been added.

## Next steps
1. Validate the updated website in a real browser and test patient/provider flows with controlled accounts.
2. Add controlled verified-provider test data, publish availability and exercise capacity/concurrency checks.
3. Assign a trusted first admin, then browser-test the admin console and provider review actions using controlled test accounts.
4. Complete Android native project, compile, test and package.
5. Deploy the website and perform end-to-end privacy/security tests.

## Safety and privacy
This repository is public by the owner's choice. Never commit service-role keys, passwords, private credentials, real patient information, medical reports or identifiable health data. The publishable client key is not a service-role key; keep RLS enabled. AI-assisted credential extraction is only a screening aid; an authorized human must make the final verification decision. AI is not a clinician. Use controlled test data until privacy, compliance and operational readiness are reviewed.
