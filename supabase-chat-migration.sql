-- Run in Supabase SQL Editor if chat realtime needs to be configured manually.
create table if not exists public.chat_messages (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  body text not null check (char_length(trim(body)) between 1 and 4000),
  created_at timestamptz not null default now(),
  edited_at timestamptz
);
alter table public.chat_messages enable row level security;
grant usage on schema public to authenticated;
grant select, insert, update, delete on table public.chat_messages to authenticated;
revoke all on table public.chat_messages from anon;
drop policy if exists "Members can read team chat" on public.chat_messages;
create policy "Members can read team chat" on public.chat_messages for select to authenticated using (true);
drop policy if exists "Members can send as themselves" on public.chat_messages;
create policy "Members can send as themselves" on public.chat_messages for insert to authenticated with check (user_id = auth.uid());
drop policy if exists "Members can edit own chat messages" on public.chat_messages;
create policy "Members can edit own chat messages" on public.chat_messages for update to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());
drop policy if exists "Members can delete own chat messages" on public.chat_messages;
create policy "Members can delete own chat messages" on public.chat_messages for delete to authenticated using (user_id = auth.uid());
alter table public.chat_messages replica identity full;
do $$ begin
  alter publication supabase_realtime add table public.chat_messages;
exception when duplicate_object then null;
end $$;
create index if not exists chat_messages_created_at_idx on public.chat_messages(created_at desc);
notify pgrst, 'reload schema';
