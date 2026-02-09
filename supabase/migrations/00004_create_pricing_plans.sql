-- Create pricing plans table for landing page
create table public.pricing_plans (
  id              uuid primary key default gen_random_uuid(),
  name            text not null unique,
  display_name    text not null,
  description     text,
  price_monthly   numeric(10,2) not null check (price_monthly >= 0),
  price_yearly    numeric(10,2) check (price_yearly >= 0),
  currency        text not null default 'USD' check (char_length(currency) = 3),
  features        jsonb not null default '[]',
  is_popular      boolean not null default false,
  sort_order      integer not null default 0,
  is_active       boolean not null default true,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now()
);

-- Index
create index idx_pricing_plans_active on public.pricing_plans(sort_order) where is_active = true;

-- Auto-update updated_at (reuse existing trigger function from migration 00001)
create trigger set_pricing_plans_updated_at
  before update on public.pricing_plans
  for each row
  execute function public.handle_updated_at();

-- RLS (public content, readable by anyone)
alter table public.pricing_plans enable row level security;

create policy "Anyone can view pricing plans"
  on public.pricing_plans for select
  to anon, authenticated
  using (true);
