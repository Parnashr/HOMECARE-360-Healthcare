-- HOMECARE 360: secure patient access to verified provider availability.
-- This migration records the database changes applied on 2026-12-26.

revoke all on table public.provider_profiles from anon;
revoke all on table public.provider_availability from anon;
revoke all on table public.provider_profiles from authenticated;
revoke all on table public.provider_availability from authenticated;

grant select (id, user_id, professional_type, display_name, experience_years, bio, service_area, verification_status)
  on public.provider_profiles to authenticated;
grant insert (user_id, professional_type, display_name, experience_years, bio, service_area)
  on public.provider_profiles to authenticated;
grant update (professional_type, display_name, experience_years, bio, service_area)
  on public.provider_profiles to authenticated;

grant select, insert, update, delete on public.provider_availability to authenticated;

drop policy if exists "providers read own profile" on public.provider_profiles;
drop policy if exists "verified providers visible to authenticated patients" on public.provider_profiles;
drop policy if exists "providers and patients read permitted provider profiles" on public.provider_profiles;
create policy "providers and patients read permitted provider profiles"
  on public.provider_profiles for select to authenticated
  using (user_id = (select auth.uid()) or verification_status = 'verified');

create or replace view public.patient_bookable_slots
with (security_invoker = true)
as
select
  a.id as availability_id,
  a.available_date,
  a.start_time,
  a.end_time,
  a.max_bookings,
  p.id as provider_id,
  p.professional_type,
  p.display_name,
  p.experience_years,
  p.bio,
  p.service_area
from public.provider_availability a
join public.provider_profiles p on p.id = a.provider_id
where a.is_active = true
  and a.available_date >= current_date
  and p.verification_status = 'verified';

revoke all on public.patient_bookable_slots from public, anon, authenticated;
grant select on public.patient_bookable_slots to authenticated;
