-- Move admin predicate into a non-exposed schema and reduce overlapping policies.
drop policy if exists "admins review provider profiles" on public.provider_profiles;
drop policy if exists "admins review provider credentials" on public.provider_credentials;
drop policy if exists "admins manage bookings" on public.bookings;

create schema if not exists private;
revoke all on schema private from public, anon;
grant usage on schema private to authenticated;

create or replace function private.is_homecare_admin()
returns boolean language sql stable security definer set search_path = ''
as $function$
  select exists (
    select 1 from public.user_roles ur
    where ur.user_id = (select auth.uid()) and ur.role = 'admin'
  );
$function$;

revoke all on function private.is_homecare_admin() from public, anon;
grant execute on function private.is_homecare_admin() to authenticated;
revoke all on function public.is_homecare_admin() from public, anon, authenticated;
drop function public.is_homecare_admin();

revoke all on table public.user_roles from anon, authenticated;
grant select on table public.user_roles to authenticated;

drop policy if exists "providers and patients read permitted provider profiles" on public.provider_profiles;
create policy "providers patients and admins read permitted provider profiles"
  on public.provider_profiles for select to authenticated
  using (user_id = (select auth.uid()) or verification_status = 'verified' or (select private.is_homecare_admin()));

drop policy if exists "providers update own profile" on public.provider_profiles;
create policy "providers or admins update permitted profile fields"
  on public.provider_profiles for update to authenticated
  using (user_id = (select auth.uid()) or (select private.is_homecare_admin()))
  with check (user_id = (select auth.uid()) or (select private.is_homecare_admin()));

drop policy if exists "providers read own credentials" on public.provider_credentials;
create policy "providers or admins read credentials"
  on public.provider_credentials for select to authenticated
  using (
    exists (select 1 from public.provider_profiles p where p.id = provider_credentials.provider_id and p.user_id = (select auth.uid()))
    or (select private.is_homecare_admin())
  );

drop policy if exists "providers update own credentials" on public.provider_credentials;
create policy "providers or admins update credentials"
  on public.provider_credentials for update to authenticated
  using (
    exists (select 1 from public.provider_profiles p where p.id = provider_credentials.provider_id and p.user_id = (select auth.uid()))
    or (select private.is_homecare_admin())
  )
  with check (
    exists (select 1 from public.provider_profiles p where p.id = provider_credentials.provider_id and p.user_id = (select auth.uid()))
    or (select private.is_homecare_admin())
  );

drop policy if exists "patients and assigned providers read bookings" on public.bookings;
create policy "patients providers and admins read bookings"
  on public.bookings for select to authenticated
  using (
    patient_user_id = (select auth.uid())
    or exists (select 1 from public.provider_profiles p where p.id = bookings.assigned_provider_id and p.user_id = (select auth.uid()))
    or (select private.is_homecare_admin())
  );

create policy "admins update bookings"
  on public.bookings for update to authenticated
  using ((select private.is_homecare_admin()))
  with check ((select private.is_homecare_admin()));

create or replace function public.protect_provider_review_fields()
returns trigger language plpgsql set search_path = ''
as $function$
begin
  if auth.uid() is not null and not (select private.is_homecare_admin()) then
    if new.verification_status is distinct from old.verification_status or new.provider_code is distinct from old.provider_code then
      raise exception 'Verification status and provider ID are managed by authorized reviewers';
    end if;
  end if;
  return new;
end;
$function$;

create or replace function public.protect_credential_review_fields()
returns trigger language plpgsql set search_path = ''
as $function$
begin
  if auth.uid() is not null and not (select private.is_homecare_admin()) then
    if new.review_status is distinct from old.review_status or new.reviewer_note is distinct from old.reviewer_note or new.reviewed_at is distinct from old.reviewed_at then
      raise exception 'Credential review fields are managed by authorized reviewers';
    end if;
  end if;
  return new;
end;
$function$;
