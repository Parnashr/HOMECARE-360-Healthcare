-- HOMECARE 360 trusted admin authorization foundation.
-- Admins are assigned only by a trusted operator through the Supabase SQL editor.
-- No client-side role assignment is allowed.

create or replace function public.is_homecare_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $function$
  select exists (
    select 1
    from public.user_roles ur
    where ur.user_id = (select auth.uid())
      and ur.role = 'admin'
  );
$function$;

revoke all on function public.is_homecare_admin() from public, anon;
grant execute on function public.is_homecare_admin() to authenticated;

drop policy if exists "admins review provider profiles" on public.provider_profiles;
create policy "admins review provider profiles"
  on public.provider_profiles for all to authenticated
  using ((select public.is_homecare_admin()))
  with check ((select public.is_homecare_admin()));
grant update (verification_status, provider_code)
  on public.provider_profiles to authenticated;

drop policy if exists "admins review provider credentials" on public.provider_credentials;
create policy "admins review provider credentials"
  on public.provider_credentials for all to authenticated
  using ((select public.is_homecare_admin()))
  with check ((select public.is_homecare_admin()));
grant update (review_status, reviewer_note, reviewed_at)
  on public.provider_credentials to authenticated;

drop policy if exists "admins manage bookings" on public.bookings;
create policy "admins manage bookings"
  on public.bookings for all to authenticated
  using ((select public.is_homecare_admin()))
  with check ((select public.is_homecare_admin()));
grant update (assigned_provider_id, status, quoted_amount, updated_at)
  on public.bookings to authenticated;

create or replace function public.protect_provider_review_fields()
returns trigger language plpgsql set search_path = ''
as $function$
begin
  if auth.uid() is not null and not (select public.is_homecare_admin()) then
    if new.verification_status is distinct from old.verification_status
       or new.provider_code is distinct from old.provider_code then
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
  if auth.uid() is not null and not (select public.is_homecare_admin()) then
    if new.review_status is distinct from old.review_status
       or new.reviewer_note is distinct from old.reviewer_note
       or new.reviewed_at is distinct from old.reviewed_at then
      raise exception 'Credential review fields are managed by authorized reviewers';
    end if;
  end if;
  return new;
end;
$function$;
