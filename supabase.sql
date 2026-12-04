create table if not exists public.checklist_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  title text not null default '체크리스트',
  items jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.checklist_state enable row level security;

grant select, insert, update, delete on table public.checklist_state to authenticated;

create policy "Users can read own checklist"
on public.checklist_state for select to authenticated
using ((select auth.uid()) = user_id);

create policy "Users can insert own checklist"
on public.checklist_state for insert to authenticated
with check ((select auth.uid()) = user_id);

create policy "Users can update own checklist"
on public.checklist_state for update to authenticated
using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);

create policy "Users can delete own checklist"
on public.checklist_state for delete to authenticated
using ((select auth.uid()) = user_id);
