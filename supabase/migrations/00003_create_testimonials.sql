-- Create testimonials table for landing page social proof
create table public.testimonials (
  id                uuid primary key default gen_random_uuid(),
  author_name       text not null,
  author_role       text,
  author_avatar_url text,
  content           text not null,
  rating            integer not null check (rating >= 1 and rating <= 5),
  is_featured       boolean not null default false,
  trainer_id        uuid references public.trainer_profiles(id) on delete set null,
  created_at        timestamptz not null default now()
);

-- Indexes
create index idx_testimonials_featured on public.testimonials(is_featured) where is_featured = true;
create index idx_testimonials_rating on public.testimonials(rating desc);

-- RLS (public content, readable by anyone including anonymous visitors)
alter table public.testimonials enable row level security;

create policy "Anyone can view testimonials"
  on public.testimonials for select
  to anon, authenticated
  using (true);
