# HOMECARE 360 Admin Security Setup

## Current state
- Admin access is based on the `user_roles` table.
- The authorization helper lives in the non-exposed `private` schema.
- Client applications cannot assign, update or delete role records.
- Admin RLS policies cover provider application review, certificate metadata review, private certificate downloads, booking operations, and admin-only audit visibility.
- Booking status changes are automatically written to booking_events by a private-schema trigger; clients cannot directly write audit rows.
- No admin account is assigned yet. Do not open the admin dashboard until a trusted operator assigns the first admin.

## Assign the first admin (trusted operator only)
1. Have the intended administrator create and verify their HOMECARE 360 sign-in account.
2. In the Supabase Dashboard, open SQL Editor for the HOMECARE 360 project.
3. Replace the placeholder below with that account's exact Auth user UUID, then run it:

```sql
insert into public.user_roles (user_id, role)
select 'REPLACE_WITH_AUTH_USER_UUID'::uuid, 'admin'
where exists (select 1 from auth.users where id = 'REPLACE_WITH_AUTH_USER_UUID'::uuid)
  and not exists (
    select 1 from public.user_roles
    where user_id = 'REPLACE_WITH_AUTH_USER_UUID'::uuid and role = 'admin'
  );
```

4. Verify the assignment in SQL Editor:

```sql
select user_id, role, created_at
from public.user_roles
where role = 'admin';
```

Never add role assignment to the website or Android client. Never grant admin based on a name, phone number submitted by a user, or user-editable metadata. Keep the Supabase service-role key private.

## Revoke an admin
Run this only from the trusted Supabase SQL Editor, replacing the UUID:

```sql
delete from public.user_roles
where user_id = 'REPLACE_WITH_AUTH_USER_UUID'::uuid
  and role = 'admin';
```

## Remaining work
- Browser-test the admin dashboard with controlled accounts: ordinary patient, provider, admin, and a second unrelated user.
- Verify that booking status updates create audit events and that only participants or admins can read them.
- Verify that patients cannot read certificates, unverified providers are not listed, and only admins can change verification/review fields or booking operations.
- Maintain audit logging for every approval, rejection, assignment and booking status change before production use.

This document is an operational guide, not proof of regulatory or clinical compliance. Provider credential decisions must include human review and appropriate official-source checks.
