-- 1. Tabel photos
create table if not exists public.photos (
  id uuid primary key default gen_random_uuid(),
  title text,
  image_url text not null,
  storage_path text,
  created_at timestamptz not null default now()
);

-- 2. Aktifkan Row Level Security (RLS)
alter table public.photos enable row level security;

drop policy if exists "Allow public read photos" on public.photos;
create policy "Allow public read photos"
  on public.photos for select
  using (true);

drop policy if exists "Allow public insert photos" on public.photos;
create policy "Allow public insert photos"
  on public.photos for insert
  with check (true);

-- 3. Aktifkan Realtime untuk tabel photos
alter publication supabase_realtime add table public.photos;

-- 4. Buat bucket storage 'photos'
insert into storage.buckets (id, name, public)
values ('photos', 'photos', true)
on conflict (id) do nothing;

drop policy if exists "Allow public read bucket photos" on storage.objects;
create policy "Allow public read bucket photos"
  on storage.objects for select
  using (bucket_id = 'photos');

drop policy if exists "Allow public upload bucket photos" on storage.objects;
create policy "Allow public upload bucket photos"
  on storage.objects for insert
  with check (bucket_id = 'photos');
