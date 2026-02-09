-- Allow anonymous users to view available and verified trainer profiles
-- Required for the public landing page trainer showcase section
create policy "Anonymous users can view available verified trainers"
  on public.trainer_profiles for select
  to anon
  using (is_available = true and is_verified = true);
