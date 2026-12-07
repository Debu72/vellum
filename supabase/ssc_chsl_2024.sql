-- SSC CHSL 2024 Tier I (01/07/2024, 9:00 AM - 10:00 AM)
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
    'ssc-chsl-2024-jul01-s1',
    'ssc-chsl',
    'Tier I — 01 July 2024 (Shift 1)',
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

delete from public.questions where paper_id = 'ssc-chsl-2024-jul01-s1';
delete from public.sections where paper_id = 'ssc-chsl-2024-jul01-s1';

insert into public.sections (id, paper_id, name, duration_min, sort_order) values
  ('00000000-0000-4000-8000-000000000001', 'ssc-chsl-2024-jul01-s1', 'English Language', 15, 0),
  ('00000000-0000-4000-8000-000000000002', 'ssc-chsl-2024-jul01-s1', 'General Intelligence', 15, 1),
  ('00000000-0000-4000-8000-000000000003', 'ssc-chsl-2024-jul01-s1', 'Quantitative Aptitude', 15, 2),
  ('00000000-0000-4000-8000-000000000004', 'ssc-chsl-2024-jul01-s1', 'General Awareness', 15, 3);

insert into public.questions (id, paper_id, section_id, text, image_url, options, option_images, answer, marks, sort_order) values
-- ============================================================================
-- Section 1: English Language (Q1 - Q25)
-- ============================================================================
('10000000-0000-4000-8000-000000000001', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'The following sentence has been divided into four segments. Identify the segment that contains a grammatical error.' || E'\n' || 'Passengers started behaving / violent when / they were asked / to leave the bus station.',
 null, '["to leave the bus station.","Passengers started behaving","violent when","they were asked"]'::jsonb, null, 2, 1, 0),

('10000000-0000-4000-8000-000000000002', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'The following sentence has been split into four segments. Identify the segment that contains a grammatical error.' || E'\n' || 'The couple / preferred to walk / until the last house / of the town.',
 null, '["The couple","preferred to walk","of the town","until the last house"]'::jsonb, null, 3, 1, 1),

('10000000-0000-4000-8000-000000000003', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Select the sentence in the future tense.',
 null, '["I will be twenty five next Sunday.","I have been twenty five next Sunday.","I should be twenty five next Sunday.","I could be twenty five next Sunday."]'::jsonb, null, 0, 1, 2),

('10000000-0000-4000-8000-000000000004', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'The underlined phrase in the given sentence has been used incorrectly. Select the option that can correctly replace the underlined segment.' || E'\n' || 'I am [down with] her complaints.',
 null, '["passed out with","fed up with","held down with","looked down with"]'::jsonb, null, 1, 1, 3),

('10000000-0000-4000-8000-000000000005', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Comprehension: Read the passage carefully and select the most appropriate option to fill in blank no. 1.' || E'\n\n' || 'As Paul was (1)________ his supper, Aunt Jenny (2) ________ him questions that have been full of deceit, and had a very deep meaning, for she wanted to trap him. It seemed as if she was endowed with a (3) ________ which could hunt for dark and mysterious tact.' || E'\n' || 'She asked, “Did you now not want to swim, Paul?”' || E'\n' || 'Paul felt an uncomfortable (4) ________ .' || E'\n' || 'He (5) ________ Aunt Jennys face; however it informed him nothing. So, he said, “No, ma’am.”',
 null, '["eating","churning","feeding","grazing"]'::jsonb, null, 0, 1, 4),

('10000000-0000-4000-8000-000000000006', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Comprehension: Read the passage carefully and select the most appropriate option to fill in blank no. 2.' || E'\n\n' || 'As Paul was (1)________ his supper, Aunt Jenny (2) ________ him questions that have been full of deceit, and had a very deep meaning, for she wanted to trap him. It seemed as if she was endowed with a (3) ________ which could hunt for dark and mysterious tact.' || E'\n' || 'She asked, “Did you now not want to swim, Paul?”' || E'\n' || 'Paul felt an uncomfortable (4) ________ .' || E'\n' || 'He (5) ________ Aunt Jennys face; however it informed him nothing. So, he said, “No, ma’am.”',
 null, '["demanded","allowed","submitted","asked"]'::jsonb, null, 3, 1, 5),

('10000000-0000-4000-8000-000000000007', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Comprehension: Read the passage carefully and select the most appropriate option to fill in blank no. 3.' || E'\n\n' || 'As Paul was (1)________ his supper, Aunt Jenny (2) ________ him questions that have been full of deceit, and had a very deep meaning, for she wanted to trap him. It seemed as if she was endowed with a (3) ________ which could hunt for dark and mysterious tact.' || E'\n' || 'She asked, “Did you now not want to swim, Paul?”' || E'\n' || 'Paul felt an uncomfortable (4) ________ .' || E'\n' || 'He (5) ________ Aunt Jennys face; however it informed him nothing. So, he said, “No, ma’am.”',
 null, '["technique","purpose","talent","weakness"]'::jsonb, null, 2, 1, 6),

('10000000-0000-4000-8000-000000000008', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Comprehension: Read the passage carefully and select the most appropriate option to fill in blank no. 4.' || E'\n\n' || 'As Paul was (1)________ his supper, Aunt Jenny (2) ________ him questions that have been full of deceit, and had a very deep meaning, for she wanted to trap him. It seemed as if she was endowed with a (3) ________ which could hunt for dark and mysterious tact.' || E'\n' || 'She asked, “Did you now not want to swim, Paul?”' || E'\n' || 'Paul felt an uncomfortable (4) ________ .' || E'\n' || 'He (5) ________ Aunt Jennys face; however it informed him nothing. So, he said, “No, ma’am.”',
 null, '["drop","suspicion","view","guess"]'::jsonb, null, 1, 1, 7),

('10000000-0000-4000-8000-000000000009', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Comprehension: Read the passage carefully and select the most appropriate option to fill in blank no. 5.' || E'\n\n' || 'As Paul was (1)________ his supper, Aunt Jenny (2) ________ him questions that have been full of deceit, and had a very deep meaning, for she wanted to trap him. It seemed as if she was endowed with a (3) ________ which could hunt for dark and mysterious tact.' || E'\n' || 'She asked, “Did you now not want to swim, Paul?”' || E'\n' || 'Paul felt an uncomfortable (4) ________ .' || E'\n' || 'He (5) ________ Aunt Jennys face; however it informed him nothing. So, he said, “No, ma’am.”',
 null, '["chased","ruffled","searched","pursued"]'::jsonb, null, 2, 1, 8),

('10000000-0000-4000-8000-000000000010', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Select the most appropriate option that can substitute the underlined segment in the given sentence.' || E'\n' || '[This is best book] for children to read.',
 null, '["This is the best book","This is good book","This is very good book","This is very best book"]'::jsonb, null, 0, 1, 9),

('10000000-0000-4000-8000-000000000011', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Select the most appropriate meaning of the underlined idiom.' || E'\n' || 'The realtors of the new venture [sold plots like hot cakes].',
 null, '["Sold innovatively","Sold quickly and in large numbers","Sold illegally","Sold with great difficulty"]'::jsonb, null, 1, 1, 10),

('10000000-0000-4000-8000-000000000012', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Select the most appropriate meaning of the given idiom.' || E'\n' || 'Black and white',
 null, '["In dispute","A false invention","In writing","Doubtful"]'::jsonb, null, 2, 1, 11),

('10000000-0000-4000-8000-000000000013', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Select the most appropriate ANTONYM of the given word.' || E'\n' || 'Glory',
 null, '["Shame","Honour","Delight","Gluttony"]'::jsonb, null, 0, 1, 12),

('10000000-0000-4000-8000-000000000014', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Select the most appropriate option that can substitute the underlined segment in the given sentence.' || E'\n' || 'The skunk had a [conspicuous] spinal stripe.',
 null, '["obscure","charming","noticeable","faint"]'::jsonb, null, 2, 1, 13),

('10000000-0000-4000-8000-000000000015', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Select the most appropriate ANTONYM of the underlined word.' || E'\n' || 'Would you please [support] me for once in your life?',
 null, '["establish","refute","document","disclaim"]'::jsonb, null, 1, 1, 14),

('10000000-0000-4000-8000-000000000016', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Select the most appropriate ANTONYM of the given word.' || E'\n' || 'Trivial',
 null, '["Vain","Essential","Liable","Lavish"]'::jsonb, null, 1, 1, 15),

('10000000-0000-4000-8000-000000000017', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Select the INCORRECTLY spelt word.',
 null, '["Encraoch","Delegate","Illusion","Obtain"]'::jsonb, null, 0, 1, 16),

('10000000-0000-4000-8000-000000000018', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Select the most appropriate option that can substitute the underlined segment in the given sentence.' || E'\n' || 'Rahul had [strong] pain in his stomach.',
 null, '["severe","high","deep","strict"]'::jsonb, null, 0, 1, 17),

('10000000-0000-4000-8000-000000000019', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Select the most appropriate ANTONYM of the underlined word in the given sentence.' || E'\n' || 'How can you be so [joyless] on hearing the news?',
 null, '["Beaming","Rapt","Blissful","Dubious"]'::jsonb, null, 2, 1, 18),

('10000000-0000-4000-8000-000000000020', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Select the most appropriate option to fill in the blank.' || E'\n' || 'In both countries we have leaders of ________ ability.',
 null, '["powerful","almighty","compelling","exceptional"]'::jsonb, null, 3, 1, 19),

('10000000-0000-4000-8000-000000000021', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'The following sentence has been split into four segments. Identify the segment that contains a spelling error.' || E'\n' || 'I begged him / to reconcider / the decision but / he refused to yield.',
 null, '["the decision but","I begged him","he refused to yield.","to reconcider"]'::jsonb, null, 3, 1, 20),

('10000000-0000-4000-8000-000000000022', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Select the most appropriate option that can substitute the underlined words in the given sentence.' || E'\n' || 'It is a general belief that the female ostrich [guard the nest at night].',
 null, '["guarded the nest at night","guards the nest at night","does guard the nest in night","is guarding the nest at night"]'::jsonb, null, 1, 1, 21),

('10000000-0000-4000-8000-000000000023', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Select the most appropriate option to fill in the blank.' || E'\n' || 'Yesterday, I ate only a __________ of apples for my dinner.',
 null, '["pair","pier","pare","pear"]'::jsonb, null, 0, 1, 22),

('10000000-0000-4000-8000-000000000024', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Select the most appropriate synonym of the bracketed word in the following sentence to fill in the blank.' || E'\n' || 'The documentary explored the historical and cultural significance of the ________(antique) ruins in the region.',
 null, '["obsolete","contemporary","modern","ancient"]'::jsonb, null, 3, 1, 23),

('10000000-0000-4000-8000-000000000025', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000001',
 'Select the most appropriate option that can substitute the underlined segment in the given sentence. If there is no need to substitute it, select ''No substitution required''.' || E'\n' || 'The little boy cried with pain [when he burnt] his fingers.',
 null, '["No substitution required","when he burns his fingers","while he burn his fingers","as he burning his fingers"]'::jsonb, null, 0, 1, 24),

-- ============================================================================
-- Section 2: General Intelligence (Q1 - Q25)
-- ============================================================================
('10000000-0000-4000-8000-000000000026', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'Select the set in which the numbers are related in the same way as are the numbers of the following sets.' || E'\n' || '(NOTE: Operations should be performed on the whole numbers, without breaking down the numbers into its constituent digits.)' || E'\n' || '(10, 5, 20)' || E'\n' || '(14, 7, 28)',
 null, '["(48, 24, 58)","(33, 11, 44)","(22, 11, 44)","(54, 18, 72)"]'::jsonb, null, 2, 1, 25),

('10000000-0000-4000-8000-000000000027', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'Identify the figure given in the options that when put in place of the question mark (?) will logically complete the series.',
 '/images/ssc-chsl-2024/gi-q2-prompt.svg',
 '["Figure 1","Figure 2","Figure 3","Figure 4"]'::jsonb,
 '["/images/ssc-chsl-2024/gi-q2-opt1.svg","/images/ssc-chsl-2024/gi-q2-opt2.svg","/images/ssc-chsl-2024/gi-q2-opt3.svg","/images/ssc-chsl-2024/gi-q2-opt4.svg"]'::jsonb,
 2, 1, 26),

('10000000-0000-4000-8000-000000000028', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'Select the correct mirror image of the given figure when the mirror is placed at MN as shown below.',
 '/images/ssc-chsl-2024/gi-q3-prompt.svg',
 '["Option 1","Option 2","Option 3","Option 4"]'::jsonb,
 '["/images/ssc-chsl-2024/gi-q3-opt1.svg","/images/ssc-chsl-2024/gi-q3-opt2.svg","/images/ssc-chsl-2024/gi-q3-opt3.svg","/images/ssc-chsl-2024/gi-q3-opt4.svg"]'::jsonb,
 0, 1, 27),

('10000000-0000-4000-8000-000000000029', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'Select the combination of letters that when sequentially placed in the blanks of the given series will logically complete the series.' || E'\n' || 'A _ A _ C A B _ B _ A _ _ B C A B A _ C',
 null, '["BBACABB","BBABBCB","BBACBAB","BABACBA"]'::jsonb, null, 2, 1, 28),

('10000000-0000-4000-8000-000000000030', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'LBXF is related to SYCM in a certain way based on the English alphabetical order. In the same way, TGFY is related to AGHF. To which of the following is ZDMK related, following the same logic?',
 null, '["GRNE","GREN","GNER","GNRE"]'::jsonb, null, 2, 1, 29),

('10000000-0000-4000-8000-000000000031', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'If ''U'' stands for ''÷'', ''D'' stands for ''×'', ''B'' stands for ''+'' and ''T'' stands for ''–'', what will come in place of the question mark (?) in the following equation?' || E'\n' || '13 T 26 U 13 D 24 B 7 = ?',
 null, '["–56","–87","–43","–28"]'::jsonb, null, 3, 1, 30),

('10000000-0000-4000-8000-000000000032', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'What should come in place of the question mark (?) in the given series?' || E'\n' || '129, 128, 124, 115, 99, ?',
 null, '["73","71","74","72"]'::jsonb, null, 2, 1, 31),

('10000000-0000-4000-8000-000000000033', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'The position of how many letters will remain unchanged if each of the letters in the word ''VIRTUAL'' is arranged in English alphabetical order?',
 null, '["None","One","Three","More than three"]'::jsonb, null, 1, 1, 32),

('10000000-0000-4000-8000-000000000034', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'Which two numbers should be interchanged to make the given equation correct?' || E'\n' || '74 – 52 + (39 ÷ 13) × 16 + (14 ÷ 2) = 106' || E'\n' || '(NOTE: Numbers must be interchanged and not the constituent digits.)',
 null, '["52 and 39","74 and 52","14 and 52","14 and 16"]'::jsonb, null, 0, 1, 33),

('10000000-0000-4000-8000-000000000035', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'If the year is NOT a leap year, then how is the last day of the year and first day of the same year related?',
 null, '["First day is Sunday, last day is Friday","First day is Sunday, last day is Saturday","First day is Tuesday, last day is Saturday","They are the same."]'::jsonb, null, 3, 1, 34),

('10000000-0000-4000-8000-000000000036', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'What should come in place of ? in the given series based on the English alphabetical order?' || E'\n' || 'FNV   LUE   ?   XIW   DPF',
 null, '["GQZ","UWZ","HRY","RBN"]'::jsonb, null, 3, 1, 35),

('10000000-0000-4000-8000-000000000037', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'What would be the letter on the opposite side of ''Y'' if the given sheet is folded to form a cube?',
 '/images/ssc-chsl-2024/gi-q12.svg', '["Z","V","W","X"]'::jsonb, null, 0, 1, 36),

('10000000-0000-4000-8000-000000000038', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'Six numbers 1, 3, 5, 6, 7 and 8 are written on different faces of a dice. Two positions of this dice are shown: (1, 3, 8) and (7, 3, 5). Which is the number on the face opposite to the face containing 6?',
 null, '["5","7","3","8"]'::jsonb, null, 2, 1, 37),

('10000000-0000-4000-8000-000000000039', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 '96 is related to 16 following a certain logic. Following the same logic, 156 is related to 26. To which of the following is 228 related following the same logic?',
 null, '["42","34","38","36"]'::jsonb, null, 2, 1, 38),

('10000000-0000-4000-8000-000000000040', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'What should come in place of the question mark (?) in the given series?' || E'\n' || '40, ?, 18, 10, 4, 0',
 null, '["22","25","30","28"]'::jsonb, null, 3, 1, 39),

('10000000-0000-4000-8000-000000000041', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 '''A + B'' means ''A is the brother of B''.' || E'\n' || '''A – B'' means ''A is the wife of B''.' || E'\n' || '''A × B'' means ''A is the father of B''.' || E'\n' || '''A ÷ B'' means ''A is the sister of B''.' || E'\n' || 'In ''T × X ÷ Y + Z'', how is T related to Z using the same meaning of the mathematical operators as given above?',
 null, '["Father","Daughter","Father-in-law","Brother"]'::jsonb, null, 0, 1, 40),

('10000000-0000-4000-8000-000000000042', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'What will come in the place of the question mark (?) in the following equation, if ''+'' and ''–'' are interchanged and ''×'' and ''÷'' are interchanged?' || E'\n' || '162 × 9 – 452 + 7 ÷ 9 = ?',
 null, '["707","407","507","607"]'::jsonb, null, 1, 1, 41),

('10000000-0000-4000-8000-000000000043', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'Select the pair which follows the same pattern as that followed by the two set of pairs given below. Both pairs follow the same pattern.' || E'\n' || 'DFG : IKL' || E'\n' || 'MOP : RTU',
 null, '["WYZ : GIJ","FHI : EGH","TVW : YAB","PST : KHG"]'::jsonb, null, 2, 1, 42),

('10000000-0000-4000-8000-000000000044', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'Read the given statements and conclusions carefully and decide which of the given conclusions logically follow(s) from the statements.' || E'\n' || 'Statements: Some keys are chains. All chains are locks. No lock is a rock.' || E'\n' || 'Conclusions: (I) No rock is a key. (II) At least some keys are locks.',
 null, '["None of the conclusion follow","Both conclusions I and II follow","Only conclusion II follows","Only conclusion I follows"]'::jsonb, null, 2, 1, 43),

('10000000-0000-4000-8000-000000000045', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'Three of the following four are alike in a certain way and thus form a group. Which is the one that does NOT belong to that group?',
 null, '["AJQ","MVC","OXC","ENU"]'::jsonb, null, 2, 1, 44),

('10000000-0000-4000-8000-000000000046', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'How many triangles are there in the given figure?',
 '/images/ssc-chsl-2024/gi-q21.svg', '["15","13","14","11"]'::jsonb, null, 2, 1, 45),

('10000000-0000-4000-8000-000000000047', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'Select the correct mirror image of the given figure when the mirror is placed at MN as shown below.',
 '/images/ssc-chsl-2024/gi-q22-prompt.svg',
 '["Option 1","Option 2","Option 3","Option 4"]'::jsonb,
 '["/images/ssc-chsl-2024/gi-q22-opt1.svg","/images/ssc-chsl-2024/gi-q22-opt2.svg","/images/ssc-chsl-2024/gi-q22-opt3.svg","/images/ssc-chsl-2024/gi-q22-opt4.svg"]'::jsonb,
 1, 1, 46),

('10000000-0000-4000-8000-000000000048', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'In a certain code language, BEAM is coded as 2349 and MEAN is coded as 4327. What is the code for N in that language?',
 null, '["3","7","4","2"]'::jsonb, null, 1, 1, 47),

('10000000-0000-4000-8000-000000000049', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'In a certain code language, ''strong and mighty'' is written as ''ui yv tk'' and ''soft yet strong'' is written as ''hd tk bw''. How is ''strong'' written in the given language?',
 null, '["hd","bw","ui","tk"]'::jsonb, null, 3, 1, 48),

('10000000-0000-4000-8000-000000000050', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000002',
 'What would be the symbol on the opposite side of ''≠'' if the given sheet is folded to form a cube?',
 '/images/ssc-chsl-2024/gi-q25.svg', '["¥","∞","%","µ"]'::jsonb, null, 2, 1, 49),

-- ============================================================================
-- Section 3: Quantitative Aptitude (Q1 - Q25)
-- ============================================================================
('10000000-0000-4000-8000-000000000051', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'If Arun’s salary was decreased by 50% and subsequently increased by 50%, then how much per cent did he lose?',
 null, '["25%","40%","10%","36%"]'::jsonb, null, 0, 1, 50),

('10000000-0000-4000-8000-000000000052', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'Simplify the following expression.' || E'\n' || '3 + 28 ÷ 35 × 15 + 4 − 3 × 4',
 null, '["10","26","64","7"]'::jsonb, null, 3, 1, 51),

('10000000-0000-4000-8000-000000000053', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'A motorcycle covered the first 60 km of its journey at an average speed of 40 km/h. The speed of the motorcycle for covering the rest of the journey, i.e. 90 km, was 45 km/h. During the whole journey, the overall average speed of the motorcycle was:',
 null, '["42 km/h","42 1/2 km/h","42 1/7 km/h","42 6/7 km/h"]'::jsonb, null, 3, 1, 52),

('10000000-0000-4000-8000-000000000054', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'A shopkeeper decides to raise the marked price of an article by 40%. How much percentage discount should he allow to be able to sell the article at the original marked price?',
 null, '["26 3/7%","24 3/7%","31 2/7%","28 4/7%"]'::jsonb, null, 3, 1, 53),

('10000000-0000-4000-8000-000000000055', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'A largest possible sphere is carved from a cube of side 14 cm. What is its volume in cm³?',
 null, '["1600 1/3","1437 1/3","205 1/3","1707 1/3"]'::jsonb, null, 1, 1, 54),

('10000000-0000-4000-8000-000000000056', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'A and B can do a work in 10 days and 40 days, respectively. How long will it take together to complete the work?',
 null, '["12 days","8 days","15 days","20 days"]'::jsonb, null, 1, 1, 55),

('10000000-0000-4000-8000-000000000057', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'A company has five plants for manufacturing spare parts. Each plant manufactures local quality and export quality. What is the ratio of the production of local quality and export quality units of the highest manufacturing plant?',
 '/images/ssc-chsl-2024/quant-q7.svg', '["2 : 11","4 : 1","3 : 1","7 : 3"]'::jsonb, null, 2, 1, 56),

('10000000-0000-4000-8000-000000000058', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'Which of the following is a correct statement?',
 null, '["The sum of the angles of a cyclic quadrilateral is always 180°.","Equal chords are equidistant from the centre of the circle but not always subtend equal angle at centre of the circle.","If two circles touch each other, the point of contact lies on the line joining the two centres.","Angles subtended by the arc in the same segment of the circle are in ratio of 2 : 1."]'::jsonb, null, 2, 1, 57),

('10000000-0000-4000-8000-000000000059', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'Radhika requested the cashier of a bank to get her coins in lieu of her cheque worth ₹1,845. Cashier gave her a packet containing ₹5, ₹10 and ₹20 coins in the ratio of 3 : 5 : 7. What is the total worth of the smallest coin received by her?',
 null, '["₹125","₹105","₹145","₹135"]'::jsonb, null, 3, 1, 58),

('10000000-0000-4000-8000-000000000060', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'The percentage of students enrolled in different activities in a school are displayed in the left side pie chart (Total = 5000). In the right-side pie chart, the total number of girls is 1550 and their percentage breakup enrolled in these activities. The number of girls enrolled in Craft forms what per cent of the total number of students in the school?',
 '/images/ssc-chsl-2024/quant-q10.svg', '["6.82%","5.81%","5.82%","7.11%"]'::jsonb, null, 0, 1, 59),

('10000000-0000-4000-8000-000000000061', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'In how many years will the simple interest on a sum of money be equal to the principal at the rate of 2 6/7 % per annum?',
 null, '["35 years","34 years","33 years","37 years"]'::jsonb, null, 0, 1, 60),

('10000000-0000-4000-8000-000000000062', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'Given that the perimeters of two similar triangles, ∆ABC and ∆DEF, are 24 cm and 9 cm, respectively, and DE = 3 cm, what is the ratio between the area of ∆ABC and that of ∆DEF?',
 null, '["64 : 9","54 : 9","64 : 7","54 : 7"]'::jsonb, null, 0, 1, 61),

('10000000-0000-4000-8000-000000000063', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'A man spent 60% of his salary on household expenses, 20% of his salary on rent and out of remaining salary, he donated 80% to a trust. If he is left with ₹20,000, then what is his salary?',
 null, '["₹4,00,000","₹5,00,000","₹5,50,000","₹50,000"]'::jsonb, null, 1, 1, 62),

('10000000-0000-4000-8000-000000000064', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'A shopkeeper marks up the price of the oil by 40% and uses a faulty machine which measures 15% less. If the shopkeeper gives a discount of 32%, the profit/loss percentage is:',
 null, '["15% Loss","25% Profit","18% Loss","12% Profit"]'::jsonb, null, 3, 1, 63),

('10000000-0000-4000-8000-000000000065', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'If equation of line p is x + y = 5 and that of line q is x − y = 3, what are the coordinates of the point common to both the lines?',
 null, '["(2, 1)","(2, 3)","(4, 1)","(1, 4)"]'::jsonb, null, 2, 1, 64),

('10000000-0000-4000-8000-000000000066', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'Study the given pie-charts and answer the question that follows. The pie-charts show the data of students'' progress after graduation. Which two combined have the same number of students as the other?',
 '/images/ssc-chsl-2024/quant-q16.svg', '["P.G. + M.Phil.","Entrepreneur + Ph.D.","Entrepreneur + P.G.","P.G. + Ph.D."]'::jsonb, null, 3, 1, 65),

('10000000-0000-4000-8000-000000000067', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'What will be the least value of x so that the 5-digit number 627x5 becomes divisible by 9?',
 null, '["7","4","3","9"]'::jsonb, null, 0, 1, 66),

('10000000-0000-4000-8000-000000000068', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'The ratio of the diameters of two spheres is given as 1 : 4. The larger sphere is melted and 125 identical spheres are made out of the molten material. The smaller sphere is melted and 27 identical spheres are made out of the molten material. If the ratio of the volume of each of the 125 identical spheres to the volume of each of the 27 identical spheres is given as 1 : m, what is the value of m?',
 null, '["1728 / 125","27 / 8000","125 / 1728","64 / 3375"]'::jsonb, null, 2, 1, 67),

('10000000-0000-4000-8000-000000000069', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'If PQ and PR are the two tangents to a circle with center O, and ∠QOR = 150°, then ∠QPR is equal to:',
 null, '["60°","30°","90°","45°"]'::jsonb, null, 1, 1, 68),

('10000000-0000-4000-8000-000000000070', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'A man walking at the speed of 5 km/h covers a certain distance in 3 hours 45 minutes. If he covers the same distance by a cycle in 2 hours 10 minutes, then the speed of the cycle in km/h is:',
 null, '["7 16/26","9 11/26","8 17/26","5 11/26"]'::jsonb, null, 2, 1, 69),

('10000000-0000-4000-8000-000000000071', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'Two parallel chords on the same side of the centre of a circle are 12 cm and 20 cm long and the radius of the circle is 5√13 cm. What is the distance between the chords?',
 null, '["3 cm","5 cm","2 cm","4 cm"]'::jsonb, null, 2, 1, 70),

('10000000-0000-4000-8000-000000000072', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'The surface area of a cube is 486 cm². Find the volume.',
 null, '["486 cm³","729 cm³","625 cm³","512 cm³"]'::jsonb, null, 1, 1, 71),

('10000000-0000-4000-8000-000000000073', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'In right-angled triangle ABC, ∠B = 90° and angle A and angle C are acute angles. If cosec A = 2√2, then find the value of sin A · cos C + cos A · sin C.',
 null, '["0","2√2","1","√2"]'::jsonb, null, 2, 1, 72),

('10000000-0000-4000-8000-000000000074', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'Mohan gets 12% increase in his sale amount in the first year and 15% increase in the second year, with that his present sale is ₹1,28,800. What was his sale two years ago?',
 null, '["₹1,25,000","₹1,50,000","₹1,75,000","₹1,00,000"]'::jsonb, null, 3, 1, 73),

('10000000-0000-4000-8000-000000000075', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000003',
 'The given table shows the percentage of marks obtained by 5 students in different subjects. Study the table and answer the question that follows. (Maximum marks are given beside subject.)' || E'\n' || 'What are the marks (in percentage) obtained by Mohan?',
 '/images/ssc-chsl-2024/quant-q25.svg', '["77.5%","76.5%","74.5%","75.5%"]'::jsonb, null, 2, 1, 74),

-- ============================================================================
-- Section 4: General Awareness (Q1 - Q25)
-- ============================================================================
('10000000-0000-4000-8000-000000000076', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'Average function is listed in the drop-down menu of which of the following tools?',
 null, '["Financial function","Auto Sum function","Move function","Insert function"]'::jsonb, null, 1, 1, 75),

('10000000-0000-4000-8000-000000000077', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'Where can you find the emoticons in an instant messaging conversation window?',
 null, '["At the middle of the chat window","Any where in the chat window","At the bottom of the chat window","At the top of the chat window"]'::jsonb, null, 2, 1, 76),

('10000000-0000-4000-8000-000000000078', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'Who has the power to regulate the right of citizenship in India?',
 null, '["Supreme Court","President","Governor","Parliament"]'::jsonb, null, 3, 1, 77),

('10000000-0000-4000-8000-000000000079', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'In which year has India hosted the Asian Games for the first time?',
 null, '["1948","1951","1950","1949"]'::jsonb, null, 1, 1, 78),

('10000000-0000-4000-8000-000000000080', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'Who among the following was the author of ''Brihat Katha Kosh''?',
 null, '["Dandin","Harisena","Kshemendra","Bhavabhuti"]'::jsonb, null, 1, 1, 79),

('10000000-0000-4000-8000-000000000081', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'Langvir Nritya is a folk dance from the state of _____.',
 null, '["Haryana","Gujarat","Uttar Pradesh","Uttarakhand"]'::jsonb, null, 3, 1, 80),

('10000000-0000-4000-8000-000000000082', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'Geoid is the ________ of earth.',
 null, '["shape","axis","colour","orbit"]'::jsonb, null, 0, 1, 81),

('10000000-0000-4000-8000-000000000083', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'In the context of DNA, which of the following principles governs the process of transcription?',
 null, '["The transforming principle","The principle of complementarity","Semiconservative nature of DNA","The principle of inheritance"]'::jsonb, null, 1, 1, 82),

('10000000-0000-4000-8000-000000000084', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'With which of the following states is the Bhatiali folk music, which is mostly sung by the fishermen, associated?',
 null, '["West Bengal","Odisha","Andhra Pradesh","Kerala"]'::jsonb, null, 0, 1, 83),

('10000000-0000-4000-8000-000000000085', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'Who was the founder of Arya Samaj?',
 null, '["Rabindranath Tagore","Dayanand Saraswati","Keshub Chandra Sen","Swami Vivekananda"]'::jsonb, null, 1, 1, 84),

('10000000-0000-4000-8000-000000000086', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'Daler Mehndi is primarily a famous singer of pop songs in which Indian language?',
 null, '["English","Punjabi","Hindi","Bengali"]'::jsonb, null, 1, 1, 85),

('10000000-0000-4000-8000-000000000087', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'The five-year plans for India with their duration are given below. Which of the following is correctly matched?',
 '/images/ssc-chsl-2024/ga-q12.svg', '["Both a and c","Both b and c","Only a","Both a and b"]'::jsonb, null, 3, 1, 86),

('10000000-0000-4000-8000-000000000088', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'Which of the following states/UTs has the first 100% fully digital literate Panchayat in India?',
 null, '["Delhi","Puducherry","Maharashtra","Kerala"]'::jsonb, null, 3, 1, 87),

('10000000-0000-4000-8000-000000000089', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'Former minister of the state and former president of BJP alliance partner IPFT _____________ received the Padma Shri award (posthumously) in 2023.',
 null, '["Prabhat Choudhury","Narendra Chandra Debbarma","Rebati Mohan Das","Pinaki Das Chowdhury"]'::jsonb, null, 1, 1, 88),

('10000000-0000-4000-8000-000000000090', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'Sakewa is a religious festival celebrated by the Kirat Khambu Rai community of ________.',
 null, '["Arunachal Pradesh","Sikkim","Himachal Pradesh","Goa"]'::jsonb, null, 1, 1, 89),

('10000000-0000-4000-8000-000000000091', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'The growth rate of India’s population has been declining since __________.',
 null, '["1971","1991","1951","1981"]'::jsonb, null, 3, 1, 90),

('10000000-0000-4000-8000-000000000092', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'As of March 2024, who among the following is the Chairperson of the National Green Tribunal?',
 null, '["Lokeshwar Singh Panta","Prakash Shrivastava","Ajay Narayan Jha","Swatanter Kumar"]'::jsonb, null, 1, 1, 91),

('10000000-0000-4000-8000-000000000093', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'According to the Census of India 2011, most people had out-migrated from _____ to other states in India.',
 null, '["Uttar Pradesh and Bihar","Rajasthan and Gujarat","Uttar Pradesh and Madhya Pradesh","Maharashtra and Gujarat"]'::jsonb, null, 0, 1, 92),

('10000000-0000-4000-8000-000000000094', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'National Institute of Mountaineering and Adventure Sports (NIMAS) is located at ______.',
 null, '["Mizoram","Nagaland","Himachal Pradesh","Arunachal Pradesh"]'::jsonb, null, 3, 1, 93),

('10000000-0000-4000-8000-000000000095', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'How many squares are there on a chessboard?',
 null, '["69","67","68","64"]'::jsonb, null, 3, 1, 94),

('10000000-0000-4000-8000-000000000096', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'In which part of the Constitution will you find the six broad categories of Fundamental Rights?',
 null, '["Part II","Part III","Part IV","Part I"]'::jsonb, null, 1, 1, 95),

('10000000-0000-4000-8000-000000000097', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'The financial year in India starts from 1st April and ends on ________.',
 null, '["30th June","31st March","31st July","31st May"]'::jsonb, null, 1, 1, 96),

('10000000-0000-4000-8000-000000000098', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'What is the balance of trade of a country?',
 null, '["Ratio of international trade","Number of exports","Difference between imports and exports","Number of imports"]'::jsonb, null, 2, 1, 97),

('10000000-0000-4000-8000-000000000099', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'The peninsular plateau of India was a part of which continent earlier?',
 null, '["South America","Europe","Africa","North America"]'::jsonb, null, 2, 1, 98),

('10000000-0000-4000-8000-000000000100', 'ssc-chsl-2024-jul01-s1', '00000000-0000-4000-8000-000000000004',
 'In which year did Johannes Nicolaus Bronsted and Thomas Martin Lowry propose the fundamental concept of acids and bases?',
 null, '["1928","1921","1925","1923"]'::jsonb, null, 3, 1, 99);
