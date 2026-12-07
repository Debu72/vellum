-- Vellum Supabase Schema & Initial Seed
-- Run this script once in your Supabase Dashboard -> SQL Editor.

-- 1. Tables
create table if not exists public.exams (
  id text primary key,
  code text not null,
  name text not null,
  blurb text not null default '',
  accent_color text not null default '#2952cc',
  created_at timestamptz not null default now()
);

alter table public.exams add column if not exists accent_color text not null default '#2952cc';

create table if not exists public.papers (
  id text primary key,
  exam_id text not null references public.exams(id) on delete cascade,
  title text not null,
  year int not null,
  difficulty text not null check (difficulty in ('Easy', 'Moderate', 'Hard')),
  timer_mode text not null check (timer_mode in ('total', 'sectional')),
  duration_min int not null default 30,
  created_at timestamptz not null default now()
);

create table if not exists public.sections (
  id text primary key,
  paper_id text not null references public.papers(id) on delete cascade,
  name text not null,
  duration_min int not null default 10,
  sort_order int not null default 0
);

create table if not exists public.questions (
  id text primary key,
  paper_id text not null references public.papers(id) on delete cascade,
  section_id text not null,
  text text not null,
  image_url text,
  options jsonb not null,
  option_images jsonb,
  answer int not null,
  marks int not null default 1,
  sort_order int not null default 0
);

alter table public.questions add column if not exists image_url text;
alter table public.questions add column if not exists option_images jsonb;
alter table public.sections add column if not exists sort_order int not null default 0;
alter table public.questions add column if not exists sort_order int not null default 0;
alter table public.attempts add column if not exists answers jsonb not null default '{}'::jsonb;
alter table public.attempts add column if not exists sections jsonb not null default '[]'::jsonb;
alter table public.attempts add column if not exists reason text not null default 'manual';
alter table public.attempts add column if not exists duration_used int not null default 0;

create table if not exists public.attempts (
  id text primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  paper_id text not null references public.papers(id) on delete cascade,
  exam_id text not null,
  exam_name text not null,
  paper_title text not null,
  year int not null,
  difficulty text not null,
  submitted_at timestamptz not null default now(),
  reason text not null default 'manual',
  duration_used int not null default 0,
  total int not null,
  correct int not null,
  incorrect int not null,
  unattempted int not null,
  answers jsonb not null default '{}'::jsonb,
  sections jsonb not null default '[]'::jsonb
);

-- 2. Indexes
create index if not exists idx_papers_exam_id on public.papers(exam_id);
create index if not exists idx_sections_paper_id on public.sections(paper_id);
create index if not exists idx_questions_paper_id on public.questions(paper_id);
create index if not exists idx_attempts_user_id on public.attempts(user_id, submitted_at desc);

-- 3. Row Level Security
alter table public.exams enable row level security;
alter table public.papers enable row level security;
alter table public.sections enable row level security;
alter table public.questions enable row level security;
alter table public.attempts enable row level security;

drop policy if exists "Public read exams" on public.exams;
create policy "Public read exams" on public.exams for select to anon, authenticated using (true);
drop policy if exists "Admins manage exams" on public.exams;
create policy "Admins manage exams" on public.exams for all to authenticated
  using ((auth.jwt() -> 'user_metadata' ->> 'role') = 'admin')
  with check ((auth.jwt() -> 'user_metadata' ->> 'role') = 'admin');

drop policy if exists "Public read papers" on public.papers;
create policy "Public read papers" on public.papers for select to anon, authenticated using (true);
drop policy if exists "Admins manage papers" on public.papers;
create policy "Admins manage papers" on public.papers for all to authenticated
  using ((auth.jwt() -> 'user_metadata' ->> 'role') = 'admin')
  with check ((auth.jwt() -> 'user_metadata' ->> 'role') = 'admin');

drop policy if exists "Public read sections" on public.sections;
create policy "Public read sections" on public.sections for select to anon, authenticated using (true);
drop policy if exists "Admins manage sections" on public.sections;
create policy "Admins manage sections" on public.sections for all to authenticated
  using ((auth.jwt() -> 'user_metadata' ->> 'role') = 'admin')
  with check ((auth.jwt() -> 'user_metadata' ->> 'role') = 'admin');

drop policy if exists "Public read questions" on public.questions;
create policy "Public read questions" on public.questions for select to anon, authenticated using (true);
drop policy if exists "Admins manage questions" on public.questions;
create policy "Admins manage questions" on public.questions for all to authenticated
  using ((auth.jwt() -> 'user_metadata' ->> 'role') = 'admin')
  with check ((auth.jwt() -> 'user_metadata' ->> 'role') = 'admin');

drop policy if exists "Users read own attempts" on public.attempts;
create policy "Users read own attempts" on public.attempts for select to authenticated
  using (auth.uid() = user_id);
drop policy if exists "Users insert own attempts" on public.attempts;
create policy "Users insert own attempts" on public.attempts for insert to authenticated
  with check (auth.uid() = user_id);
drop policy if exists "Users delete own attempts" on public.attempts;
create policy "Users delete own attempts" on public.attempts for delete to authenticated
  using (auth.uid() = user_id);

-- 4. Initial Archive Data (optional starter seed)
insert into public.exams (id, code, name, blurb, accent_color) values
  ('gate-cs', 'GATE', 'GATE — Computer Science', 'Graduate Aptitude Test in Engineering. General aptitude, core computer science and engineering mathematics.', '#2952cc'),
  ('upsc-prelims', 'UPSC', 'UPSC — Civil Services Prelims', 'General Studies Paper I. History and culture paired with polity and economy.', '#c84b24'),
  ('cat', 'CAT', 'CAT — Quantitative & DI', 'Common Admission Test. Arithmetic, algebra and data interpretation under pressure.', '#1f7a4f'),
  ('neet', 'NEET', 'NEET — Biology', 'Cell biology and human physiology. Recall-heavy, precision-scored.', '#6d3fc0')
on conflict (id) do nothing;

insert into public.papers (id, exam_id, title, year, difficulty, timer_mode, duration_min) values
  ('gate-cs-2024', 'gate-cs', 'Full Length Paper', 2024, 'Hard', 'sectional', 50),
  ('gate-cs-2023', 'gate-cs', 'Full Length Paper', 2023, 'Moderate', 'total', 45),
  ('gate-cs-2022', 'gate-cs', 'Full Length Paper', 2022, 'Easy', 'total', 40),
  ('upsc-2024', 'upsc-prelims', 'GS Paper I', 2024, 'Hard', 'sectional', 20),
  ('upsc-2023', 'upsc-prelims', 'GS Paper I', 2023, 'Moderate', 'total', 20),
  ('upsc-2022', 'upsc-prelims', 'GS Paper I', 2022, 'Moderate', 'total', 20),
  ('cat-2024', 'cat', 'Sectional Test', 2024, 'Hard', 'sectional', 20),
  ('cat-2023', 'cat', 'Sectional Test', 2023, 'Moderate', 'total', 20),
  ('cat-2022', 'cat', 'Sectional Test', 2022, 'Easy', 'total', 18),
  ('neet-2024', 'neet', 'Biology Section', 2024, 'Moderate', 'sectional', 20),
  ('neet-2023', 'neet', 'Biology Section', 2023, 'Moderate', 'total', 20),
  ('neet-2022', 'neet', 'Biology Section', 2022, 'Easy', 'total', 18)
on conflict (id) do nothing;

-- Seed sections and questions for each paper
do $$
declare
  p record;
begin
  for p in select id from public.papers where exam_id = 'gate-cs' loop
    insert into public.sections (id, paper_id, name, duration_min, sort_order) values
      (p.id || '-ga', p.id, 'General Aptitude', 12, 0),
      (p.id || '-cs', p.id, 'Computer Science', 24, 1),
      (p.id || '-math', p.id, 'Mathematics', 14, 2)
    on conflict (id) do nothing;

    insert into public.questions (id, paper_id, section_id, text, options, answer, marks, sort_order) values
      (p.id || '-g1', p.id, p.id || '-ga', 'Choose the word that is most nearly opposite in meaning to OBSTINATE.', '["Flexible","Stubborn","Rigid","Adamant"]'::jsonb, 0, 1, 0),
      (p.id || '-g2', p.id, p.id || '-ga', 'What number should replace the question mark?   2, 6, 12, 20, 30, ?', '["36","40","42","44"]'::jsonb, 2, 1, 1),
      (p.id || '-g3', p.id, p.id || '-ga', 'A train 180 m long crosses a pole in 12 seconds. Its speed is', '["48 km/h","52 km/h","54 km/h","58 km/h"]'::jsonb, 2, 1, 2),
      (p.id || '-g4', p.id, p.id || '-ga', 'If 40% of a number is 128, the number is', '["280","300","320","340"]'::jsonb, 2, 1, 3),
      (p.id || '-g5', p.id, p.id || '-ga', 'Select the option that best completes the sentence: “The committee ___ divided in its opinion, and ___ members could not agree.”', '["was / its","were / their","was / their","were / its"]'::jsonb, 0, 1, 4),
      (p.id || '-g6', p.id, p.id || '-cs', 'The tightest upper bound on the time required to build a binary heap of n elements is', '["O(1)","O(log n)","O(n)","O(n log n)"]'::jsonb, 2, 1, 5),
      (p.id || '-g7', p.id, p.id || '-cs', 'Which data structure is used by the breadth-first search algorithm?', '["Stack","Queue","Priority queue","Hash table"]'::jsonb, 1, 1, 6),
      (p.id || '-g8', p.id, p.id || '-cs', 'The number of edges in a complete undirected graph with 9 vertices is', '["36","45","72","81"]'::jsonb, 0, 1, 7),
      (p.id || '-g9', p.id, p.id || '-cs', 'Which SQL clause is used to filter groups produced by GROUP BY?', '["WHERE","HAVING","ORDER BY","LIMIT"]'::jsonb, 1, 1, 8),
      (p.id || '-g10', p.id, p.id || '-cs', 'Which of the following is NOT a page replacement algorithm?', '["LRU","FIFO","Optimal","Round Robin"]'::jsonb, 3, 1, 9),
      (p.id || '-g11', p.id, p.id || '-cs', 'The worst-case time complexity of quicksort is', '["O(n)","O(n log n)","O(n²)","O(2ⁿ)"]'::jsonb, 2, 1, 10),
      (p.id || '-g12', p.id, p.id || '-math', 'The sum of the first 20 positive integers is', '["190","200","210","220"]'::jsonb, 2, 1, 11),
      (p.id || '-g13', p.id, p.id || '-math', 'Two numbers are in the ratio 3 : 5. If 9 is subtracted from each, the ratio becomes 12 : 23. The smaller number is', '["27","33","39","45"]'::jsonb, 1, 1, 12),
      (p.id || '-g14', p.id, p.id || '-math', 'A bag contains 4 red, 5 blue and 3 green balls. The probability that a ball drawn at random is NOT blue is', '["7/12","5/12","1/2","3/4"]'::jsonb, 0, 1, 13),
      (p.id || '-g15', p.id, p.id || '-math', 'The minimum value of f(x) = x² − 4x + 7 is', '["1","2","3","4"]'::jsonb, 2, 1, 14)
    on conflict (id) do nothing;
  end loop;

  for p in select id from public.papers where exam_id = 'upsc-prelims' loop
    insert into public.sections (id, paper_id, name, duration_min, sort_order) values
      (p.id || '-hist', p.id, 'History & Culture', 10, 0),
      (p.id || '-pol', p.id, 'Polity & Economy', 10, 1)
    on conflict (id) do nothing;

    insert into public.questions (id, paper_id, section_id, text, options, answer, marks, sort_order) values
      (p.id || '-u1', p.id, p.id || '-hist', 'The Battle of Plassey was fought in the year', '["1707","1757","1764","1857"]'::jsonb, 1, 1, 0),
      (p.id || '-u2', p.id, p.id || '-hist', 'Who founded the Servants of India Society in 1905?', '["Bal Gangadhar Tilak","Gopal Krishna Gokhale","Dadabhai Naoroji","Lala Lajpat Rai"]'::jsonb, 1, 1, 1),
      (p.id || '-u3', p.id, p.id || '-hist', 'The Indus Valley site of Lothal is located in present-day', '["Punjab","Gujarat","Rajasthan","Haryana"]'::jsonb, 1, 1, 2),
      (p.id || '-u4', p.id, p.id || '-pol', 'Which Article of the Constitution provides for the Right to Constitutional Remedies?', '["Article 19","Article 21","Article 32","Article 44"]'::jsonb, 2, 1, 3),
      (p.id || '-u5', p.id, p.id || '-pol', 'The Finance Commission is constituted under which Article?', '["Article 263","Article 280","Article 324","Article 356"]'::jsonb, 1, 1, 4),
      (p.id || '-u6', p.id, p.id || '-pol', 'The Repo Rate is the rate at which', '["RBI lends short-term funds to commercial banks","Commercial banks lend to the RBI","Banks lend to their best customers","The RBI prints currency"]'::jsonb, 0, 1, 5)
    on conflict (id) do nothing;
  end loop;

  for p in select id from public.papers where exam_id = 'cat' loop
    insert into public.sections (id, paper_id, name, duration_min, sort_order) values
      (p.id || '-quant', p.id, 'Quantitative Ability', 10, 0),
      (p.id || '-di', p.id, 'Data Interpretation', 10, 1)
    on conflict (id) do nothing;

    insert into public.questions (id, paper_id, section_id, text, options, answer, marks, sort_order) values
      (p.id || '-c1', p.id, p.id || '-quant', 'If x + 1/x = 3, then x² + 1/x² equals', '["5","7","9","11"]'::jsonb, 1, 1, 0),
      (p.id || '-c2', p.id, p.id || '-quant', 'A shopkeeper marks up an article by 40% and then offers a 25% discount. His profit percentage is', '["5%","10%","15%","15.5%"]'::jsonb, 0, 1, 1),
      (p.id || '-c3', p.id, p.id || '-quant', 'The sum of the roots of the equation 2x² − 8x + 6 = 0 is', '["2","3","4","6"]'::jsonb, 2, 1, 2),
      (p.id || '-c4', p.id, p.id || '-di', 'A company’s revenue rises by 20% in one year and falls by 20% the next. The net change over two years is', '["No change","2% decrease","4% decrease","4% increase"]'::jsonb, 2, 1, 3),
      (p.id || '-c5', p.id, p.id || '-di', 'A and B invest in a business in the ratio 3 : 2. If the annual profit is ₹5,000, A’s share is', '["₹2,000","₹2,500","₹3,000","₹3,500"]'::jsonb, 2, 1, 4),
      (p.id || '-c6', p.id, p.id || '-di', 'The average of five numbers is 27. When one number is removed, the average of the remaining four becomes 25. The removed number is', '["31","33","35","37"]'::jsonb, 2, 1, 5)
    on conflict (id) do nothing;
  end loop;

  for p in select id from public.papers where exam_id = 'neet' loop
    insert into public.sections (id, paper_id, name, duration_min, sort_order) values
      (p.id || '-cell', p.id, 'Cell Biology', 10, 0),
      (p.id || '-physio', p.id, 'Human Physiology', 10, 1)
    on conflict (id) do nothing;

    insert into public.questions (id, paper_id, section_id, text, options, answer, marks, sort_order) values
      (p.id || '-n1', p.id, p.id || '-cell', 'Which organelle is known as the powerhouse of the cell?', '["Ribosome","Mitochondrion","Golgi apparatus","Lysosome"]'::jsonb, 1, 1, 0),
      (p.id || '-n2', p.id, p.id || '-cell', 'During DNA replication, which enzyme unwinds the double helix?', '["Ligase","Polymerase","Helicase","Primase"]'::jsonb, 2, 1, 1),
      (p.id || '-n3', p.id, p.id || '-cell', 'Which blood group has no antigens on the surface of red blood cells?', '["A","B","AB","O"]'::jsonb, 3, 1, 2),
      (p.id || '-n4', p.id, p.id || '-physio', 'The structural and functional unit of the kidney is the', '["Neuron","Nephron","Alveolus","Villus"]'::jsonb, 1, 1, 3),
      (p.id || '-n5', p.id, p.id || '-physio', 'Which vitamin is synthesised in human skin on exposure to sunlight?', '["Vitamin A","Vitamin B12","Vitamin C","Vitamin D"]'::jsonb, 3, 1, 4),
      (p.id || '-n6', p.id, p.id || '-physio', 'The number of chromosomes in a normal human somatic cell is', '["23","44","46","48"]'::jsonb, 2, 1, 5)
    on conflict (id) do nothing;
  end loop;
end $$;
