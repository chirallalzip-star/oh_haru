-- 오하루 뽀뽀 대작전: 모두의 순위표
create table public.scores (
  id bigint generated always as identity primary key,
  name text not null check (char_length(name) between 1 and 10),
  score int not null check (score between 0 and 3000),
  kisses int not null default 0 check (kisses between 0 and 200),
  created_at timestamptz not null default now()
);
create index scores_rank on public.scores (score desc, created_at);

alter table public.scores enable row level security;
-- 누구나 순위표를 볼 수 있어요
create policy "anyone can read" on public.scores for select to anon using (true);
-- 누구나 새 기록을 남길 수 있지만, 고치거나 지울 수는 없어요
create policy "anyone can add" on public.scores for insert to anon with check (true);
