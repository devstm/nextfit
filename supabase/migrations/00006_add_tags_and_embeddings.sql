-- Add embedding column to trainer_profiles
alter table
  public.trainer_profiles
add
  column if not exists embedding vector(1536);

-- Create tags table
create table if not exists public.tags (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  is_official boolean default false,
  created_by uuid references auth.users(id) on delete
  set
    null,
    created_at timestamptz not null default now()
);

-- RLS for tags
alter table
  public.tags enable row level security;

-- Policy: Everyone can view tags
create policy "Everyone can view tags" on public.tags for
select
  using (true);

-- Policy: Authenticated users can create tags
create policy "Authenticated users can create tags" on public.tags for
insert
  to authenticated with check (auth.uid() = created_by);

-- Create trainer_tags junction table
create table if not exists public.trainer_tags (
  trainer_id uuid references public.trainer_profiles(id) on delete cascade,
  tag_id uuid references public.tags(id) on delete cascade,
  primary key (trainer_id, tag_id)
);

-- RLS for trainer_tags
alter table
  public.trainer_tags enable row level security;

-- Policy: Everyone can view trainer_tags
create policy "Everyone can view trainer_tags" on public.trainer_tags for
select
  using (true);

-- Policy: Trainers can manage their own tags
create policy "Trainers can manage their own tags" on public.trainer_tags for all to authenticated using (
  exists (
    select
      1
    from
      public.trainer_profiles
    where
      id = trainer_tags.trainer_id
      and user_id = auth.uid()
  )
);

-- Create function to combine trainer info for embedding
create
or replace function public.get_trainer_embedding_text(trainer_id uuid) returns text language plpgsql stable as $ $ declare t_row public.trainer_profiles;

tags_text text;

begin
select
  * into t_row
from
  public.trainer_profiles
where
  id = trainer_id;

if not found then return null;

end if;

select
  string_agg(t.name, ' ') into tags_text
from
  public.trainer_tags tt
  join public.tags t on t.id = tt.tag_id
where
  tt.trainer_id = trainer_id
  and t.is_official = true;

-- Use concat_ws to join fields with space separator, handling nulls gracefully
return concat_ws(' ', t_row.display_name, t_row.bio, tags_text);

end;

$ $;