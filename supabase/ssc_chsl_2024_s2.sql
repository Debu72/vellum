-- SSC CHSL 2024 Tier I (01/07/2024, 11:45 AM - 12:45 PM - Shift 2)
-- Run this script in your Supabase Dashboard -> SQL Editor.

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
    'ssc-chsl-2024-jul01-s2',
    'ssc-chsl',
    'Tier I — 01 July 2024 (Shift 2)',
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

delete from public.questions where paper_id = 'ssc-chsl-2024-jul01-s2';
delete from public.sections where paper_id = 'ssc-chsl-2024-jul01-s2';

insert into public.sections (id, paper_id, name, duration_min, sort_order) values
  ('00000000-0000-4000-8000-000000000011', 'ssc-chsl-2024-jul01-s2', 'English Language', 15, 0),
  ('00000000-0000-4000-8000-000000000012', 'ssc-chsl-2024-jul01-s2', 'General Intelligence', 15, 1),
  ('00000000-0000-4000-8000-000000000013', 'ssc-chsl-2024-jul01-s2', 'Quantitative Aptitude', 15, 2),
  ('00000000-0000-4000-8000-000000000014', 'ssc-chsl-2024-jul01-s2', 'General Awareness', 15, 3);

insert into public.questions (id, paper_id, section_id, text, image_url, options, option_images, answer, marks, sort_order) values
-- ============================================================================
-- Section 1: English Language (Q1 - Q25)
-- ============================================================================
('20000000-0000-4000-8000-000000000001', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'The given sentence is divided into four segments. Select the option that has the segment with a grammatical error.' || E'\n' || 'She always / likes to / show on / her wealth.',
 null, '["show on","she always","likes to","her wealth."]'::jsonb, null, 0, 1, 0),

('20000000-0000-4000-8000-000000000002', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Parts of the following sentence have been underlined and given as options. Select the option that contains an error.' || E'\n' || '[If it] [will rain] tomorrow, [I will] stay [at home].',
 null, '["I will","at home","will rain","If it"]'::jsonb, null, 2, 1, 1),

('20000000-0000-4000-8000-000000000003', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'The following sentence has been split into four segments. Identify the segment that contains a grammatical error.' || E'\n' || 'Hard had she / thrown the basketball / when it fell / on the ground.',
 null, '["when it fell","on the ground","thrown the basketball","Hard had she"]'::jsonb, null, 3, 1, 2),

('20000000-0000-4000-8000-000000000004', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Parts of the following sentence have been given as options. Select the option that contains an error.' || E'\n' || 'Ramayana is an ancient Sanskrit epic; it is believed to be written around 500 BC to 100 BC.',
 null, '["Ramayana is an ancient","Sanskrit epic; it is","believed to be written","around 500 BC to 100 BC."]'::jsonb, null, 0, 1, 3),

('20000000-0000-4000-8000-000000000005', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Comprehension: Read the passage carefully and select the most appropriate option to fill in blank number 1.' || E'\n\n' || 'The period from 1858-1905 was the seed time of Indian nationalism; and the early nationalists (1) ________ the seeds well and deep. Instead of basing their nationalism or appeals to (2) ___________ sentiments and passing emotions, or abstract rights of freedom and liberty, or on obscurantist appeals to the past, they (3) _______ it in a hard-headed and penetrating analysis of the complex mechanism of modern imperialism and the chief contradiction between the interests of the Indian people and British rule. The result was that they (4) ___________ a common political and economic programme which (5) ___________ rather than divided the different sections of the people. Later on, the Indian people could gather around this programme and wage powerful struggles.',
 null, '["buried","scattered","threw","sowed"]'::jsonb, null, 3, 1, 4),

('20000000-0000-4000-8000-000000000006', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Comprehension: Read the passage carefully and select the most appropriate option to fill in blank number 2.' || E'\n\n' || 'The period from 1858-1905 was the seed time of Indian nationalism; and the early nationalists (1) ________ the seeds well and deep. Instead of basing their nationalism or appeals to (2) ___________ sentiments and passing emotions, or abstract rights of freedom and liberty, or on obscurantist appeals to the past, they (3) _______ it in a hard-headed and penetrating analysis of the complex mechanism of modern imperialism and the chief contradiction between the interests of the Indian people and British rule. The result was that they (4) ___________ a common political and economic programme which (5) ___________ rather than divided the different sections of the people. Later on, the Indian people could gather around this programme and wage powerful struggles.',
 null, '["shallow","grounded","profound","deep"]'::jsonb, null, 0, 1, 5),

('20000000-0000-4000-8000-000000000007', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Comprehension: Read the passage carefully and select the most appropriate option to fill in blank number 3.' || E'\n\n' || 'The period from 1858-1905 was the seed time of Indian nationalism; and the early nationalists (1) ________ the seeds well and deep. Instead of basing their nationalism or appeals to (2) ___________ sentiments and passing emotions, or abstract rights of freedom and liberty, or on obscurantist appeals to the past, they (3) _______ it in a hard-headed and penetrating analysis of the complex mechanism of modern imperialism and the chief contradiction between the interests of the Indian people and British rule. The result was that they (4) ___________ a common political and economic programme which (5) ___________ rather than divided the different sections of the people. Later on, the Indian people could gather around this programme and wage powerful struggles.',
 null, '["controlled","rooted","drove","minded"]'::jsonb, null, 1, 1, 6),

('20000000-0000-4000-8000-000000000008', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Comprehension: Read the passage carefully and select the most appropriate option to fill in blank number 4.' || E'\n\n' || 'The period from 1858-1905 was the seed time of Indian nationalism; and the early nationalists (1) ________ the seeds well and deep. Instead of basing their nationalism or appeals to (2) ___________ sentiments and passing emotions, or abstract rights of freedom and liberty, or on obscurantist appeals to the past, they (3) _______ it in a hard-headed and penetrating analysis of the complex mechanism of modern imperialism and the chief contradiction between the interests of the Indian people and British rule. The result was that they (4) ___________ a common political and economic programme which (5) ___________ rather than divided the different sections of the people. Later on, the Indian people could gather around this programme and wage powerful struggles.',
 null, '["evolved","banished","uprooted","collapsed"]'::jsonb, null, 0, 1, 7),

('20000000-0000-4000-8000-000000000009', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Comprehension: Read the passage carefully and select the most appropriate option to fill in blank number 5.' || E'\n\n' || 'The period from 1858-1905 was the seed time of Indian nationalism; and the early nationalists (1) ________ the seeds well and deep. Instead of basing their nationalism or appeals to (2) ___________ sentiments and passing emotions, or abstract rights of freedom and liberty, or on obscurantist appeals to the past, they (3) _______ it in a hard-headed and penetrating analysis of the complex mechanism of modern imperialism and the chief contradiction between the interests of the Indian people and British rule. The result was that they (4) ___________ a common political and economic programme which (5) ___________ rather than divided the different sections of the people. Later on, the Indian people could gather around this programme and wage powerful struggles.',
 null, '["united","dissolved","classified","complicated"]'::jsonb, null, 0, 1, 8),

('20000000-0000-4000-8000-000000000010', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Select the most appropriate option to fill in the blank.' || E'\n' || 'It took 4 hours straight to ___________ the deal with the regional company.',
 null, '["stop","get","perform","close"]'::jsonb, null, 3, 1, 9),

('20000000-0000-4000-8000-000000000011', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Select the most appropriate option that can substitute the underlined segment in the given sentence.' || E'\n' || 'As I have no time to discuss the points, [so I wrote a email to her].',
 null, '["so I wrote an e-mail for her","so I wrote a e-mail to her","I write an email to her","I wrote an email to her"]'::jsonb, null, 3, 1, 10),

('20000000-0000-4000-8000-000000000012', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Select the most appropriate meaning of the given idiom.' || E'\n' || 'At one’s fingertips',
 null, '["To be unaware of something","To take revenge","Out of reach","To have complete knowledge"]'::jsonb, null, 3, 1, 11),

('20000000-0000-4000-8000-000000000013', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Select the most appropriate ANTONYM of the given word.' || E'\n' || 'Resistance',
 null, '["Awareness","Tolerance","Tenderness","Reliance"]'::jsonb, null, 1, 1, 12),

('20000000-0000-4000-8000-000000000014', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Select the most appropriate option that can replace the bracketed word segment in the following sentence.' || E'\n' || 'Children should avoid giving out personal details online (which will) identify them or their location.',
 null, '["what will","that could","whichever can","which might lead"]'::jsonb, null, 1, 1, 13),

('20000000-0000-4000-8000-000000000015', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Select the most appropriate ANTONYM of the underlined word.' || E'\n' || 'The rocky terrain made the hike difficult and [strenuous].',
 null, '["Demanding","Lively","Intense","Easy"]'::jsonb, null, 3, 1, 14),

('20000000-0000-4000-8000-000000000016', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Select the most appropriate option that can substitute the underlined segment in the given sentence.' || E'\n' || 'The road which [connecting] the two states is overcrowded.',
 null, '["connected","connects","has connecting","have connected"]'::jsonb, null, 1, 1, 15),

('20000000-0000-4000-8000-000000000017', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Select the most appropriate ANTONYM of the underlined word in the given sentence.' || E'\n' || 'Ria is liked by everyone as she is very [amicable].',
 null, '["Hateful","Unfriendly","Stupid","Dangerous"]'::jsonb, null, 1, 1, 16),

('20000000-0000-4000-8000-000000000018', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Select the option that can be used as a one-word substitute for the given group of words.' || E'\n' || 'Hospital for people with mental illnesses',
 null, '["Hangar","Druggist","Asylum","Shelter"]'::jsonb, null, 2, 1, 17),

('20000000-0000-4000-8000-000000000019', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Select the INCORRECTLY spelt word in the given sentence.' || E'\n' || 'A distinguished academecian, Amartya Sen has taught in India, Britain and the United States.',
 null, '["Academecian","Taught","Britain","Distinguished"]'::jsonb, null, 0, 1, 18),

('20000000-0000-4000-8000-000000000020', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Select the most appropriate meaning of the underlined idiom.' || E'\n' || 'Teja followed his friend’s advice so now he is [in deep water].',
 null, '["In deep thoughts","In dilemma","In trouble","In good position"]'::jsonb, null, 2, 1, 19),

('20000000-0000-4000-8000-000000000021', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Select the most appropriate ANTONYM of the underlined word in the given sentence.' || E'\n' || 'The committee [deposed] him from his office.',
 null, '["Interacted","Demolished","Promoted","Segregated"]'::jsonb, null, 2, 1, 20),

('20000000-0000-4000-8000-000000000022', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Select the most appropriate ANTONYM of the underlined word.' || E'\n' || 'Language [interacts] with all aspects of human life and society.',
 null, '["co-operates","interrelates","disconnects","intermingles"]'::jsonb, null, 2, 1, 21),

('20000000-0000-4000-8000-000000000023', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Select the INCORRECTLY spelt word.',
 null, '["Category","Hygiene","Congratulate","Aquire"]'::jsonb, null, 3, 1, 22),

('20000000-0000-4000-8000-000000000024', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Select the most appropriate ANTONYM of the given word.' || E'\n' || 'Beautiful',
 null, '["Pungent","Stingy","Slimy","Ugly"]'::jsonb, null, 3, 1, 23),

('20000000-0000-4000-8000-000000000025', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000011',
 'Select the most appropriate ANTONYM of the word ''Defeat'' in the given sentence.' || E'\n' || 'The first battle of Panipat was fought on 21 April 1526, where Babur introduced canon warfare and was able to gain victory on Delhi and subjugated sultanate ruler Ibrahim Lodi.',
 null, '["gain","subjugated","warfare","victory"]'::jsonb, null, 3, 1, 24),

-- ============================================================================
-- Section 2: General Intelligence (Q1 - Q25)
-- ============================================================================
('20000000-0000-4000-8000-000000000026', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'Select the combination of letters that when sequentially placed in the blanks of the given series will complete the series.' || E'\n' || 'K J _ H I J K I _ J M _ E J _ K',
 null, '["GIJO","IGJO","IMKR","KJOM"]'::jsonb, null, 1, 1, 25),

('20000000-0000-4000-8000-000000000027', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 '''Q + R'' means ''Q is the father of R''' || E'\n' || '''Q – R'' means ''Q is the wife of R''' || E'\n' || '''Q × R'' means ''Q is the brother of R''' || E'\n' || '''Q ÷ R'' means ''Q is the daughter of R''.' || E'\n' || 'What does ''M – N + O'' mean?',
 null, '["M is the brother of O","M is the daughter of O","M is the mother of O","M is the father of O"]'::jsonb, null, 2, 1, 26),

('20000000-0000-4000-8000-000000000028', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'What would be the word on the opposite side of ''Blue'' if the given sheet is folded to form a cube?',
 '/images/ssc-chsl-2024-s2/gi-q3.svg', '["Black","Red","Pink","White"]'::jsonb, null, 0, 1, 27),

('20000000-0000-4000-8000-000000000029', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'Select the correct mirror image of the given combination when the mirror is placed at MN as shown below.',
 '/images/ssc-chsl-2024-s2/gi-q4-prompt.svg',
 '["Option 1","Option 2","Option 3","Option 4"]'::jsonb,
 '["/images/ssc-chsl-2024-s2/gi-q4-opt1.svg","/images/ssc-chsl-2024-s2/gi-q4-opt2.svg","/images/ssc-chsl-2024-s2/gi-q4-opt3.svg","/images/ssc-chsl-2024-s2/gi-q4-opt4.svg"]'::jsonb,
 0, 1, 28),

('20000000-0000-4000-8000-000000000030', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'In this question, three statements are given, followed by three conclusions numbered I, II and III. Decide which of the conclusion(s) logically follows/follow from the statements.' || E'\n' || 'Statements: All rings are earrings. Some rings are chains. All chains are bangles.' || E'\n' || 'Conclusions: I. Some rings are bangles. II. Some earrings are bangles. III. Some chains are earrings.',
 null, '["Both conclusions II and III follow.","All conclusions I, II and III follow.","Both conclusions I and III follow.","Both conclusions I and II follow."]'::jsonb, null, 1, 1, 29),

('20000000-0000-4000-8000-000000000031', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'Select the word-pair that best represents a similar relationship to the one expressed in the pair of words given below.' || E'\n' || 'Hand : Wrist',
 null, '["Skull : Stomach","Muscle : Bone","Ear : Hair","Foot : Ankle"]'::jsonb, null, 3, 1, 30),

('20000000-0000-4000-8000-000000000032', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'Based on the alphabetical order, three of the following four letter-clusters are alike in a certain way and thus form a group. Which letter-cluster does not belong to that group?',
 null, '["QNL","ROL","WTQ","LIF"]'::jsonb, null, 0, 1, 31),

('20000000-0000-4000-8000-000000000033', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'Select the set in which the numbers are related in the same way as are the numbers of the following sets.' || E'\n' || '(21, 34, 76)' || E'\n' || '(39, 26, 104)',
 null, '["(34, 25, 102)","(37, 43, 127)","(25, 31, 108)","(28, 23, 79)"]'::jsonb, null, 3, 1, 32),

('20000000-0000-4000-8000-000000000034', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'Which figure should replace the question mark (?) if the following figure series were to be continued?',
 '/images/ssc-chsl-2024-s2/gi-q9-prompt.svg',
 '["Figure 1","Figure 2","Figure 3","Figure 4"]'::jsonb,
 '["/images/ssc-chsl-2024-s2/gi-q9-opt1.svg","/images/ssc-chsl-2024-s2/gi-q9-opt2.svg","/images/ssc-chsl-2024-s2/gi-q9-opt3.svg","/images/ssc-chsl-2024-s2/gi-q9-opt4.svg"]'::jsonb,
 1, 1, 33),

('20000000-0000-4000-8000-000000000035', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'How many squares are there in the given figure?',
 '/images/ssc-chsl-2024-s2/gi-q10.svg', '["9","11","12","10"]'::jsonb, null, 1, 1, 34),

('20000000-0000-4000-8000-000000000036', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'If ''T'' stands for ''×'', ''M'' stands for ''+'', ''K'' stands for ''÷'' and ''G'' stands for ''–'', what will come in place of the question mark (?) in the following equation?' || E'\n' || '100 K 5 M 73 T 48 M 56 G 23 = ?',
 null, '["3500","3560","3557","3575"]'::jsonb, null, 2, 1, 35),

('20000000-0000-4000-8000-000000000037', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'In a certain code language, ''KIOSK'' is coded as ''LJRTL'' and ''FLAME'' is coded as ''GMDNF''. What is the code for ''ENJOY'' in the given code language?',
 null, '["EMOQY","FOMPZ","ENOQZ","GNMRY"]'::jsonb, null, 1, 1, 36),

('20000000-0000-4000-8000-000000000038', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 '11 is related to 55 following a certain logic. Following the same logic, 22 is related to 110. To which of the following is 44 related following the same logic?',
 null, '["230","200","220","210"]'::jsonb, null, 2, 1, 37),

('20000000-0000-4000-8000-000000000039', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'What would be the letter on the opposite side of ''K'' if the given sheet is folded to form a cube?',
 '/images/ssc-chsl-2024-s2/gi-q14.svg', '["L","M","H","I"]'::jsonb, null, 1, 1, 38),

('20000000-0000-4000-8000-000000000040', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'What will come in the place of ''?'' in the following equation, if ''+'' and ''÷'' are interchanged and ''×'' and ''–'' are interchanged?' || E'\n' || '21 + 3 – 7 ÷ 11 × 4 = ?',
 null, '["63","48","51","56"]'::jsonb, null, 3, 1, 39),

('20000000-0000-4000-8000-000000000041', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'Select the option figure in which the given figure (X) is embedded as its part (rotation is NOT allowed).',
 '/images/ssc-chsl-2024-s2/gi-q16-prompt.svg',
 '["Option 1","Option 2","Option 3","Option 4"]'::jsonb,
 '["/images/ssc-chsl-2024-s2/gi-q16-opt1.svg","/images/ssc-chsl-2024-s2/gi-q16-opt2.svg","/images/ssc-chsl-2024-s2/gi-q16-opt3.svg","/images/ssc-chsl-2024-s2/gi-q16-opt4.svg"]'::jsonb,
 3, 1, 40),

('20000000-0000-4000-8000-000000000042', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'What should come in place of ? in the given series based on the English alphabetical order?' || E'\n' || 'ZRJ   EUK   JXL   ?   TDN',
 null, '["OAM","HST","WNE","QHR"]'::jsonb, null, 0, 1, 41),

('20000000-0000-4000-8000-000000000043', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'What should come in place of the question mark (?) in the given series?' || E'\n' || '162, 167, 172, 177, 182, ?',
 null, '["187","186","188","185"]'::jsonb, null, 0, 1, 42),

('20000000-0000-4000-8000-000000000044', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'In a certain code language, ''messages are encrypted'' is written as ''tg gc mz'' and ''are you coming'' is written as ''ze fp mz''. How is ''are'' written in the given language?',
 null, '["mz","fp","ze","gc"]'::jsonb, null, 0, 1, 43),

('20000000-0000-4000-8000-000000000045', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'Select the correct mirror image of the given figure when the mirror is placed at MN as shown below.',
 '/images/ssc-chsl-2024-s2/gi-q20-prompt.svg',
 '["Option 1","Option 2","Option 3","Option 4"]'::jsonb,
 '["/images/ssc-chsl-2024-s2/gi-q20-opt1.svg","/images/ssc-chsl-2024-s2/gi-q20-opt2.svg","/images/ssc-chsl-2024-s2/gi-q20-opt3.svg","/images/ssc-chsl-2024-s2/gi-q20-opt4.svg"]'::jsonb,
 0, 1, 44),

('20000000-0000-4000-8000-000000000046', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'If 15 December 2006 is a Friday, then what will the day of the week on 13 October 2009?',
 null, '["Monday","Friday","Saturday","Tuesday"]'::jsonb, null, 3, 1, 45),

('20000000-0000-4000-8000-000000000047', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'Which of the following numbers will replace the question mark (?) in the given series?' || E'\n' || '54   58.7   64.4   71.1   78.8   ?',
 null, '["86.8","87.5","84.4","85.1"]'::jsonb, null, 1, 1, 46),

('20000000-0000-4000-8000-000000000048', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'If ''Z'' stands for ''÷'', ''Q'' stands for ''×'', ''H'' stands for ''+'' and ''E'' stands for ''–'', what will come in place of the question mark (?) in the following equation?' || E'\n' || '17 H 23 Q 42 Z 7 E 13 = ?',
 null, '["975","785","142","688"]'::jsonb, null, 2, 1, 47),

('20000000-0000-4000-8000-000000000049', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'Select the word-pair that best represents a similar relationship to the one expressed in the pair of words given below.' || E'\n' || 'Continue – Interrupt',
 null, '["Connect – Join","Safe – Secure","Cow – Buffalo","Attic – Common"]'::jsonb, null, 3, 1, 48),

('20000000-0000-4000-8000-000000000050', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000012',
 'If 6 May 2005 is a Friday, then what will the day of the week on 25 September 2018?',
 null, '["Tuesday","Thursday","Sunday","Friday"]'::jsonb, null, 0, 1, 49),

-- ============================================================================
-- Section 3: Quantitative Aptitude (Q1 - Q25)
-- ============================================================================
('20000000-0000-4000-8000-000000000051', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'The age of the older of two boys is thrice that of the younger. 9 years ago it was five times that of the younger. Find the present age of each.',
 null, '["15 years, 45 years","12 years, 36 years","17 years, 51 years","18 years, 54 years"]'::jsonb, null, 3, 1, 50),

('20000000-0000-4000-8000-000000000052', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'The price of an electric bike was ₹1,25,000 last year. This year, its price got decreased by 30%. What is the price (in ₹) of the electric bike this year?',
 null, '["86,000","87,500","86,500","87,000"]'::jsonb, null, 1, 1, 51),

('20000000-0000-4000-8000-000000000053', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'The respective ratio between numerical values of the curved surface area and the volume of a right circular cylinder is 2 : 3. If the respective ratio between the radius and the height of the cylinder is 3 : 7, what is the total surface area of the cylinder?',
 null, '["62π cm²","60π cm²","45π cm²","65π cm²"]'::jsonb, null, 1, 1, 52),

('20000000-0000-4000-8000-000000000054', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'Find the number when successively divided by 3, 5 and 7 leaves remainder 2, 1 and 3, respectively, and the last quotient is 3.',
 null, '["360","362","365","367"]'::jsonb, null, 2, 1, 53),

('20000000-0000-4000-8000-000000000055', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'In a circle, ABCD is a cyclic quadrilateral in which AE is drawn parallel to CD, and BA is produced to F. If ∠ABC = 85° and ∠FAE = 24°, find the value of ∠BCD.',
 null, '["125°","115°","124°","119°"]'::jsonb, null, 3, 1, 54),

('20000000-0000-4000-8000-000000000056', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'If 18 toys out of 75 toys are for boys and the rest are for girls, what is the percentage of girls toys?',
 null, '["18%","57%","67%","76%"]'::jsonb, null, 3, 1, 55),

('20000000-0000-4000-8000-000000000057', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'A person drives 110 miles at 55 miles per hour, he drives the next 120 miles at 60 miles per hour, and then he drives the next 60 miles in an hour. What is his average speed for the entire journey in miles per hour?',
 null, '["58","55","63","60"]'::jsonb, null, 0, 1, 56),

('20000000-0000-4000-8000-000000000058', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'In a ∆ABC, two medians AD and BE intersect at G at right angles. If AD = 18 cm and BE = 12 cm, then the length of BD is equal to:',
 null, '["10 cm","15 cm","8 cm","20 cm"]'::jsonb, null, 0, 1, 57),

('20000000-0000-4000-8000-000000000059', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'What is the value of the following expression?' || E'\n' || '4/7 × 4 1/2 ÷ 5 1/3 of 2 1/2 − (7 7/8 ÷ 5 1/9 of 9 9/20) + 1/2',
 null, '["853 / 1610","1093 / 111","1113 / 856","1759 / 3250"]'::jsonb, null, 0, 1, 58),

('20000000-0000-4000-8000-000000000060', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'The surface areas of two spheres are in the ratio 25 : 36. What is the ratio of their volumes?',
 null, '["25 / 36","36 / 115","125 / 216","36 / 125"]'::jsonb, null, 2, 1, 59),

('20000000-0000-4000-8000-000000000061', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'The following bar graph shows the sales (in thousands) of magazines from six branches (A, B, C, D, E and F) of a publishing company during two consecutive years 2021 and 2022.' || E'\n' || 'What percent of the average sales of branches A, B and C in 2022 is the average sales of branches A, C and F in 2021?',
 '/images/ssc-chsl-2024-s2/quant-q11.svg', '["86.2%","88.4%","87.5%","82.3%"]'::jsonb, null, 2, 1, 60),

('20000000-0000-4000-8000-000000000062', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'A and B can do a piece of work in eight days and B alone can do it in 16 days. In how many days, can A do it alone?',
 null, '["24 days","10 days","18 days","16 days"]'::jsonb, null, 3, 1, 61),

('20000000-0000-4000-8000-000000000063', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'If sin θ = 2xy / (x² + y²), then the value of tan θ is:',
 null, '["(x² + y²) / (x² − y²)","2xy / (x² − y²)","(x² − y²) / 2xy","(x² − y²) / (x² + y²)"]'::jsonb, null, 1, 1, 62),

('20000000-0000-4000-8000-000000000064', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'PQ is a diameter of a circle with centre O. The tangents at R meets PQ produced at A. If ∠RPQ = 27°, then measure of ∠RQP is:',
 null, '["63°","54°","153°","27°"]'::jsonb, null, 0, 1, 63),

('20000000-0000-4000-8000-000000000065', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'Ram travelled an equal distance with the speed of 40 km/hr, 45 km/hr and 60 km/hr. What is the average speed of Ram during the whole journey? Correct to two decimal places.',
 null, '["66.94 km/hr","94.66 km/hr","64.96 km/hr","46.96 km/hr"]'::jsonb, null, 3, 1, 64),

('20000000-0000-4000-8000-000000000066', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'Three persons ran for office and got 1136, 7636 and 11628 votes, respectively. What was the winning candidate''s percentage of the total votes?',
 null, '["52%","61%","59%","57%"]'::jsonb, null, 3, 1, 65),

('20000000-0000-4000-8000-000000000067', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'Ravi sells his goods at a 25% loss on cost price but uses 45% less weight. What is his percentage profit or loss?',
 null, '["Profit, 47 9/10 %","Loss, 36 4/11 %","Loss, 47 9/10 %","Profit, 36 4/11 %"]'::jsonb, null, 3, 1, 66),

('20000000-0000-4000-8000-000000000068', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'Two circles touch each other at a point O. AB is a simple common tangent to both the circles touching at point A and point B. If radii of the circles are 9 cm and 4 cm, then find AB.',
 null, '["72 cm","144 cm","12 cm","24 cm"]'::jsonb, null, 2, 1, 67),

('20000000-0000-4000-8000-000000000069', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'If 2³ : 8⁵·⁰⁶ :: 8⁻⁴·⁰⁶ : x, find the value of x.',
 null, '["1 / 2³","1","2³","0"]'::jsonb, null, 1, 1, 68),

('20000000-0000-4000-8000-000000000070', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'The following graph shows the production (in thousands) of two types (A and B) of cars by a company over the years 2016 to 2021.' || E'\n' || 'In how many of the given years was the production of type A cars more than the average production of this type car in the given years?',
 '/images/ssc-chsl-2024-s2/quant-q20.svg', '["2","3","1","4"]'::jsonb, null, 1, 1, 69),

('20000000-0000-4000-8000-000000000071', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'The given table shows the marks obtained by 100 students out of 50 marks in Mathematics and Physics in an examination.' || E'\n' || 'If at least 60% marks in Physics are required for pursuing higher studies in Physics, how many students will be eligible to pursue higher studies in Physics?',
 '/images/ssc-chsl-2024-s2/quant-q21.svg', '["27","81","66","21"]'::jsonb, null, 3, 1, 70),

('20000000-0000-4000-8000-000000000072', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'Reshma took a loan of ₹12,00,000 with simple interest for as many years as the rate of interest. If she paid ₹9,72,000 as interest at the end of the loan period, what was the rate of interest per annum?',
 null, '["7.5%","8%","8.7%","9%"]'::jsonb, null, 3, 1, 71),

('20000000-0000-4000-8000-000000000073', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'The value of (7 + 8 × 7 ÷ 8 + 7 ÷ 7 ÷ 7) / (3 + 3 × 3 ÷ 3 + 5 ÷ 5 ÷ 5) is:',
 null, '["3 27/217","1 81/217","2 61/217","1 31/217"]'::jsonb, null, 2, 1, 72),

('20000000-0000-4000-8000-000000000074', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'The sides of a cuboid are in the ratio 3 : 4 : 5 and its surface area is equal to the surface area of the cube with side 6 units. What is the approximate volume of the cuboid?',
 null, '["210","150","240","180"]'::jsonb, null, 0, 1, 73),

('20000000-0000-4000-8000-000000000075', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000013',
 'Study the given chart and answer the question that follows. The chart details the sale of fruits in different months.' || E'\n' || 'In which month was the sale of Melons the lowest and by how much was it more than the sale of Oranges in that month?',
 '/images/ssc-chsl-2024-s2/quant-q25.svg', '["June, 4","June, 3","April, 3","May, 3"]'::jsonb, null, 1, 1, 74),

-- ============================================================================
-- Section 4: General Awareness (Q1 - Q25)
-- ============================================================================
('20000000-0000-4000-8000-000000000076', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'Which of the following is NOT a stringed instrument?',
 null, '["Flute","Violin","Mandolin","Guitar"]'::jsonb, null, 0, 1, 75),

('20000000-0000-4000-8000-000000000077', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'Which power were the Badami (or Vatapi) Chalukyas originally subjects of?',
 null, '["Hoysalas","Pallavas","Pandyas","Kadambas"]'::jsonb, null, 3, 1, 76),

('20000000-0000-4000-8000-000000000078', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'According to the National Crime Records Bureau data, from 2016 to 2019, suicide cases due to unemployment have increased by _________.',
 null, '["21%","24%","18%","20%"]'::jsonb, null, 1, 1, 77),

('20000000-0000-4000-8000-000000000079', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'When was the Swarnajayanti Gram Swarozgar Yojana (SGSY) launched by the Government of India?',
 null, '["1995","1999","2000","1991"]'::jsonb, null, 1, 1, 78),

('20000000-0000-4000-8000-000000000080', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'In the given main characteristics of farming which is NOT a characteristic of the Indian commercial farming?',
 null, '["Slash and burn","Chemical fertilisers","Insecticides and pesticides","High yielding variety seeds"]'::jsonb, null, 0, 1, 79),

('20000000-0000-4000-8000-000000000081', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'ICC World Cup (cricket) 2023 was hosted by ______.',
 null, '["India","India and Bangladesh","India, Sri Lanka and Bangladesh","India and Sri Lanka"]'::jsonb, null, 0, 1, 80),

('20000000-0000-4000-8000-000000000082', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'Who was the chief coordinator for the G20 summit which held in India in 2023?',
 null, '["S Jaishankar","Vinay Kwatra","Harsh Vardhan Shringla","Vijay Gokhale"]'::jsonb, null, 2, 1, 81),

('20000000-0000-4000-8000-000000000083', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'On 26 January 1950 India became:',
 null, '["a sovereign, democratic, republic state","a socialist and secular state","an independent state","a unitary state"]'::jsonb, null, 0, 1, 82),

('20000000-0000-4000-8000-000000000084', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'Which of the following is NOT one of the main pillars of the ‘Namami Gange Programme’, launched by the Government of India in 2014?',
 null, '["Sewerage Treatment Infrastructure","River-Front Development","Industrial Effluent Monitoring","River Linkage Development"]'::jsonb, null, 3, 1, 83),

('20000000-0000-4000-8000-000000000085', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'The song ‘Teri mitti’ is from which of the following movies?',
 null, '["Kesari","Rajniti","Satya Mev Jayte","Jai Ho"]'::jsonb, null, 0, 1, 84),

('20000000-0000-4000-8000-000000000086', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'Which of the following statements about eutrophication is correct?',
 null, '["It happens when too much carbon enriches the water, causing excessive growth of bacteria and reduced growth of plants.","It happens when too less nitrogen is present in the water, causing reduced growth of plants and algae.","It is a beneficial process for environment restoration.","It happens when too much nitrogen enriches the water, causing excessive growth of plants and algae."]'::jsonb, null, 3, 1, 85),

('20000000-0000-4000-8000-000000000087', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'Mohammad Yunus established which of the following banks in 1983?',
 null, '["Indian Bank","Union Bank","State Bank","Grameen Bank"]'::jsonb, null, 3, 1, 86),

('20000000-0000-4000-8000-000000000088', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'In which year did Robert Brown observe the zigzag movement of colloidal particles in solution?',
 null, '["1829","1826","1828","1827"]'::jsonb, null, 3, 1, 87),

('20000000-0000-4000-8000-000000000089', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'Which of the following are needed for Skype to function on a computer?' || E'\n' || '1) A web cam  2) A microphone  3) A speaker',
 null, '["Only 1 and 3","1, 2 and 3","Only 2 and 3","Only 1 and 2"]'::jsonb, null, 1, 1, 88),

('20000000-0000-4000-8000-000000000090', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'In year 2023, the Government of India launched which of the following schemes to bring Indian-origin researchers to higher educational institutions in the country?',
 null, '["VAIBHAV","AMANTRAN","VAPSI","SEEKHO"]'::jsonb, null, 0, 1, 89),

('20000000-0000-4000-8000-000000000091', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'Which is, by far, the closest dwarf planet orbiting at only 2.8 times Earth’s distance from the sun?',
 null, '["Makemake","Pluto","Eris","Ceres"]'::jsonb, null, 3, 1, 90),

('20000000-0000-4000-8000-000000000092', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'According to Global Multidimensional poverty index (2022), which of the following groups of states is included in top 10 poorest states of India?',
 null, '["Punjab and Gujarat","Manipur and Nagaland","Karnataka and Tamil Nadu","Meghalaya and Madhya Pradesh"]'::jsonb, null, 3, 1, 91),

('20000000-0000-4000-8000-000000000093', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'The default width of a column in MS-Excel is:',
 null, '["7 characters","9 characters","8 characters","6 characters"]'::jsonb, null, 2, 1, 92),

('20000000-0000-4000-8000-000000000094', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'Which of the following statements is correct about the Five-Year Plan?',
 null, '["All Five-Year Plans have equal rates of growth.","The Planning Commission was constituted in 1951.","The first Five-Year Plan was started in 1951.","The President was the ex-officio chairperson of the Planning Commission."]'::jsonb, null, 2, 1, 93),

('20000000-0000-4000-8000-000000000095', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'Who among the followings won gold at the International Shooting Sport Federation (ISSF) junior world cup 2023?',
 null, '["Mahesh Pasupathy Anandakumar","Rajkanwar Singh Sandhu","Umamahesh Maddineni","Dhanush Srikanth"]'::jsonb, null, 3, 1, 94),

('20000000-0000-4000-8000-000000000096', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 '_________ is one of the first criticism of the caste system written by Mahatma Phule and published in the year 1873.',
 null, '["Gulami Ki Kahani","Gulamgiri","Bharat Mein Jaati Evam Prajaati","Jati ka Unmoolan"]'::jsonb, null, 1, 1, 95),

('20000000-0000-4000-8000-000000000097', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'Which of the following parts of the Indian Constitution is described as the ‘Magna Carta of India’?',
 null, '["Part IV","Part II","Part III","Part I"]'::jsonb, null, 2, 1, 96),

('20000000-0000-4000-8000-000000000098', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 '‘Hampi Utsava,’ which is celebrated in Karnataka, is also called ____________. The festival that captures the pomp, splendour and glory of the historical period of Karnataka is celebrated over a week.',
 null, '["Sarhul Mahotsava","Rajasi Utsava","Vijaya Utsava","Nritya Mahotsav"]'::jsonb, null, 2, 1, 97),

('20000000-0000-4000-8000-000000000099', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'Nehru Institute of Mountaineering is located at ________.',
 null, '["Leh","Jammu and Kashmir","Himachal Pradesh","Uttarakhand"]'::jsonb, null, 3, 1, 98),

('20000000-0000-4000-8000-000000000100', 'ssc-chsl-2024-jul01-s2', '00000000-0000-4000-8000-000000000014',
 'Which of the following dances developed in the monasteries of Assam?',
 null, '["Kuchipudi","Kathak","Bharatanatyam","Sattriya"]'::jsonb, null, 3, 1, 99);
