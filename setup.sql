create table public.workshops (
  owner uuid primary key default auth.uid() references auth.users on delete cascade,
  name text not null,
  type text not null,
  phone text not null check (phone ~ '^[0-9]{8,15}$'),
  min_qty int not null check (min_qty > 0),
  approved boolean not null default false
);
create table public.products (
  id bigint generated always as identity primary key,
  owner uuid not null default auth.uid() references public.workshops on delete cascade,
  name text not null,
  image_url text not null
);
alter table public.workshops enable row level security;
alter table public.products enable row level security;

create policy "read workshops" on public.workshops for select using (approved or owner = auth.uid());
create policy "add own" on public.workshops for insert with check (owner = auth.uid());
create policy "edit own" on public.workshops for update using (owner = auth.uid());
-- المعمل ما يقدرش يوافق على نفسه
revoke insert, update on public.workshops from anon, authenticated;
grant insert (name, type, phone, min_qty), update (name, type, phone, min_qty) on public.workshops to authenticated;

create policy "read products" on public.products for select
  using (owner = auth.uid() or exists (select 1 from public.workshops w where w.owner = products.owner and w.approved));
create policy "add products" on public.products for insert with check (owner = auth.uid());
create policy "delete products" on public.products for delete using (owner = auth.uid());

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('products', 'products', true, 2097152, array['image/jpeg','image/png','image/webp']);
create policy "upload own images" on storage.objects for insert to authenticated
  with check (bucket_id = 'products' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "see own images" on storage.objects for select to authenticated
  using (bucket_id = 'products' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "delete own images" on storage.objects for delete to authenticated
  using (bucket_id = 'products' and (storage.foldername(name))[1] = auth.uid()::text);
