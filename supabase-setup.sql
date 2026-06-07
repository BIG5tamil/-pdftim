-- ══════════════════════════════════════════
-- PDFTim — Supabase Database Setup
-- Run this in Supabase > SQL Editor
-- ══════════════════════════════════════════

-- 1. USERS TABLE
create table if not exists public.users (
  id uuid references auth.users on delete cascade primary key,
  email text,
  full_name text,
  plan text default 'free',          -- 'free' or 'pro'
  files_used_today integer default 0,
  last_reset_date text,              -- 'YYYY-MM-DD'
  razorpay_payment_id text,
  razorpay_subscription_id text,
  pro_since timestamptz,
  pro_until timestamptz,             -- for monthly tracking
  created_at timestamptz default now()
);

-- 2. Row Level Security (RLS)
alter table public.users enable row level security;

-- Users can only see/edit their own row
create policy "Users can view own profile"
  on public.users for select
  using (auth.uid() = id);

create policy "Users can update own profile"
  on public.users for update
  using (auth.uid() = id);

create policy "Users can insert own profile"
  on public.users for insert
  with check (auth.uid() = id);

-- 3. AUTO-CREATE USER ROW on signup
create or replace function public.handle_new_user()
returns trigger as $$
begin
  insert into public.users (id, email, full_name)
  values (
    new.id,
    new.email,
    new.raw_user_meta_data->>'full_name'
  );
  return new;
end;
$$ language plpgsql security definer;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

-- 4. USAGE LOGS TABLE (optional - for analytics)
create table if not exists public.usage_logs (
  id uuid default gen_random_uuid() primary key,
  user_id uuid references public.users(id) on delete cascade,
  tool text not null,
  file_size_bytes bigint,
  created_at timestamptz default now()
);

alter table public.usage_logs enable row level security;
create policy "Users can insert own logs"
  on public.usage_logs for insert
  with check (auth.uid() = user_id);

-- ══════════════════════════════════════════
-- Supabase Auth Settings (do in dashboard):
-- Authentication > Providers:
--   ✅ Enable Email
--   ✅ Enable Google (add OAuth credentials)
-- Authentication > URL Configuration:
--   Site URL: https://yourdomain.com
--   Redirect URLs: https://yourdomain.com/*
-- ══════════════════════════════════════════
