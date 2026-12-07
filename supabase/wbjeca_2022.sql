-- WBJEE JECA 2022 (Booklet Series A) — Duration: 2 Hours (120 mins), Full Marks: 120
-- Run this script in your Supabase Dashboard -> SQL Editor.

alter table public.exams add column if not exists position int not null default 0;
alter table public.exams add column if not exists accent_color text not null default '#2952cc';
alter table public.sections add column if not exists sort_order int not null default 0;
alter table public.questions add column if not exists image_url text;
alter table public.questions add column if not exists options jsonb not null default '[]'::jsonb;
alter table public.questions add column if not exists option_images jsonb;
alter table public.questions add column if not exists answer int not null default 0;
alter table public.questions add column if not exists answers jsonb;
alter table public.questions add column if not exists marks int not null default 1;
alter table public.questions add column if not exists negative_marks numeric(4,2) not null default 0;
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

insert into public.exams (id, code, name, blurb, position, accent_color) values
  (
    'wbjeca',
    'JECA',
    'JECA',
    'West Bengal MCA entrance exam',
    1,
    '#2952cc'
  )
on conflict (id) do update set
  code = excluded.code,
  name = excluded.name,
  blurb = excluded.blurb,
  position = excluded.position,
  accent_color = excluded.accent_color;

insert into public.papers (id, exam_id, title, year, difficulty, timer_mode, duration_min) values
  (
    'wbjeca-2022',
    'wbjeca',
    'JECA 2022 (Booklet Series A)',
    2022,
    'Moderate',
    'total',
    120
  )
on conflict (id) do update set
  title = excluded.title,
  year = excluded.year,
  difficulty = excluded.difficulty,
  timer_mode = excluded.timer_mode,
  duration_min = excluded.duration_min;

delete from public.questions where paper_id = 'wbjeca-2022';
delete from public.sections where paper_id = 'wbjeca-2022';

insert into public.sections (id, paper_id, name, duration_min, sort_order) values
  ('00000000-0000-4000-8000-202200000001', 'wbjeca-2022', 'Category-I (Single Choice · 1 Mark)', 120, 0),
  ('00000000-0000-4000-8000-202200000002', 'wbjeca-2022', 'Category-II (Multiple Choice · 2 Marks)', 120, 1);

insert into public.questions (id, paper_id, section_id, text, image_url, options, option_images, answer, answers, marks, negative_marks, sort_order) values
-- ============================================================================
-- Category-I: Q1 - Q80 (1 Mark each, -0.25 negative marks, Single Choice)
-- ============================================================================
('10000000-0000-4000-8000-202200000001', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'What is the output of the following program?' || E'\n' || '' || E'\n' || '#include <stdio.h>' || E'\n' || 'void main()' || E'\n' || '{' || E'\n' || '    const int a = 4;' || E'\n' || '    float b;' || E'\n' || '    b = ++a;' || E'\n' || '    printf("%d, %f", a, ++b);' || E'\n' || '}',
 null, '["Compiler error", "5, 5", "4, 5", "5, 4"]'::jsonb, null, 0, '[0]'::jsonb, 1, 0.25, 0),

('10000000-0000-4000-8000-202200000002', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'What is the output of the following program?' || E'\n' || '' || E'\n' || '#include <stdio.h>' || E'\n' || '#define I char' || E'\n' || 'void main()' || E'\n' || '{' || E'\n' || '    I i = 65;' || E'\n' || '    printf("sizeof(i) = %d", sizeof(i));' || E'\n' || '}',
 null, '["Compiler Error", "sizeof(i) = 1", "sizeof(i) = 65", "sizeof(i) = 66"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 1),

('10000000-0000-4000-8000-202200000003', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'What is the output of the following program?' || E'\n' || '' || E'\n' || '#include <stdio.h>' || E'\n' || 'void main()' || E'\n' || '{' || E'\n' || '    int x = 0, y = 0;' || E'\n' || '    if (x && y++)' || E'\n' || '        printf("%d..%d", x++, y);' || E'\n' || '    printf("%d.. %d", x, y);' || E'\n' || '}',
 null, '["0..0", "0..1", "1..1", "1..0"]'::jsonb, null, 0, '[0]'::jsonb, 1, 0.25, 2),

('10000000-0000-4000-8000-202200000004', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'What is the output of the following program?' || E'\n' || '' || E'\n' || '#include <stdio.h>' || E'\n' || 'enum colors {BLACK, BLUE, CYAN};' || E'\n' || 'void main()' || E'\n' || '{' || E'\n' || '    printf("%d..%d..%d", BLACK, BLUE, CYAN);' || E'\n' || '}',
 null, '["BLACK, BLUE, CYAN", "0..0..0", "0..1..2", "No output"]'::jsonb, null, 2, '[2]'::jsonb, 1, 0.25, 3),

('10000000-0000-4000-8000-202200000005', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'What is the output of the following program?' || E'\n' || '' || E'\n' || '#include <stdio.h>' || E'\n' || 'void main()' || E'\n' || '{' || E'\n' || '    char xy = 0;' || E'\n' || '    for (; xy > 0; xy++);' || E'\n' || '    printf("%d\n", xy);' || E'\n' || '}',
 null, '["2", "0", "Compiler error", "1"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 4),

('10000000-0000-4000-8000-202200000006', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'What is the output of the following program?' || E'\n' || '' || E'\n' || '#include <stdio.h>' || E'\n' || 'void main()' || E'\n' || '{' || E'\n' || '    int *j;' || E'\n' || '    {' || E'\n' || '        int i = 1000;' || E'\n' || '        j = &i;' || E'\n' || '    }' || E'\n' || '    printf("%d", *j);' || E'\n' || '}',
 null, '["1000", "0", "Garbage value", "Compiler error"]'::jsonb, null, 2, '[2]'::jsonb, 1, 0.25, 5),

('10000000-0000-4000-8000-202200000007', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'Which of the following statement immediately terminates the execution of a loop?',
 null, '["else", "break", "return", "goto"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 6),

('10000000-0000-4000-8000-202200000008', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'An unrestricted use of the "goto" statement is harmful because',
 null, '["it is difficult to verify program", "memory requirement is increased", "it increases execution time of the program", "compiler generates longer machine code"]'::jsonb, null, 0, '[0]'::jsonb, 1, 0.25, 7),

('10000000-0000-4000-8000-202200000009', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In object oriented programming, inheritance is a technique to',
 null, '["pass arguments and improve data hiding", "pass arguments and add features to existing classes without rewriting them", "automatically acquire features from its parent object", "improve data hiding and encapsulation"]'::jsonb, null, 2, '[2]'::jsonb, 1, 0.25, 8),

('10000000-0000-4000-8000-202200000010', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In object oriented programming, the visibility mode by default is',
 null, '["public", "private", "protected", "anywhere"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 9),

('10000000-0000-4000-8000-202200000011', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'Which statement is false based on the concept of object oriented programming?',
 null, '["Method overloading is an example of compile time polymorphism.", "Method overriding is an example of runtime polymorphism.", "Derived class does not need a base class.", "Object oriented programming supports inheritance."]'::jsonb, null, 2, '[2]'::jsonb, 1, 0.25, 10),

('10000000-0000-4000-8000-202200000012', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'Method overloading in respect of object oriented programming is',
 null, '["overloading without argument passing", "overloading the method that has same name but different parameters", "a feature in which multiple functions with different names and same parameters", "not possible"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 11),

('10000000-0000-4000-8000-202200000013', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In object oriented programming, ________ can be declared in a class template.',
 null, '["global data members", "constant data members", "static data members", "statistical data members"]'::jsonb, null, 2, '[2]'::jsonb, 1, 0.25, 12),

('10000000-0000-4000-8000-202200000014', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In object oriented programming, same function or object behaves different in different situations. It is known as',
 null, '["inheritance", "polymorphism", "memory addressing", "encapsulation"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 13),

('10000000-0000-4000-8000-202200000015', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'Which of the following class constructor will be invoked first in object oriented programming?',
 null, '["Base class", "Virtual base class", "Abstract class", "Derived class"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 14),

('10000000-0000-4000-8000-202200000016', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In object oriented programming, public members of a base class become protected member of the derived class. This situation happens in',
 null, '["Virtual inheritance", "Protected inheritance", "Private inheritance", "Public inheritance"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 15),

('10000000-0000-4000-8000-202200000017', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In unix/linux platform, which vi editor command copies the current line of the file?',
 null, '["yy", "yw", "yc", "zz"]'::jsonb, null, 0, '[0]'::jsonb, 1, 0.25, 16),

('10000000-0000-4000-8000-202200000018', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In unix/linux platform, which command is used to delete a line in vi editor?',
 null, '["p", "dd", "x", "q"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 17),

('10000000-0000-4000-8000-202200000019', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In unix/linux platform, which set is correct to move cursor within vi editor?',
 null, '["h - Move cursor up, k - Move cursor down, j - Move cursor left, l - Move cursor right.", "k - Move cursor up, j - Move cursor down, h - Move cursor left, l - Move cursor right.", "k - Move cursor up, l - Move cursor down, h - Move cursor left, j - Move cursor right.", "l - Move cursor up, j - Move cursor down, k - Move cursor left, h - Move cursor right."]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 18),

('10000000-0000-4000-8000-202200000020', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In unix/linux platform, which command is used to see path of the working directory?',
 null, '["ls", "dir", "vi", "pwd"]'::jsonb, null, 3, '[3]'::jsonb, 1, 0.25, 19),

('10000000-0000-4000-8000-202200000021', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In unix/linux platform, which command is used to view the first n number of lines of a particular file (consider the file name is "filename")?',
 null, '["head -n filename", "tail -n filename", "head-n-tail filename", "top-n filename"]'::jsonb, null, 0, '[0]'::jsonb, 1, 0.25, 20),

('10000000-0000-4000-8000-202200000022', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In unix/linux platform, which command is used to search for a pattern within a file?',
 null, '["cd", "cp", "paste", "grep"]'::jsonb, null, 3, '[3]'::jsonb, 1, 0.25, 21),

('10000000-0000-4000-8000-202200000023', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In unix/linux platform, hidden file can be viewed using',
 null, '["ls -a", "ls -l", "ls -h", "ls -k"]'::jsonb, null, 0, '[0]'::jsonb, 1, 0.25, 22),

('10000000-0000-4000-8000-202200000024', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In unix/linux platform, what is the output of the following command (consider the file name is "filename")?' || E'\n' || '' || E'\n' || 'grep -v ''hello'' filename',
 null, '["show the current directory", "show the pattern ignoring case", "show the lines which don''t match with the pattern", "show the line numbers at the time of result"]'::jsonb, null, 2, '[2]'::jsonb, 1, 0.25, 23),

('10000000-0000-4000-8000-202200000025', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In shell script, what is the output of the following program?' || E'\n' || '' || E'\n' || 'counter=1' || E'\n' || 'while [ $counter -le 10 ]' || E'\n' || 'do' || E'\n' || '    echo $counter' || E'\n' || '    ((counter++))' || E'\n' || 'done',
 null, '["lists all the numbers from 1 to 10", "lists all the odd numbers from 1 to 10", "lists all the even numbers from 1 to 10", "lists only the 10th position number"]'::jsonb, null, 0, '[0]'::jsonb, 1, 0.25, 24),

('10000000-0000-4000-8000-202200000026', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'Stack is a ________ in data structure concept.',
 null, '["basic data type", "derived data type", "float data type", "char data type"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 25),

('10000000-0000-4000-8000-202200000027', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In data structure, the stack is a linear type of data structure in which data is stored and retrieved in a ________ manner.',
 null, '["No out only in", "Last in First out", "First in First out", "Last out Last in"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 26),

('10000000-0000-4000-8000-202200000028', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In bubble sort algorithm, worst case time complexity is ________ considering ''n'' is the number of elements.',
 null, '["O(1)", "O(n²)", "O(n)", "O(n log n)"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 27),

('10000000-0000-4000-8000-202200000029', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In data structure, a binary tree with ''n'' nodes has',
 null, '["n edges", "n + 1 edges", "n - 1 edges", "n - 2 edges"]'::jsonb, null, 2, '[2]'::jsonb, 1, 0.25, 28),

('10000000-0000-4000-8000-202200000030', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'Merge sort follows ________ in data structure.',
 null, '["divide and conquer strategy", "back tracking approach", "heuristic search", "greedy approach"]'::jsonb, null, 0, '[0]'::jsonb, 1, 0.25, 29),

('10000000-0000-4000-8000-202200000031', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In data structure, maximum degree of a vertex in a typical graph with ''n'' vertices is',
 null, '["n", "n - 1", "n + 1", "2n - 1"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 30),

('10000000-0000-4000-8000-202200000032', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In data structure, a graph is represented as a pair of sets (V, E), where',
 null, '["V is the set of variables and E is the set of edges", "V is the set of vertices and E is the set of edges", "V is the set of vertices and E is the set of elements", "V is the set of variables and E is the set of elements"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 31),

('10000000-0000-4000-8000-202200000033', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In binary search tree data structure, in-order traversal means the nodes are being searched in ________ order.',
 null, '["left child node - right child node - root node", "right child node - root node - left child node", "root node - right child node - left child node", "left child node - root node - right child node"]'::jsonb, null, 3, '[3]'::jsonb, 1, 0.25, 32),

('10000000-0000-4000-8000-202200000034', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'Queue data structure can be utilized for ________ implementation.',
 null, '["radix sort", "quick sort", "recursion", "depth first search"]'::jsonb, null, 0, '[0]'::jsonb, 1, 0.25, 33),

('10000000-0000-4000-8000-202200000035', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'The hardware device used for direct memory access is known as',
 null, '["DMA scheduler", "DMA controller", "DMA disk", "DMA monitor"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 34),

('10000000-0000-4000-8000-202200000036', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'Hit ratio means',
 null, '["[number of hit / (number of hit + number of miss)]", "[number of miss / (number of hit + number of miss)]", "a negative value based on specific software", "a negative value based on specific hardware"]'::jsonb, null, 0, '[0]'::jsonb, 1, 0.25, 35),

('10000000-0000-4000-8000-202200000037', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'A suspension of a process, caused by an event external to that process and performed in such a way that the process can be resumed, is known as',
 null, '["scheduler", "interrupt", "deadlock", "virtual memory"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 36),

('10000000-0000-4000-8000-202200000038', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'Operating system supports FCFS scheduling which is ________ type.',
 null, '["viral", "non-preemptive", "preemptive", "multi-layer"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 37),

('10000000-0000-4000-8000-202200000039', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'Round robin is a type of ________ in context of operating system.',
 null, '["fragmentation", "process scheduling", "process synchronization", "deadlock"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 38),

('10000000-0000-4000-8000-202200000040', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In operating system, dispatcher module helps in ________ between the processes at CPU.',
 null, '["spawning", "processing", "killing", "switching"]'::jsonb, null, 3, '[3]'::jsonb, 1, 0.25, 39),

('10000000-0000-4000-8000-202200000041', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'Belady''s anomaly happens in ________ page replacement policy.',
 null, '["FIFO", "LRU", "LFU", "NRU"]'::jsonb, null, 0, '[0]'::jsonb, 1, 0.25, 40),

('10000000-0000-4000-8000-202200000042', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In operating system, a thread is considered as',
 null, '["Heavy Weight Process", "Program", "Process", "Light Weight Process"]'::jsonb, null, 3, '[3]'::jsonb, 1, 0.25, 41),

('10000000-0000-4000-8000-202200000043', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In operating system, Inter Process Communication (IPC) is required for ________ activity.',
 null, '["cache", "DMA", "synchronization", "disk"]'::jsonb, null, 2, '[2]'::jsonb, 1, 0.25, 42),

('10000000-0000-4000-8000-202200000044', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'Paging is a ________ management function in operating system.',
 null, '["CPU", "memory", "disk", "process"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 43),

('10000000-0000-4000-8000-202200000045', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'What do you mean by best fit algorithm in memory management? Select the correct option.',
 null, '["Allocate the program to a specific memory partition which is the smallest available partition to be able to allocate the whole program.", "Allocate the program to a specific disk partition which is the smallest available partition to be able to allocate the whole program.", "Allocate the process to a specific memory partition which is the smallest available partition to be able to allocate the whole process.", "Allocate the process to a specific disk partition which is the smallest available partition to be able to allocate the whole process."]'::jsonb, null, 2, '[2]'::jsonb, 1, 0.25, 44),

('10000000-0000-4000-8000-202200000046', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In operating system, Banker''s algorithm is used for',
 null, '["Mutual exclusion", "Deadlock recovery", "Deadlock avoidance", "Cache allocation"]'::jsonb, null, 2, '[2]'::jsonb, 1, 0.25, 45),

('10000000-0000-4000-8000-202200000047', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In operating system, a state is considered as ________ only if the system is capable of allocating resources to each process following resource allocation methods avoiding deadlock situation.',
 null, '["starvation", "greedy allocation", "unsafe state", "safe state"]'::jsonb, null, 3, '[3]'::jsonb, 1, 0.25, 46),

('10000000-0000-4000-8000-202200000048', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'SCAN, C-SCAN, LOOK, C-LOOK are types of ________ scheduling.',
 null, '["process", "CPU", "memory", "disk"]'::jsonb, null, 3, '[3]'::jsonb, 1, 0.25, 47),

('10000000-0000-4000-8000-202200000049', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In Computer Network, TFTP means',
 null, '["Transition File Transfer Protocol", "Transport File Transfer Protocol", "Trimmed File Transfer Protocol", "Trivial File Transfer Protocol"]'::jsonb, null, 3, '[3]'::jsonb, 1, 0.25, 48),

('10000000-0000-4000-8000-202200000050', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In Computer Network, SGMP means',
 null, '["Simplex Gateway Monitoring Protocol", "Simplex Gateway Memory Protocol", "Simple Gateway Monitoring Protocol", "Simple Gateway Memory Protocol"]'::jsonb, null, 2, '[2]'::jsonb, 1, 0.25, 49),

('10000000-0000-4000-8000-202200000051', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In computer network, Token Ring (IEEE 802.5) is a type of',
 null, '["monitoring protocol", "communication protocol", "visibility protocol", "chaos protocol"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 50),

('10000000-0000-4000-8000-202200000052', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In network, a ________ device can transmit data in bi-directional way at a particular time instance.',
 null, '["simplex", "half duplex", "multiplex", "full duplex"]'::jsonb, null, 3, '[3]'::jsonb, 1, 0.25, 51),

('10000000-0000-4000-8000-202200000053', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'IEEE 802.2 specifies LLC which means',
 null, '["logical link control", "logistic link control", "length-wise link control", "layer link control"]'::jsonb, null, 0, '[0]'::jsonb, 1, 0.25, 52),

('10000000-0000-4000-8000-202200000054', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In computer network, Open Systems Interconnection model has seven layers within which ________ layer is used for routing.',
 null, '["application", "network", "session", "transport"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 53),

('10000000-0000-4000-8000-202200000055', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In computer network, ________ helps to find out hardware address of a host from its known IP address.',
 null, '["Address Resolution Protocol", "Reverse Address Resolution Protocol", "Simple Network Management Protocol", "Simple Mail Transfer Protocol"]'::jsonb, null, 0, '[0]'::jsonb, 1, 0.25, 54),

('10000000-0000-4000-8000-202200000056', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In computer network, error control is considered as a function of ________ layer.',
 null, '["Application", "Presentation", "Session", "Data link"]'::jsonb, null, 3, '[3]'::jsonb, 1, 0.25, 55),

('10000000-0000-4000-8000-202200000057', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'If hexadecimal notation of an IP address is F32C1483, then the equivalent decimal notation (separated by dot) is',
 null, '["241.44.20.131", "243.42.20.135", "243.44.20.131", "243.44.20.135"]'::jsonb, null, 2, '[2]'::jsonb, 1, 0.25, 56),

('10000000-0000-4000-8000-202200000058', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'Based on DBMS, choose the correct option for composite attribute.',
 null, '["Address", "Birth date", "Phone number", "Age"]'::jsonb, null, 0, '[0]'::jsonb, 1, 0.25, 57),

('10000000-0000-4000-8000-202200000059', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In DBMS, what do you mean by a tuple?',
 null, '["One column", "Two columns", "One row", "Two rows"]'::jsonb, null, 2, '[2]'::jsonb, 1, 0.25, 58),

('10000000-0000-4000-8000-202200000060', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'Rho (ρ) indicates ________ in relational algebra.',
 null, '["Selection", "Projection", "Rename", "Join"]'::jsonb, null, 2, '[2]'::jsonb, 1, 0.25, 59),

('10000000-0000-4000-8000-202200000061', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'Normalization is the technique to organize data in database to ________ redundancy.',
 null, '["maximize", "minimize", "average", "diffuse"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 60),

('10000000-0000-4000-8000-202200000062', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In DBMS, a relation is having ________ Normal Form if it contains an atomic value.',
 null, '["First", "Second", "Third", "Fourth"]'::jsonb, null, 0, '[0]'::jsonb, 1, 0.25, 61),

('10000000-0000-4000-8000-202200000063', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In software engineering, the tester does not know the internal designs of the software application in case of ________ testing.',
 null, '["White box", "Black box", "Acceptance", "Beta"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 62),

('10000000-0000-4000-8000-202200000064', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In software engineering, context diagram is termed as',
 null, '["Level 0 DFD", "Level 1 DFD", "Level 2 DFD", "Level 3 DFD"]'::jsonb, null, 0, '[0]'::jsonb, 1, 0.25, 63),

('10000000-0000-4000-8000-202200000065', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In software engineering, SRS means',
 null, '["System Requirements Specification", "System Readable Specification", "Software Requirements Specification", "Software Readable Specification"]'::jsonb, null, 2, '[2]'::jsonb, 1, 0.25, 64),

('10000000-0000-4000-8000-202200000066', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In software engineering, degree of interdependence between software modules is termed as',
 null, '["data", "coupling", "control", "pointer"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 65),

('10000000-0000-4000-8000-202200000067', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In software engineering, Alpha testing is the product testing executed by',
 null, '["Development team", "Friendly set of customers", "Management team", "Beta Testing team"]'::jsonb, null, 0, '[0]'::jsonb, 1, 0.25, 66),

('10000000-0000-4000-8000-202200000068', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In Software Engineering, COCOMO means',
 null, '["Constructive Cost Model", "Conclusive Cost Model", "Constructive Cohesion Model", "Conclusive Cohesion Model"]'::jsonb, null, 0, '[0]'::jsonb, 1, 0.25, 67),

('10000000-0000-4000-8000-202200000069', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'Which of the following option is not a software life cycle model?',
 null, '["Waterfall model", "Prototyping model", "Spiral model", "Seed model"]'::jsonb, null, 3, '[3]'::jsonb, 1, 0.25, 68),

('10000000-0000-4000-8000-202200000070', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In Software Engineering, Build and Fix model has ________ number of phases.',
 null, '["1", "2", "3", "4"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 69),

('10000000-0000-4000-8000-202200000071', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In software engineering, Waterfall model maintains the sequence of stages as follows:',
 null, '["Testing the Product → Requirement Analysis and Planning → Designing the Product Architecture → Building or Developing the Product → Feasibility Study → Deployment in the Market and Maintenance.", "Requirement Analysis and Planning → Feasibility Study → Designing the Product Architecture → Building or Developing the Product → Testing the Product → Deployment in the Market and Maintenance.", "Designing the Product Architecture → Requirement Analysis and Planning → Feasibility Study → Building or Developing the Product → Testing the Product → Deployment in the Market and Maintenance.", "Feasibility Study → Requirement Analysis and Planning → Designing the Product Architecture → Building or Developing the Product → Testing the Product → Deployment in the Market and Maintenance."]'::jsonb, null, 3, '[3]'::jsonb, 1, 0.25, 70),

('10000000-0000-4000-8000-202200000072', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In machine learning, Bayes error rate is considered as the ________ possible error rate for a given class of classifier.',
 null, '["highest", "medium", "lowest", "median"]'::jsonb, null, 2, '[2]'::jsonb, 1, 0.25, 71),

('10000000-0000-4000-8000-202200000073', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'Markov property supports',
 null, '["only current state", "current & previous states", "only previous state", "only next state"]'::jsonb, null, 0, '[0]'::jsonb, 1, 0.25, 72),

('10000000-0000-4000-8000-202200000074', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In machine learning, ________ is considered as the generalized formula of distance measurement.',
 null, '["Distance metric", "Minkowski metric", "Classification", "Clustering"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 73),

('10000000-0000-4000-8000-202200000075', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In machine learning, Viterbi path is used in',
 null, '["dynamic programming algorithm for clustering", "dynamic programming algorithm for classification", "static programming algorithm for clustering", "static programming algorithm for classification"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 74),

('10000000-0000-4000-8000-202200000076', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In machine learning, CART is a',
 null, '["classification and regression tree based algorithm", "clustering and regression tree based algorithm", "decision tree algorithm", "artificial neural algorithm"]'::jsonb, null, 0, '[0]'::jsonb, 1, 0.25, 75),

('10000000-0000-4000-8000-202200000077', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In machine learning, perceptron can be considered as artificial',
 null, '["neutron", "neuron", "nucleus", "atom"]'::jsonb, null, 1, '[1]'::jsonb, 1, 0.25, 76),

('10000000-0000-4000-8000-202200000078', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In linear discriminant function based classifier, decision boundary is considered as',
 null, '["plane", "hypoplane", "hyperplane", "pseudoplane"]'::jsonb, null, 2, '[2]'::jsonb, 1, 0.25, 77),

('10000000-0000-4000-8000-202200000079', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'In hierarchical clustering, CF tree is ________ tree which stores clustering features.',
 null, '["weight balanced", "width balanced", "height balanced", "not a balanced"]'::jsonb, null, 2, '[2]'::jsonb, 1, 0.25, 78),

('10000000-0000-4000-8000-202200000080', 'wbjeca-2022', '00000000-0000-4000-8000-202200000001',
 'Loss function states ________ in Bayesian decision theory.',
 null, '["normal distribution", "normal density", "exactly how cheap each action is", "exactly how costly each action is"]'::jsonb, null, 3, '[3]'::jsonb, 1, 0.25, 79),

-- ============================================================================
-- Category-II: Q81 - Q100 (2 Marks each, No negative marks, Multiple Choice)
-- ============================================================================
('10000000-0000-4000-8000-202200000081', 'wbjeca-2022', '00000000-0000-4000-8000-202200000002',
 'What is the output of the following program?' || E'\n' || '' || E'\n' || '#include <stdio.h>' || E'\n' || 'void main()' || E'\n' || '{' || E'\n' || '    int z = 50;' || E'\n' || '    printf("%d", z++++++z);' || E'\n' || '}',
 null, '["53", "Compiler error", "52", "lvalue required"]'::jsonb, null, 1, '[1, 3]'::jsonb, 2, 0, 80),

('10000000-0000-4000-8000-202200000082', 'wbjeca-2022', '00000000-0000-4000-8000-202200000002',
 'Select the memory handling functions from the following options:',
 null, '["malloc", "free", "calloc", "realloc"]'::jsonb, null, 0, '[0, 1, 2, 3]'::jsonb, 2, 0, 81),

('10000000-0000-4000-8000-202200000083', 'wbjeca-2022', '00000000-0000-4000-8000-202200000002',
 'Which of the following are good reasons to use an object oriented language?',
 null, '["you can define your own data types", "an object oriented program can be taught to correct its own errors", "it is easier to conceptualize an object oriented program", "you can use polymorphism"]'::jsonb, null, 0, '[0, 2, 3]'::jsonb, 2, 0, 82),

('10000000-0000-4000-8000-202200000084', 'wbjeca-2022', '00000000-0000-4000-8000-202200000002',
 'In view of object oriented programming, select the correct statement(s).',
 null, '["Constructors return values", "Constructors do not return values", "Constructors cannot be overloaded", "Destructors do not have return values"]'::jsonb, null, 1, '[1, 3]'::jsonb, 2, 0, 83),

('10000000-0000-4000-8000-202200000085', 'wbjeca-2022', '00000000-0000-4000-8000-202200000002',
 'In unix/linux platform, which of the following statement(s) is(are) not correct?',
 null, '["vim editor is the improved version of vi editor", "vi editor commands are not case sensitive", "vi editor has two modes of operation: command mode and insert mode", "vi is not a text editor"]'::jsonb, null, 1, '[1, 3]'::jsonb, 2, 0, 84),

('10000000-0000-4000-8000-202200000086', 'wbjeca-2022', '00000000-0000-4000-8000-202200000002',
 'Example of linear data structure is',
 null, '["Linked-list", "Graph", "Tree", "stack"]'::jsonb, null, 0, '[0, 3]'::jsonb, 2, 0, 85),

('10000000-0000-4000-8000-202200000087', 'wbjeca-2022', '00000000-0000-4000-8000-202200000002',
 'In operating system, process means',
 null, '["a program in high level language", "instance of a computer program", "a job in secondary memory", "a program in execution"]'::jsonb, null, 1, '[1, 3]'::jsonb, 2, 0, 86),

('10000000-0000-4000-8000-202200000088', 'wbjeca-2022', '00000000-0000-4000-8000-202200000002',
 'Which type of operating system fetches data and gives response in terms of actual time?',
 null, '["Time sharing system", "RTOS", "Real-time operating system", "Job processing system"]'::jsonb, null, 1, '[1, 2]'::jsonb, 2, 0, 87),

('10000000-0000-4000-8000-202200000089', 'wbjeca-2022', '00000000-0000-4000-8000-202200000002',
 'In operating system, fork is',
 null, '["dispatching of a task", "creation of a child process", "creation of a new process", "increasing priority of a task"]'::jsonb, null, 1, '[1, 2]'::jsonb, 2, 0, 88),

('10000000-0000-4000-8000-202200000090', 'wbjeca-2022', '00000000-0000-4000-8000-202200000002',
 'In operating system, file attributes are',
 null, '["Name", "Type", "Location", "Processor"]'::jsonb, null, 0, '[0, 1, 2]'::jsonb, 2, 0, 89),

('10000000-0000-4000-8000-202200000091', 'wbjeca-2022', '00000000-0000-4000-8000-202200000002',
 'Producer-consumer is a ________ problem in operating system level.',
 null, '["deadlock", "synchronization", "memory", "multi-process synchronization"]'::jsonb, null, 1, '[1, 3]'::jsonb, 2, 0, 90),

('10000000-0000-4000-8000-202200000092', 'wbjeca-2022', '00000000-0000-4000-8000-202200000002',
 'What do you mean by binary semaphore? Select the correct option(s).',
 null, '["Only one entity can access the critical section at any time instance.", "Make available several access tokens to a given critical section.", "It can have only two values (0, 1).", "It can have only three values (-1, 0, +1)."]'::jsonb, null, 0, '[0, 2]'::jsonb, 2, 0, 91),

('10000000-0000-4000-8000-202200000093', 'wbjeca-2022', '00000000-0000-4000-8000-202200000002',
 'Select the protocol(s) utilized for delivering email over Internet.',
 null, '["FTP", "SMTP", "POP", "IMAP"]'::jsonb, null, 1, '[1, 2, 3]'::jsonb, 2, 0, 92),

('10000000-0000-4000-8000-202200000094', 'wbjeca-2022', '00000000-0000-4000-8000-202200000002',
 'IPv4 header consists of',
 null, '["Version", "TTL", "Source IP address", "Destination IP address"]'::jsonb, null, 0, '[0, 1, 2, 3]'::jsonb, 2, 0, 93),

('10000000-0000-4000-8000-202200000095', 'wbjeca-2022', '00000000-0000-4000-8000-202200000002',
 'Choose the correct option(s) for functions of DBMS.',
 null, '["Concurrency", "Non-shareable database", "Backup and recovery", "Database schema"]'::jsonb, null, 0, '[0, 2]'::jsonb, 2, 0, 94),

('10000000-0000-4000-8000-202200000096', 'wbjeca-2022', '00000000-0000-4000-8000-202200000002',
 'Select the correct option(s) regarding "Union" and "Union All" in SQL.',
 null, '["\"Union\" removes duplicate rows.", "\"Union\" does not remove duplicate rows.", "\"Union all\" removes duplicate rows.", "\"Union All\" does not remove duplicate rows."]'::jsonb, null, 0, '[0, 3]'::jsonb, 2, 0, 95),

('10000000-0000-4000-8000-202200000097', 'wbjeca-2022', '00000000-0000-4000-8000-202200000002',
 'Choose of the correct option(s) for the type of ordered index used in DBMS.',
 null, '["Light index", "Dense index", "Sparse index", "Thread index"]'::jsonb, null, 1, '[1, 2]'::jsonb, 2, 0, 96),

('10000000-0000-4000-8000-202200000098', 'wbjeca-2022', '00000000-0000-4000-8000-202200000002',
 'Select the correct option(s) for query processing in DBMS.',
 null, '["Parsing", "Translation", "Optimization", "Evaluation"]'::jsonb, null, 0, '[0, 1, 2, 3]'::jsonb, 2, 0, 97),

('10000000-0000-4000-8000-202200000099', 'wbjeca-2022', '00000000-0000-4000-8000-202200000002',
 'Select the process metrics used in software engineering for typical measurements to evaluate the performance of the proposed system.',
 null, '["Productivity", "Error Rate", "Plan", "Efficiency"]'::jsonb, null, 0, '[0, 1, 3]'::jsonb, 2, 0, 98),

('10000000-0000-4000-8000-202200000100', 'wbjeca-2022', '00000000-0000-4000-8000-202200000002',
 'In Support Vector Machine (SVM), hyperplane is selected based on',
 null, '["largest separation between two classes", "shortest separation between two classes", "average margin between two classes", "largest margin between two classes"]'::jsonb, null, 0, '[0, 3]'::jsonb, 2, 0, 99);
