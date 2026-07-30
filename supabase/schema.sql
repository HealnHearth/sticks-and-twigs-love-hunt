-- Run this once in the Supabase SQL editor.
create extension if not exists pgcrypto;

create table if not exists public.applications (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  name text not null,
  age integer not null check (age >= 18 and age <= 120),
  country text not null,
  occupation text not null,
  instagram text,
  about text not null,
  passion text not null,
  ideal_relationship text not null,
  green_flags text not null,
  working_on text not null,
  conflict text not null,
  loved text not null,
  saturday text not null,
  lesson text not null,
  future text not null,
  photo_paths text[] not null default '{}',
  voice_note_path text,
  status text not null default 'new' check (status in ('new','reviewing','shortlisted','closed'))
);
alter table public.applications enable row level security;
create policy "Public can submit applications" on public.applications for insert to anon with check (true);
-- Deliberately no public select policy: applications remain private.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('application-media','application-media',false,26214400,array['image/jpeg','image/png','image/webp','audio/mpeg','audio/wav','audio/mp4','audio/ogg','audio/webm'])
on conflict (id) do nothing;
create policy "Public can upload application media" on storage.objects for insert to anon with check (bucket_id = 'application-media');
-- Do not create public read policies; review media in the Supabase dashboard.
