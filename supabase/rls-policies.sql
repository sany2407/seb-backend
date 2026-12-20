-- RLS policies — run in the Supabase SQL editor.
-- The backend uses the service_role key which bypasses RLS entirely,
-- so these policies are a safety net for direct client access.
-- They ensure users can only see and modify their own rows.

-- ============ profiles ============
create policy "profiles: owner only"
  on profiles for all
  using (id = auth.uid())
  with check (id = auth.uid());

-- ============ settings ============
create policy "settings: owner only"
  on settings for all
  using (user_id = auth.uid())
  with check (user_id = auth.uid());

-- ============ homes ============
create policy "homes: owner only"
  on homes for all
  using (owner_id = auth.uid())
  with check (owner_id = auth.uid());

-- ============ meters ============
create policy "meters: owner only"
  on meters for all
  using (owner_id = auth.uid())
  with check (owner_id = auth.uid());

-- ============ meter_readings ============
create policy "meter_readings: owner only"
  on meter_readings for all
  using (owner_id = auth.uid())
  with check (owner_id = auth.uid());

-- ============ eb_bills ============
create policy "eb_bills: owner only"
  on eb_bills for all
  using (owner_id = auth.uid())
  with check (owner_id = auth.uid());

-- ============ bill_splits (no owner column; access via bill) ============
create policy "bill_splits: via bill owner"
  on bill_splits for all
  using (
    exists (
      select 1 from eb_bills b
      where b.id = bill_splits.bill_id
        and b.owner_id = auth.uid()
    )
  );

-- ============ payments ============
create policy "payments: owner only"
  on payments for all
  using (owner_id = auth.uid())
  with check (owner_id = auth.uid());

-- ============ attachments ============
create policy "attachments: user only"
  on attachments for all
  using (user_id = auth.uid())
  with check (user_id = auth.uid());
