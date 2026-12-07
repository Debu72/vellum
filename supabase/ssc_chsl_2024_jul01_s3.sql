-- SSC CHSL 2024 Tier I (01/07/2024, 2:30 PM - 3:30 PM — Shift 3)
-- Run this script in your Supabase Dashboard -> SQL Editor.

alter table public.exams add column if not exists accent_color text not null default '#2952cc';
alter table public.sections add column if not exists sort_order int not null default 0;
alter table public.questions add column if not exists image_url text;
alter table public.questions add column if not exists options jsonb not null default '[]'::jsonb;
alter table public.questions add column if not exists option_images jsonb;
alter table public.questions add column if not exists answer int not null default 0;
alter table public.questions add column if not exists marks int not null default 1;
alter table public.questions add column if not exists sort_order int not null default 0;

grant usage on schema public to anon, authenticated;
grant select on public.exams, public.papers, public.sections, public.questions to anon, authenticated;
grant all on public.exams, public.papers, public.sections, public.questions, public.attempts to authenticated;

alter table public.exams enable row level security;
alter table public.papers enable row level security;
alter table public.sections enable row level security;
alter table public.questions enable row level security;

drop policy if exists "Public read exams" on public.exams;
create policy "Public read exams" on public.exams for select to anon, authenticated using (true);
drop policy if exists "Public read papers" on public.papers;
create policy "Public read papers" on public.papers for select to anon, authenticated using (true);
drop policy if exists "Public read sections" on public.sections;
create policy "Public read sections" on public.sections for select to anon, authenticated using (true);
drop policy if exists "Public read questions" on public.questions;
create policy "Public read questions" on public.questions for select to anon, authenticated using (true);

insert into public.exams (id, code, name, blurb, accent_color) values
  (
    'ssc-chsl',
    'SSC CHSL',
    'SSC CHSL — Combined Higher Secondary Level',
    'Staff Selection Commission Combined Higher Secondary Level (Tier I). English Language, General Intelligence, Quantitative Aptitude and General Awareness.',
    '#0e7490'
  )
on conflict (id) do update set
  code = excluded.code,
  name = excluded.name,
  blurb = excluded.blurb,
  accent_color = excluded.accent_color;

insert into public.papers (id, exam_id, title, year, difficulty, timer_mode, duration_min) values
  (
    'ssc-chsl-2024-jul01-s3',
    'ssc-chsl',
    'Tier I — 01 July 2024 (Shift 3)',
    2024,
    'Moderate',
    'total',
    60
  )
on conflict (id) do update set
  title = excluded.title,
  year = excluded.year,
  difficulty = excluded.difficulty,
  timer_mode = excluded.timer_mode,
  duration_min = excluded.duration_min;

delete from public.questions where paper_id = 'ssc-chsl-2024-jul01-s3';
delete from public.sections where paper_id = 'ssc-chsl-2024-jul01-s3';

insert into public.sections (id, paper_id, name, duration_min, sort_order) values
  ('00000000-0000-4000-8000-000000000301', 'ssc-chsl-2024-jul01-s3', 'English Language', 15, 0),
  ('00000000-0000-4000-8000-000000000302', 'ssc-chsl-2024-jul01-s3', 'General Intelligence', 15, 1),
  ('00000000-0000-4000-8000-000000000303', 'ssc-chsl-2024-jul01-s3', 'Quantitative Aptitude', 15, 2),
  ('00000000-0000-4000-8000-000000000304', 'ssc-chsl-2024-jul01-s3', 'General Awareness', 15, 3);

insert into public.questions (id, paper_id, section_id, text, image_url, options, option_images, answer, marks, sort_order) values
-- ============================================================================
-- Section 1: English Language (Q1 - Q25)
-- ============================================================================
('10000000-0000-4000-8000-000000000301', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'The following sentence has an error in its tense. Identify the error and select the correct sentence from the options.' || E'\n' || 'If you had apprised me about your problem earlier, I would have allow you to go.',
 null, '["If you had apprised me about your problem earlier, I would have allowed you to go.", "If you apprised me about your problem earlier, I would have allowed you to go.", "If you had apprised me about your problem earlier, I would allow you to go.", "If you can apprise me about your problem earlier, I would have allowed you to go."]'::jsonb, null, 0, 1, 0),

('10000000-0000-4000-8000-000000000302', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the option with the correct use of article(s).',
 null, '["She kept lot of rules in her life, due to which she is flourishing today.", "She kept an lot of rules in her life, due to which she is flourishing today.", "She kept a lot of rules in her life, due to which she is flourishing today.", "She kept the lot of rules in her life, due to which she is flourishing today."]'::jsonb, null, 2, 1, 1),

('10000000-0000-4000-8000-000000000303', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'The following sentence has been divided into parts. One of them may contain an error. Select the part that contains the error from the given options. If you don''t find any error, mark ''No error'' as your answer.' || E'\n' || 'The project was completed / more quicker / than expected.',
 null, '["No error", "more quicker", "The project was completed", "than expected"]'::jsonb, null, 1, 1, 2),

('10000000-0000-4000-8000-000000000304', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'There is an error in the given sentence. From the options given, identify the sentence that corrects the error to make it a grammatically accurate sentence.' || E'\n' || 'Harmit is not innocent such as Uday.',
 null, '["Harmit is not as innocent more than Uday.", "Harmit is not as much as innocent as Uday.", "Harmit is not as innocent as Uday.", "Harmit is not innocent than Uday."]'::jsonb, null, 2, 1, 3),

('10000000-0000-4000-8000-000000000305', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the most appropriate option to fill in blank no. 1.' || E'\n' || '' || E'\n' || 'Comprehension: In the following passage, some words have been deleted. Read the passage carefully and select the most appropriate option to fill in each blank.' || E'\n' || '' || E'\n' || 'Many parents think of overweight children as ''cute'' and cuddly. However, obesity must not be (1)________ as a healthy sign. (2)________ obese children grow up, they will be more prone (3)________ health problems like high blood pressure (4)________ diabetes. Today, overweight children are becoming a common (5)________ in many countries.',
 null, '["saw", "seen", "see", "seeing"]'::jsonb, null, 1, 1, 4),

('10000000-0000-4000-8000-000000000306', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the most appropriate option to fill in blank no. 2.' || E'\n' || '' || E'\n' || 'Comprehension: In the following passage, some words have been deleted. Read the passage carefully and select the most appropriate option to fill in each blank.' || E'\n' || '' || E'\n' || 'Many parents think of overweight children as ''cute'' and cuddly. However, obesity must not be (1)________ as a healthy sign. (2)________ obese children grow up, they will be more prone (3)________ health problems like high blood pressure (4)________ diabetes. Today, overweight children are becoming a common (5)________ in many countries.',
 null, '["When", "Who", "What", "Where"]'::jsonb, null, 0, 1, 5),

('10000000-0000-4000-8000-000000000307', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the most appropriate option to fill in blank no. 3.' || E'\n' || '' || E'\n' || 'Comprehension: In the following passage, some words have been deleted. Read the passage carefully and select the most appropriate option to fill in each blank.' || E'\n' || '' || E'\n' || 'Many parents think of overweight children as ''cute'' and cuddly. However, obesity must not be (1)________ as a healthy sign. (2)________ obese children grow up, they will be more prone (3)________ health problems like high blood pressure (4)________ diabetes. Today, overweight children are becoming a common (5)________ in many countries.',
 null, '["to", "in", "at", "on"]'::jsonb, null, 0, 1, 6),

('10000000-0000-4000-8000-000000000308', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the most appropriate option to fill in blank no. 4.' || E'\n' || '' || E'\n' || 'Comprehension: In the following passage, some words have been deleted. Read the passage carefully and select the most appropriate option to fill in each blank.' || E'\n' || '' || E'\n' || 'Many parents think of overweight children as ''cute'' and cuddly. However, obesity must not be (1)________ as a healthy sign. (2)________ obese children grow up, they will be more prone (3)________ health problems like high blood pressure (4)________ diabetes. Today, overweight children are becoming a common (5)________ in many countries.',
 null, '["neither", "or", "nor", "never"]'::jsonb, null, 1, 1, 7),

('10000000-0000-4000-8000-000000000309', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the most appropriate option to fill in blank no. 5.' || E'\n' || '' || E'\n' || 'Comprehension: In the following passage, some words have been deleted. Read the passage carefully and select the most appropriate option to fill in each blank.' || E'\n' || '' || E'\n' || 'Many parents think of overweight children as ''cute'' and cuddly. However, obesity must not be (1)________ as a healthy sign. (2)________ obese children grow up, they will be more prone (3)________ health problems like high blood pressure (4)________ diabetes. Today, overweight children are becoming a common (5)________ in many countries.',
 null, '["sight", "might", "light", "tight"]'::jsonb, null, 0, 1, 8),

('10000000-0000-4000-8000-000000000310', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the most appropriate option that can substitute the underlined segment in the given sentence.' || E'\n' || 'Riding a horse was [a piece of cake] for him.',
 null, '["an everyday affair", "a very easy task", "confusing work", "a very difficult task"]'::jsonb, null, 1, 1, 9),

('10000000-0000-4000-8000-000000000311', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the most appropriate meaning of the given idiom.' || E'\n' || 'Blowing smoke',
 null, '["To tease someone relentlessly", "To hide something", "To burn something important", "To lie to perplex others"]'::jsonb, null, 3, 1, 10),

('10000000-0000-4000-8000-000000000312', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the most appropriate ANTONYM of the underlined word in the given sentence.' || E'\n' || 'It is no exaggeration to say the Hussain Sagar Lake is an [integral] element of Hyderabad and Hyderabad''s history.',
 null, '["essential", "total", "extra", "minor"]'::jsonb, null, 3, 1, 11),

('10000000-0000-4000-8000-000000000313', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the most appropriate ANTONYM of the underlined word in the given sentence.' || E'\n' || 'His opponents viewed him as stubborn, dogmatic, and [inflexible].',
 null, '["Dishonest", "Biased", "Careless", "Amenable"]'::jsonb, null, 3, 1, 12),

('10000000-0000-4000-8000-000000000314', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the INCORRECTLY spelt word.',
 null, '["Foresee", "Rebuke", "Seize", "Dissappoint"]'::jsonb, null, 3, 1, 13),

('10000000-0000-4000-8000-000000000315', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the option that will most suitably substitute the underlined part of the given sentence.' || E'\n' || 'He was not happy [until he gave up his job and live] as a fakir in the forests.',
 null, '["unless he gave up his job and lives", "until he gave up his job and lived", "until he gave up his job and lives", "until he gives up his job and lived"]'::jsonb, null, 1, 1, 14),

('10000000-0000-4000-8000-000000000316', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the most appropriate ANTONYM of the word ''bold'' in the given sentence.' || E'\n' || 'A person can be friendly, timid, clever, or fearless based on the context of the situation.',
 null, '["friendly", "clever", "timid", "fearless"]'::jsonb, null, 2, 1, 15),

('10000000-0000-4000-8000-000000000317', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the INCORRECTLY spelt word in the given sentence.' || E'\n' || '''Vande Mataram'', a poignant poem, is obviously and indisputebly the premier national song of India.',
 null, '["Obviously", "Premier", "Indisputebly", "Poignant"]'::jsonb, null, 2, 1, 16),

('10000000-0000-4000-8000-000000000318', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the most appropriate homonyms from the given alternatives to fill in the blanks.' || E'\n' || 'He ________ imitate the playful movement of the ________.' || E'\n' || 'Alternatives:' || E'\n' || 'A. does (female deer)' || E'\n' || 'B. does' || E'\n' || 'C. dose',
 null, '["C, B", "B, A", "A, B", "A, C"]'::jsonb, null, 1, 1, 17),

('10000000-0000-4000-8000-000000000319', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the most appropriate option that can substitute the underlined segment in the given sentence.' || E'\n' || 'Dhruv''s [anger blazed of] uncontrollably.',
 null, '["anger blazed onwards", "anger blazed after", "anger blazed up", "anger blazed into"]'::jsonb, null, 2, 1, 18),

('10000000-0000-4000-8000-000000000320', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the most appropriate option to substitute the underlined segment in the following sentence.' || E'\n' || 'The company [do not broke] the law at any time.',
 null, '["do not brakes", "did not breaking", "did not broken", "does not break"]'::jsonb, null, 3, 1, 19),

('10000000-0000-4000-8000-000000000321', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the most appropriate homonym to fill in the blank.' || E'\n' || 'Sonu eats ________ like a rabbit.',
 null, '["karat", "carrot", "carat", "caret"]'::jsonb, null, 1, 1, 20),

('10000000-0000-4000-8000-000000000322', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the most appropriate option that can best replace the bracketed word to fill in the blank.' || E'\n' || 'His ________ stature was not a measure of his overall personality. (scrawny)',
 null, '["muscular", "thin", "keen", "sickly"]'::jsonb, null, 1, 1, 21),

('10000000-0000-4000-8000-000000000323', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the most appropriate option that can substitute the underlined word in the given sentence.' || E'\n' || 'The family was saved from the burning building by the [brave] firefighter.',
 null, '["fearless", "unafraid", "timid", "cowardly"]'::jsonb, null, 0, 1, 22),

('10000000-0000-4000-8000-000000000324', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the most appropriate synonym of the given word.' || E'\n' || 'Respect',
 null, '["Honour", "Disrespect", "Attend", "Invalidate"]'::jsonb, null, 0, 1, 23),

('10000000-0000-4000-8000-000000000325', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000301',
 'Select the most appropriate ANTONYM of the given word.' || E'\n' || 'Shame',
 null, '["Disgrace", "Defamation", "Pride", "Fear"]'::jsonb, null, 2, 1, 24),

-- ============================================================================
-- Section 2: General Intelligence (Q1 - Q25)
-- ============================================================================
('10000000-0000-4000-8000-000000000326', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'Select the word-pair that best represents a similar relationship to the one expressed in the pair of words given below.' || E'\n' || '(The words must be considered as meaningful English words and must not be related to each other based on the number of letters/number of consonants/vowels in the word)' || E'\n' || 'Modest : Humble',
 null, '["Obvious : Evident", "Knowledge : Ignorance", "Brave : Fearful", "Success : Failure"]'::jsonb, null, 0, 1, 25),

('10000000-0000-4000-8000-000000000327', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'What will come in the place of the question mark (?) in the following equation, if ''+'' and ''×'' are interchanged and ''–'' and ''÷'' are interchanged?' || E'\n' || '46 × 17 + 4 ÷ 98 – 7 = ?',
 null, '["80", "90", "85", "100"]'::jsonb, null, 3, 1, 26),

('10000000-0000-4000-8000-000000000328', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'Select the correct mirror image of the given figure when the mirror is placed at MN as shown below.',
 '/images/ssc-chsl-2024-jul01-s3/gi-q3-prompt.svg', '["Option 1", "Option 2", "Option 3", "Option 4"]'::jsonb, '["/images/ssc-chsl-2024-jul01-s3/gi-q3-opt1.svg", "/images/ssc-chsl-2024-jul01-s3/gi-q3-opt2.svg", "/images/ssc-chsl-2024-jul01-s3/gi-q3-opt3.svg", "/images/ssc-chsl-2024-jul01-s3/gi-q3-opt4.svg"]'::jsonb, 1, 1, 27),

('10000000-0000-4000-8000-000000000329', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'Which of the following numbers will replace the question mark (?) in the given series?' || E'\n' || '119   171   223   275   327   ?',
 null, '["386", "379", "357", "369"]'::jsonb, null, 1, 1, 28),

('10000000-0000-4000-8000-000000000330', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'What should come in place of ? in the given series?' || E'\n' || '4   13   ?   58   94   139   193',
 null, '["36", "27", "26", "31"]'::jsonb, null, 3, 1, 29),

('10000000-0000-4000-8000-000000000331', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'How many triangles are there in the given figure?',
 '/images/ssc-chsl-2024-jul01-s3/gi-q6.svg', '["14", "16", "15", "12"]'::jsonb, null, 0, 1, 30),

('10000000-0000-4000-8000-000000000332', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'What will come in the place of ''?'' in the following equation, if ''+'' and ''–'' are interchanged and ''×'' and ''÷'' are interchanged?' || E'\n' || '14 + 6 × 3 ÷ 7 – 2 = ?',
 null, '["8", "3", "10", "2"]'::jsonb, null, 3, 1, 31),

('10000000-0000-4000-8000-000000000333', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'Read the given statements and conclusions carefully. Assuming that the information given in the statements is true, even if it appears to be at variance with commonly known facts, decide which of the given conclusions logically follow(s) from the statements.' || E'\n' || 'Statements:' || E'\n' || 'Some handles are bars.' || E'\n' || 'All bars are rods.' || E'\n' || 'No rod is a stick.' || E'\n' || 'Conclusions:' || E'\n' || '(I) Some handles are rods.' || E'\n' || '(II) No bar is a stick.',
 null, '["None of the conclusions follow", "Only conclusion II follows", "Both conclusions I and II follow", "Only conclusion I follows"]'::jsonb, null, 2, 1, 32),

('10000000-0000-4000-8000-000000000334', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'Identify the figure given in the options that when put in place of the question mark (?) will logically complete the series.',
 '/images/ssc-chsl-2024-jul01-s3/gi-q9-prompt.svg', '["Figure 1", "Figure 2", "Figure 3", "Figure 4"]'::jsonb, '["/images/ssc-chsl-2024-jul01-s3/gi-q9-opt1.svg", "/images/ssc-chsl-2024-jul01-s3/gi-q9-opt2.svg", "/images/ssc-chsl-2024-jul01-s3/gi-q9-opt3.svg", "/images/ssc-chsl-2024-jul01-s3/gi-q9-opt4.svg"]'::jsonb, 1, 1, 33),

('10000000-0000-4000-8000-000000000335', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'Select the pair which follows the same pattern as that followed by the two set of pairs given below. Both pairs follow the same pattern.' || E'\n' || 'CJM : FMP' || E'\n' || 'AHL : DKO',
 null, '["LTV : TVL", "KOQ : PLJ", "NRS : QUV", "GHA : AHG"]'::jsonb, null, 2, 1, 34),

('10000000-0000-4000-8000-000000000336', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'If 15 August 2006 is a Tuesday, then what will be the day of the week on 19 February 2012?',
 null, '["Friday", "Sunday", "Saturday", "Tuesday"]'::jsonb, null, 1, 1, 35),

('10000000-0000-4000-8000-000000000337', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'In a certain code language, ''CERTAIN'' is coded as ''9643821'' and ''UNCERTAIN'' is coded as ''964382117''. What is the code for ''U'' in that language?',
 null, '["7", "1", "6", "4"]'::jsonb, null, 0, 1, 36),

('10000000-0000-4000-8000-000000000338', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'What would be the number on the opposite side of ''20'' if the given sheet is folded to form a cube?',
 '/images/ssc-chsl-2024-jul01-s3/gi-q13.svg', '["21", "22", "23", "25"]'::jsonb, null, 0, 1, 37),

('10000000-0000-4000-8000-000000000339', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'Select the set in which the numbers are related in the same way as are the numbers of the given sets.' || E'\n' || '(NOTE: Operations should be performed on the whole numbers, without breaking down the numbers into its constituent digits. E.g., 13 - Operations on 13 such as adding/subtracting/multiplying etc. to 13 can be performed. Breaking down 13 into 1 and 3 and then performing mathematical operations on 1 and 3 is not allowed.)' || E'\n' || '(111, 16, 7)' || E'\n' || '(167, 14, 12)',
 null, '["(190, 21, 9)", "(140, 8, 17)", "(131, 12, 11)", "(108, 9, 12)"]'::jsonb, null, 2, 1, 38),

('10000000-0000-4000-8000-000000000340', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'Three of the following four letter-clusters are alike in a certain way and thus form a group. Which letter-cluster does NOT belong to that group?' || E'\n' || '(Note: The odd one out is not based on the number of consonants/vowels or their position in the letter cluster.)',
 null, '["VWZU", "EFHD", "MNQL", "OPSN"]'::jsonb, null, 1, 1, 39),

('10000000-0000-4000-8000-000000000341', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'What would be the symbol on the opposite side of ''@'' if the given sheet is folded to form a cube?',
 '/images/ssc-chsl-2024-jul01-s3/gi-q16.svg', '["}", "&", "#", "*"]'::jsonb, null, 1, 1, 40),

('10000000-0000-4000-8000-000000000342', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'How many meaningful English words can be formed with letters CKIK, using each letter only once in each word?',
 null, '["1", "4", "2", "3"]'::jsonb, null, 0, 1, 41),

('10000000-0000-4000-8000-000000000343', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'In a certain code language,' || E'\n' || 'A + B means ''A is the son of B''' || E'\n' || 'A – B means ''A is the brother of B''' || E'\n' || 'A × B means ''A is the wife of B''' || E'\n' || 'A ÷ B means ''A is the father of B''' || E'\n' || 'Based on the above, how is P related to T if ''P × Q – R + S ÷ T''?',
 null, '["Mother", "Sister", "Brother''s wife", "Brother''s wife''s mother"]'::jsonb, null, 2, 1, 42),

('10000000-0000-4000-8000-000000000344', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'What will come in the place of the question mark (?) in the following equation, if ''+'' and ''–'' are interchanged and ''×'' and ''÷'' are interchanged?' || E'\n' || '91 × 7 + 27 – 7 ÷ 13 = ?',
 null, '["66", "88", "99", "77"]'::jsonb, null, 3, 1, 43),

('10000000-0000-4000-8000-000000000345', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'Select the correct mirror image of the given combination when the mirror is placed at MN as shown below.',
 '/images/ssc-chsl-2024-jul01-s3/gi-q20-prompt.svg', '["Option 1", "Option 2", "Option 3", "Option 4"]'::jsonb, '["/images/ssc-chsl-2024-jul01-s3/gi-q20-opt1.svg", "/images/ssc-chsl-2024-jul01-s3/gi-q20-opt2.svg", "/images/ssc-chsl-2024-jul01-s3/gi-q20-opt3.svg", "/images/ssc-chsl-2024-jul01-s3/gi-q20-opt4.svg"]'::jsonb, 0, 1, 44),

('10000000-0000-4000-8000-000000000346', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'Select the correct mirror image of the given combination when the mirror is placed at MN as shown below.',
 '/images/ssc-chsl-2024-jul01-s3/gi-q21-prompt.svg', '["Option 1", "Option 2", "Option 3", "Option 4"]'::jsonb, '["/images/ssc-chsl-2024-jul01-s3/gi-q21-opt1.svg", "/images/ssc-chsl-2024-jul01-s3/gi-q21-opt2.svg", "/images/ssc-chsl-2024-jul01-s3/gi-q21-opt3.svg", "/images/ssc-chsl-2024-jul01-s3/gi-q21-opt4.svg"]'::jsonb, 0, 1, 45),

('10000000-0000-4000-8000-000000000347', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 '105 is related to 15 following a certain logic. Following the same logic, 154 is related to 22. To which of the following is 189 related following the same logic?' || E'\n' || '(NOTE: Operations should be performed on the whole numbers, without breaking down the numbers into its constituent digits. E.g. 13 - Operations on 13 such as adding/deleting/multiplying etc., to 13 can be performed. Breaking down 13 into 1 and 3 and then performing mathematical operations on 1 and 3 is not allowed.)',
 null, '["21", "23", "27", "29"]'::jsonb, null, 2, 1, 46),

('10000000-0000-4000-8000-000000000348', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'In a certain language, ''this is music'' is written as ''Ta Bu Ka'' and ''who touched this'' is written as ''Pi Ka Bi''. How is ''this'' written in the given language?',
 null, '["Bi", "Bu", "Ka", "Ta"]'::jsonb, null, 2, 1, 47),

('10000000-0000-4000-8000-000000000349', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'What should come in place of ? in the given series based on the English alphabetical order?' || E'\n' || 'CKS   LRC   ?   DFW   MMG',
 null, '["YAM", "UYM", "VMO", "HGO"]'::jsonb, null, 1, 1, 48),

('10000000-0000-4000-8000-000000000350', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000302',
 'What should come in place of the question mark (?) in the given series based on the English alphabetical order?' || E'\n' || 'LDP, GHO, BLN, WPM, ?',
 null, '["QSM", "RTL", "RSN", "QSN"]'::jsonb, null, 1, 1, 49),

-- ============================================================================
-- Section 3: Quantitative Aptitude (Q1 - Q25)
-- ============================================================================
('10000000-0000-4000-8000-000000000351', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'A man can row 18 km/h in still water. It takes him two times as long to row up as to row down the river. Find the rate of the stream.',
 null, '["12 km/h", "6 km/h", "24 km/h", "9 km/h"]'::jsonb, null, 1, 1, 50),

('10000000-0000-4000-8000-000000000352', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'CD is a tangent to a circle of circumference of 88 cm with its centre at O. OC cuts the circle at P while OD cuts the circle at V such that ∠COD = 90°. Length of PC is 6 cm. What is half of CD (in cm) if OD exceeds OC by 1 cm?',
 null, '["15.5", "14.5", "31", "16.5"]'::jsonb, null, 1, 1, 51),

('10000000-0000-4000-8000-000000000353', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'If 1234567y is divisible by 11, then what is the value of y?',
 null, '["3", "1", "4", "2"]'::jsonb, null, 2, 1, 52),

('10000000-0000-4000-8000-000000000354', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'A and B can do a piece of work in 9 days and 15 days, respectively. If they work together, then the work will be completed in:',
 null, '["3 3/8 days", "2 1/8 days", "5 5/8 days", "4 5/8 days"]'::jsonb, null, 2, 1, 53),

('10000000-0000-4000-8000-000000000355', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'If the selling price of 100 pens is equal to the cost price of 140 pens, find the profit percentage.',
 null, '["30%", "45%", "40%", "36%"]'::jsonb, null, 2, 1, 54),

('10000000-0000-4000-8000-000000000356', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'If A : B = 3 : 7 and B : C = 2 : 5, find A : B : C.',
 null, '["10 : 3 : 4", "4 : 10 : 3", "4 : 3 : 10", "6 : 14 : 35"]'::jsonb, null, 3, 1, 55),

('10000000-0000-4000-8000-000000000357', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'The curved surface area of a cone is 2200 cm² and its radius is 28 cm, what is the slant height (in cm) of the cone? (Use π = 22/7)',
 null, '["25", "24", "22", "23"]'::jsonb, null, 0, 1, 56),

('10000000-0000-4000-8000-000000000358', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'P pays Q a sum of ₹150 using coins of ₹2, ₹5 and ₹10. He uses a total of 50 coins. If the ratio of ₹2 and ₹5 coins used is 5 : 2, then how many coins of ₹10 are used in the payment?',
 null, '["1", "4", "5", "2"]'::jsonb, null, 0, 1, 57),

('10000000-0000-4000-8000-000000000359', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'An amount becomes double in 7 years on simple interest. The amount would be four times in ________ years on the same rate of simple interest.',
 null, '["14", "28", "21", "18"]'::jsonb, null, 2, 1, 58),

('10000000-0000-4000-8000-000000000360', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'If cot A = 7, then the value of (5 cos A + 4 sin A) / (cos³ A + 7 sin³ A + 6 sin A) is:',
 null, '["3", "2", "0", "1"]'::jsonb, null, 0, 1, 59),

('10000000-0000-4000-8000-000000000361', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'The bar graph represents the production of different spare parts of computer in different months.' || E'\n' || 'The ratio between the number of pen drives produced in the month of Jan, March and April is:',
 '/images/ssc-chsl-2024-jul01-s3/quant-q11.svg', '["1 : 1 : 2", "1 : 1 : 1", "1 : 1 : 3", "3 : 1 : 2"]'::jsonb, null, 0, 1, 60),

('10000000-0000-4000-8000-000000000362', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'The radius of a roller is 49 cm and its length is 200 cm. It takes 700 complete revolutions to move once over to level a playground. Find the area of the playground. (Use π = 22/7.)',
 null, '["4312 × 10³ cm²", "4312 × 10² cm²", "4322 × 10⁴ cm²", "4312 × 10⁴ cm²"]'::jsonb, null, 3, 1, 61),

('10000000-0000-4000-8000-000000000363', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'Simplify:' || E'\n' || '(36 ÷ 6) ÷ 3 + (18 ÷ 9) × 4 – (12 ÷ 6) × (5 ÷ 2) =',
 null, '["10", "5", "21", "15"]'::jsonb, null, 1, 1, 62),

('10000000-0000-4000-8000-000000000364', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'In an election between two candidates A and B, A got 33% of total votes casted and still lost by 55,522 votes. Find the total number of votes got by B.',
 null, '["1,09,114", "1,09,141", "1,04,911", "1,09,411"]'::jsonb, null, 3, 1, 63),

('10000000-0000-4000-8000-000000000365', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'A shopkeeper gives a 10% discount and still earns 10% profit. The marked price of the item is how many times (correct to 2 decimal places) the cost price?',
 null, '["1.28", "1.24", "1.22", "1.20"]'::jsonb, null, 2, 1, 64),

('10000000-0000-4000-8000-000000000366', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'The given pie-charts show the distribution of Graduate and Post-graduate level students in five different colleges A, B, C, D and E.' || E'\n' || 'What is the ratio between the number of students studying at Post-Graduate and Graduate levels, respectively, from college E?',
 '/images/ssc-chsl-2024-jul01-s3/quant-q16.svg', '["32 : 43", "16 : 17", "44 : 45", "48 : 37"]'::jsonb, null, 2, 1, 65),

('10000000-0000-4000-8000-000000000367', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'Following Pie chart presents monthly expenditure by Sushma and Preeti in different heads. Sushma and Preeti make equal expenditure every month.' || E'\n' || 'What is the difference between the expenditure (in ₹) done on Food by Sushma and Preeti?',
 '/images/ssc-chsl-2024-jul01-s3/quant-q17.svg', '["1500", "500", "750", "1000"]'::jsonb, null, 0, 1, 66),

('10000000-0000-4000-8000-000000000368', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'Given below is the observed data of the ages of various children.' || E'\n' || 'What is the difference between the mean and mode of the ages?',
 '/images/ssc-chsl-2024-jul01-s3/quant-q18.svg', '["4.425 years", "2.425 years", "1.425 years", "3.425 years"]'::jsonb, null, 2, 1, 67),

('10000000-0000-4000-8000-000000000369', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'In a triangle ABC, AB = 6 units, BC = 8 units and AC = 10 units. Let M be a point on AC such that BM = 5 units. With a point D, a triangle BMD is formed and the triangle BMD is similar to the triangle ABC with BM / AB = BD / AC. What is the length of BD in units?',
 null, '["35/3", "40/3", "25/3", "10/3"]'::jsonb, null, 2, 1, 68),

('10000000-0000-4000-8000-000000000370', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'If the radii of two circles are 6 cm and 3 cm and the length of the transverse common tangent is 8 cm, then the distance between the two circles is:',
 null, '["√145", "√141", "√147", "√143"]'::jsonb, null, 0, 1, 69),

('10000000-0000-4000-8000-000000000371', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'In what ratio must a grocer mix two varieties of pulses costing ₹60 and ₹75 per kg, respectively, so as to get a mixture worth ₹65 per kg?',
 null, '["3 : 4", "2 : 1", "2 : 3", "1 : 2"]'::jsonb, null, 1, 1, 70),

('10000000-0000-4000-8000-000000000372', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'In an isosceles triangle, the angle between equal sides is 40°. The bisectors of the other two angles will intersect each other at an angle of:',
 null, '["100°", "105°", "120°", "110°"]'::jsonb, null, 3, 1, 71),

('10000000-0000-4000-8000-000000000373', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'If the price of an article is raised by 35%, by how much per cent must a householder reduce his consumption of that article, so as not to increase his expenditure?',
 null, '["25 22/27%", "25 23/27%", "25 25/27%", "25 24/27%"]'::jsonb, null, 2, 1, 72),

('10000000-0000-4000-8000-000000000374', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'The cost price of an item increased from ₹2,500 to ₹3,000. Find the increase percentage.',
 null, '["25%", "20%", "30%", "15%"]'::jsonb, null, 1, 1, 73),

('10000000-0000-4000-8000-000000000375', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000303',
 'Find the circumference of a circle whose area is 154 m².',
 null, '["44 m", "29.5 m", "39 m", "52 m"]'::jsonb, null, 0, 1, 74),

-- ============================================================================
-- Section 4: General Awareness (Q1 - Q25)
-- ============================================================================
('10000000-0000-4000-8000-000000000376', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'Which country do the ''Veddas'' traditional forest dwellers who foraged, hunted and lived in close-knit groups in caves in the dense jungles?',
 null, '["Myanmar", "Nepal", "Bhutan", "Sri Lanka"]'::jsonb, null, 3, 1, 75),

('10000000-0000-4000-8000-000000000377', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'Which folk music is based on the Mahabharata with Bhima portrayed as hero?',
 null, '["Mando", "Alha", "Pandavani", "Dandiya"]'::jsonb, null, 2, 1, 76),

('10000000-0000-4000-8000-000000000378', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'Which amongst the following terms was used for the land given to Brahmins during the Chola empire?',
 null, '["Tirunmatukkani", "Shalabhoga", "Vellanvagai", "Brahmadeya"]'::jsonb, null, 3, 1, 77),

('10000000-0000-4000-8000-000000000379', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'How might ICT enhance the openness of e-land records?',
 null, '["Enabling quick search and retrieval of land records", "Enforcing strict regulations on land transactions", "Facilitating manual record updates and amendments", "Reducing the need for land surveys and assessments"]'::jsonb, null, 0, 1, 78),

('10000000-0000-4000-8000-000000000380', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'Which of the following Articles of the Constitution of India CANNOT be amended with simple majority?',
 null, '["21", "3", "2", "169"]'::jsonb, null, 0, 1, 79),

('10000000-0000-4000-8000-000000000381', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'In his ''Drain of Wealth'' argument, who among the following stated that Britain was completely draining India?',
 null, '["Lala Lajpat Rai", "Dadabhai Naoroji", "Bal Gangadhar Tilak", "Badruddin Tyabji"]'::jsonb, null, 1, 1, 80),

('10000000-0000-4000-8000-000000000382', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'How is the structure of health infrastructure and health care system in India?',
 null, '["Three-tier system", "Four-tier system", "Five-tier system", "Two-tier system"]'::jsonb, null, 0, 1, 81),

('10000000-0000-4000-8000-000000000383', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'In which year did Indian archers participate in the Olympics for the first time?',
 null, '["1988", "1973", "1980", "1975"]'::jsonb, null, 0, 1, 82),

('10000000-0000-4000-8000-000000000384', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'Which language is known as ''Italian of the East''?',
 null, '["Malayalam", "Kannada", "Marathi", "Telugu"]'::jsonb, null, 3, 1, 83),

('10000000-0000-4000-8000-000000000385', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'Which of the following states launched the first Migration Monitoring System in the year 2022?',
 null, '["Karnataka", "Goa", "Maharashtra", "Kerala"]'::jsonb, null, 2, 1, 84),

('10000000-0000-4000-8000-000000000386', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'As compared to monopolistic competition, the demand curve in a monopoly is:',
 null, '["infinitely elastic", "equally elastic", "more elastic", "less elastic"]'::jsonb, null, 3, 1, 85),

('10000000-0000-4000-8000-000000000387', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'Which group of animals has a segmented spinal column together with a few primitive forms in which the backbone is represented by a notochord?',
 null, '["Arthropoda", "Echinodermata", "Mollusca", "Vertebrata"]'::jsonb, null, 3, 1, 86),

('10000000-0000-4000-8000-000000000388', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'The Indian festival of Holi comes every year in the season of:',
 null, '["spring", "autumn", "summer", "winter"]'::jsonb, null, 0, 1, 87),

('10000000-0000-4000-8000-000000000389', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'Who is the author of Natyashastra?',
 null, '["Bharatmuni", "Patanjali", "Prabhupada", "Panini"]'::jsonb, null, 0, 1, 88),

('10000000-0000-4000-8000-000000000390', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'What is the circumference of the International Football Association Board (IFAB) approved football?',
 null, '["80-82 cms", "78-80 cms", "68-70 cms", "70-72 cms"]'::jsonb, null, 2, 1, 89),

('10000000-0000-4000-8000-000000000391', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'In field hockey, ________ occurs when a player pushes the ball and raises it off the ground.',
 null, '["flick", "centre pass", "slap", "bully"]'::jsonb, null, 0, 1, 90),

('10000000-0000-4000-8000-000000000392', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'What is the name of the highest peak of the Eastern Ghats?',
 null, '["Khasi", "Anamudi", "Mahendragiri", "Kangchenjunga"]'::jsonb, null, 2, 1, 91),

('10000000-0000-4000-8000-000000000393', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'In MS Word, which option allows you to align text in a way that it appears vertically at the bottom of a cell or text box?',
 null, '["Distributed Alignment", "Justify Alignment", "Center Alignment", "Bottom Alignment"]'::jsonb, null, 3, 1, 92),

('10000000-0000-4000-8000-000000000394', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'Which of the following is NOT associated with the Industrial Policy Resolution, 1956?',
 null, '["Regional equality was promoted.", "It formed the basis of the Third Five Year Plan.", "A system of licenses for the private sector was introduced.", "It classified industries into three categories."]'::jsonb, null, 1, 1, 93),

('10000000-0000-4000-8000-000000000395', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'Which of the following planets does NOT have a ring around it?',
 null, '["Jupiter", "Saturn", "Uranus", "Mercury"]'::jsonb, null, 3, 1, 94),

('10000000-0000-4000-8000-000000000396', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'Writ of Mandamus is a Fundamental Right classifiable under:',
 null, '["the right to equality", "cultural and educational rights", "constitutional remedies", "the right to freedom of religion"]'::jsonb, null, 2, 1, 95),

('10000000-0000-4000-8000-000000000397', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'In 2022, the National Green Tribunal advised which of the following Ministries to form a three-member panel to formulate safeguards and guidelines to be followed by the State Environment Impact Assessment Authorities?',
 null, '["Ministry of Environment, Forest and Climate Change", "Ministry of Health and Family Welfare", "Ministry of Law and Justice", "Ministry of Home Affairs"]'::jsonb, null, 0, 1, 96),

('10000000-0000-4000-8000-000000000398', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 '________ was sworn in as Central Vigilance Commissioner on 29 May 2023.',
 null, '["Uday Veer Singh", "Praveen Kumar Srivastava", "Arti C Srivastava", "Sarvan Kumar"]'::jsonb, null, 1, 1, 97),

('10000000-0000-4000-8000-000000000399', 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'Who is known as the ''Father of Carnatic Music''?',
 null, '["Thirunal Rama Varma", "Vishwanath Iyer", "Vidyaranya", "Purandara Dasa"]'::jsonb, null, 3, 1, 98),

('10000000-0000-4000-8000-000000000400',c:\Users\Debajyoti\Downloads\wbjeca_2022.sqlc:\Users\Debajyoti\Downloads\wbjeca_2022.sql 'ssc-chsl-2024-jul01-s3', '00000000-0000-4000-8000-000000000304',
 'The method of separating a mixture of soluble solids by dissolving them in a suitable hot solvent and then lowering the temperature slowly is called:',
 null, '["fractional crystallisation", "dephlegmation", "azeotropic distillation", "sublimation"]'::jsonb, null, 0, 1, 99);
