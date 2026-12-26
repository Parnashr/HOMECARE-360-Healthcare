-- Admin audit visibility and immutable status-change trail.
revoke all on table public.booking_events from anon;
revoke all on table public.booking_events from authenticated;
grant select on table public.booking_events to authenticated;

drop policy if exists "admins read booking audit events" on public.booking_events;
create policy "admins read booking audit events"
  on public.booking_events for select to authenticated
  using ((select private.is_homecare_admin()));

create or replace function private.log_booking_status_change()
returns trigger
language plpgsql
security definer
set search_path = ''
as $function$
begin
  if new.status is distinct from old.status then
    insert into public.booking_events (booking_id, actor_user_id, event_type, description)
    values (
      new.id,
      (select auth.uid()),
      'status_changed',
      pg_catalog.format('Booking status changed from %s to %s', old.status, new.status)
    );
  end if;
  return new;
end;
$function$;

revoke all on function private.log_booking_status_change() from public, anon, authenticated;
drop trigger if exists trg_log_booking_status_change on public.bookings;
create trigger trg_log_booking_status_change
after update of status on public.bookings
for each row execute function private.log_booking_status_change();

-- Consolidate participant and admin read access into one permissive SELECT policy.
drop policy if exists "admins read booking audit events" on public.booking_events;
drop policy if exists "booking participants read events" on public.booking_events;
create policy "participants and admins read booking events"
  on public.booking_events for select to authenticated
  using (
    (select private.is_homecare_admin())
    or exists (
      select 1 from public.bookings b
      where b.id = booking_events.booking_id
        and (
          b.patient_user_id = (select auth.uid())
          or exists (
            select 1 from public.provider_profiles p
            where p.id = b.assigned_provider_id
              and p.user_id = (select auth.uid())
          )
        )
    )
  );
