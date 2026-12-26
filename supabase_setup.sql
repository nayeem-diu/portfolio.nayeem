-- YOUR_ADMIN_EMAIL এর জায়গায় নিজের admin email বসান (৩ জায়গায়), তারপর SQL Editor-এ Run করুন
create table public.reviews (
  id bigint generated always as identity primary key,
  name text not null check (char_length(name) <= 100),
  role text check (char_length(role) <= 50),
  rating int not null check (rating between 1 and 5),
  message text check (char_length(message) <= 1000),
  tags text[] not null default '{}',
  photo text check (photo is null or (photo like 'data:image/jpeg;base64,%' and char_length(photo) < 100000)),
  status text not null default 'pending' check (status in ('pending', 'approved')),
  created_at timestamptz not null default now()
);

alter table public.reviews enable row level security;

grant select, insert on public.reviews to anon;
grant select, insert, update, delete on public.reviews to authenticated;

create policy "anyone can submit pending" on public.reviews
  for insert to anon, authenticated with check (status = 'pending');

create policy "anyone can read approved" on public.reviews
  for select to anon, authenticated using (status = 'approved');

create policy "admin reads all" on public.reviews
  for select to authenticated using ((auth.jwt() ->> 'email') = 'info.ishtiaque@gmail.com');

create policy "admin updates" on public.reviews
  for update to authenticated using ((auth.jwt() ->> 'email') = 'info.ishtiaque@gmail.com');

create policy "admin deletes" on public.reviews
  for delete to authenticated using ((auth.jwt() ->> 'email') = 'info.ishtiaque@gmail.com');
