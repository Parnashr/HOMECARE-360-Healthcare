-- Allow trusted HOMECARE admins to review files in the private credential bucket.
drop policy if exists "HOMECARE admins can review provider certificates" on storage.objects;
create policy "HOMECARE admins can review provider certificates"
on storage.objects for select to authenticated
using (bucket_id = 'provider-credentials' and (select private.is_homecare_admin()));
