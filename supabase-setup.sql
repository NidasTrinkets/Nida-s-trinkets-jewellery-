-- Run this entire script in Supabase > SQL Editor > New query.
create extension if not exists pgcrypto;
create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  product_code text unique not null,
  name text not null,
  price numeric(12,2) not null default 0,
  category text not null default 'New Arrivals',
  description text default '',
  image_urls text[] not null default '{}',
  is_published boolean not null default false,
  created_at timestamptz not null default now()
);
alter table public.products enable row level security;
drop policy if exists "Public can view published products" on public.products;
create policy "Public can view published products" on public.products for select using (is_published = true or auth.role() = 'authenticated');
drop policy if exists "Authenticated owners manage products" on public.products;
create policy "Authenticated owners manage products" on public.products for all to authenticated using (true) with check (true);
insert into storage.buckets (id,name,public,file_size_limit,allowed_mime_types)
values ('product-images','product-images',true,10485760,array['image/jpeg','image/png','image/webp'])
on conflict (id) do update set public=true;
drop policy if exists "Public can view product images" on storage.objects;
create policy "Public can view product images" on storage.objects for select using (bucket_id='product-images');
drop policy if exists "Authenticated owners upload product images" on storage.objects;
create policy "Authenticated owners upload product images" on storage.objects for insert to authenticated with check (bucket_id='product-images');
drop policy if exists "Authenticated owners update product images" on storage.objects;
create policy "Authenticated owners update product images" on storage.objects for update to authenticated using (bucket_id='product-images') with check (bucket_id='product-images');
drop policy if exists "Authenticated owners delete product images" on storage.objects;
create policy "Authenticated owners delete product images" on storage.objects for delete to authenticated using (bucket_id='product-images');
