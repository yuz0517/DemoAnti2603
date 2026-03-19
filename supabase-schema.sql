-- public.profiles 테이블 생성 (auth.users와 1:1 연결)
create table public.profiles (
  id uuid references auth.users not null primary key,
  email text not null,
  full_name text,
  avatar_url text,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null,
  updated_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- RLS (Row Level Security) 활성화
alter table public.profiles enable row level security;

-- 누구나 프로필을 조회할 수 있도록 허용
create policy "Public profiles are viewable by everyone." on public.profiles
  for select using (true);

-- 사용자가 자신의 프로필만 생성할 수 있도록 허용
create policy "Users can insert their own profile." on public.profiles
  for insert with check (auth.uid() = id);

-- 사용자가 자신의 프로필만 수정할 수 있도록 허용
create policy "Users can update own profile." on public.profiles
  for update using (auth.uid() = id);

-- 사용자 가입 시 profiles 테이블에 자동 추가하는 트리거 함수
create or replace function public.handle_new_user()
returns trigger as $$
begin
  insert into public.profiles (id, email, full_name, avatar_url)
  values (
    new.id,
    new.email,
    new.raw_user_meta_data->>'full_name',
    new.raw_user_meta_data->>'avatar_url'
  );
  return new;
end;
$$ language plpgsql security definer;

-- auth.users 테이블에 insert 발생 시 트리거 실행
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

-- DemoBoard 게시글(posts) 테이블 기초 스키마 (필요 시 주석 해제하여 사용)
/*
create table public.posts (
  id uuid default gen_random_uuid() primary key,
  author_id uuid references public.profiles(id) not null,
  title text not null,
  content text not null,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null,
  updated_at timestamp with time zone default timezone('utc'::text, now()) not null
);

alter table public.posts enable row level security;

create policy "Posts are viewable by everyone." on public.posts
  for select using (true);

create policy "Users can insert their own posts." on public.posts
  for insert with check (auth.uid() = author_id);

create policy "Users can update their own posts." on public.posts
  for update using (auth.uid() = author_id);
  
create policy "Users can delete their own posts." on public.posts
  for delete using (auth.uid() = author_id);
*/
