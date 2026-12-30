-- DESI AUX schema starter. Review and enable RLS before production.
create extension if not exists pgcrypto;

create table if not exists public.artists (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  created_at timestamptz not null default now()
);
create table if not exists public.genres (
  id uuid primary key default gen_random_uuid(),
  name text not null unique
);
create table if not exists public.languages (
  id uuid primary key default gen_random_uuid(),
  name text not null unique
);
create table if not exists public.songs (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  artist_id uuid references public.artists(id) on delete set null,
  album text,
  language text,
  genre text,
  duration_seconds integer check (duration_seconds > 0),
  artwork_url text,
  provider text,
  provider_track_id text,
  official_url text,
  hook_start_seconds integer not null default 0 check (hook_start_seconds >= 0),
  energy smallint not null default 5 check (energy between 1 and 10),
  explicit boolean not null default false,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);
create table if not exists public.playlists (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete cascade,
  title text not null,
  description text,
  is_public boolean not null default false,
  created_at timestamptz not null default now()
);
create table if not exists public.playlist_songs (
  playlist_id uuid references public.playlists(id) on delete cascade,
  song_id uuid references public.songs(id) on delete cascade,
  position integer not null default 0,
  primary key (playlist_id, song_id)
);
create table if not exists public.favourites (
  user_id uuid references auth.users(id) on delete cascade,
  song_id uuid references public.songs(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (user_id, song_id)
);
create table if not exists public.listening_history (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete cascade,
  song_id uuid references public.songs(id) on delete cascade,
  played_at timestamptz not null default now()
);
create table if not exists public.party_sessions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete set null,
  party_type text,
  languages text[] not null default '{}',
  mood text,
  duration_minutes integer,
  settings jsonb not null default '{}',
  created_at timestamptz not null default now()
);
create table if not exists public.song_timestamps (
  song_id uuid primary key references public.songs(id) on delete cascade,
  hook_start_seconds integer not null default 0,
  verified_source text,
  updated_at timestamptz not null default now()
);

-- Enable RLS. Add explicit policies before connecting user-facing queries.
alter table public.artists enable row level security;
alter table public.genres enable row level security;
alter table public.languages enable row level security;
alter table public.songs enable row level security;
alter table public.playlists enable row level security;
alter table public.playlist_songs enable row level security;
alter table public.favourites enable row level security;
alter table public.listening_history enable row level security;
alter table public.party_sessions enable row level security;
alter table public.song_timestamps enable row level security;

-- Public read policies for curated catalogue tables only.
create policy "read active songs" on public.songs for select using (is_active = true);
create policy "read artists" on public.artists for select using (true);
create policy "read genres" on public.genres for select using (true);
create policy "read languages" on public.languages for select using (true);
