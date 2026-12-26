# Implementation Status

Updated: 2026-12-26

## Completed
- Added a responsive Telugu-first public website foundation with HOMECARE 360 brand palette and service overview.
- Created the HOMECARE 360 Supabase project in Mumbai (ap-south-1).
- Created nine core database tables for user profiles, roles, patients, addresses, service catalog, providers, credentials, bookings and booking events.
- Enabled Row Level Security on all nine tables and added owner/participant policies.
- Seeded six initial service categories, including Music Therapy.
- Hardened the auth-user trigger function and re-ran Supabase security checks; no security warnings were returned.
- Added a supporting index for booking-event actor lookups.
- Added a phone-number +91 OTP registration/login interface to the website.
- Added a Flutter phone OTP screen and Supabase Auth integration source.
- Added patient address capture to the website after sign-in: manual address fields, optional GPS coordinates, PIN validation and saved-address listing.
- Added a patient service-booking request interface: active services load from the database, the patient chooses a saved address/date/time, and the request is inserted with a generated booking reference.
- Added a patient booking-history view with service name, reference number, requested date/time and current status.
- Reviewed booking insertion and patient address ownership RLS policies; verified all six seeded service categories are active.
- Added a private Supabase Storage bucket for provider certificates (10 MB limit; PDF/JPEG/PNG/WebP only) with authenticated owner-folder upload/read policies.
- Added website provider onboarding fields for professional type, name, experience, service area, qualification details and certificate upload.
- Added provider profile and credential metadata submission; new submissions remain `under_review` and are not treated as verified.
- Added database triggers that prevent authenticated users from changing provider verification status, provider IDs or credential review decisions.
- Added `provider_availability` for date/time slots, duplicate-slot prevention and booking-capacity limits.
- Added RLS so providers manage only their own slots; patients can see only active future slots belonging to verified providers. Owner and patient SELECT access is combined to avoid duplicate permissive SELECT policies.

## Important limitations
- Actual SMS delivery is NOT active. Supabase requires a supported SMS provider; provider fees and India-specific SMS compliance may apply.
- Website OTP, address save/list and Flutter authentication have not been end-to-end tested with a real authenticated user.
- Flutter source has not yet been compiled; Android native project files and APK are not generated.
- The website is not yet deployed.
- Booking request code is present but has NOT been end-to-end tested with an authenticated patient; no provider availability confirmation or assignment workflow exists yet.
- Provider registration and private certificate upload code is present but has NOT been end-to-end tested with a real authenticated provider. Human/admin review screens and approval workflow are not complete.
- Added a provider-facing availability calendar to the website: providers can add date/time windows, set a 1–20 request limit, view their own slots, and pause/reactivate a slot. The UI is connected to the existing owner-scoped RLS policies; it has not yet been end-to-end tested with a real provider account.
- Patient-side slot selection and safe atomic capacity reservation are still pending. The current patient booking form remains a request for a preferred date/time and does not reserve a provider slot.
- Certificate upload is stored privately and protected by owner-folder policies; cross-account access has not yet been penetration-tested.
- Payments, live tracking, notifications and admin dashboard are not complete.
- No real patient or provider data has been added.

## Next steps
1. Keep paid SMS delivery disabled; use only safe test authentication for development until a genuinely free and compliant option is verified.
2. Test sign-in and address save/list using a controlled test account.
3. Test provider registration and private certificate upload using a controlled test account; then build the human admin review workflow with trusted reviewer authorization.
4. Add patient-side verified-provider slot discovery and implement a concurrency-safe booking-capacity reservation before allowing slot confirmation; test with controlled accounts.
5. Build trusted admin verification, provider assignment and admin workflows with strict role-based access.
6. Add Android native project files, compile, test and package the app.
7. Deploy the website and perform end-to-end privacy/security tests.

## Safety and privacy
This repository is public by the owner's choice. Never commit service-role keys, passwords, private credentials, real patient information, medical reports or identifiable health data. Use environment variables and test-only sample data. AI-assisted credential extraction is only a screening aid; an authorized human must make the final verification decision. AI is not a clinician.
