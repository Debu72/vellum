// lib/data.js

const Q = (id, sectionId, text, options, answer, marks = 1) => ({
  id,
  sectionId,
  text,
  options,
  answer,
  marks,
});

/* ---------------------------------------------------------------- GATE CS */

const GATE_BANK = [
  Q('g1', 'ga', 'Choose the word that is most nearly opposite in meaning to OBSTINATE.',
    ['Flexible', 'Stubborn', 'Rigid', 'Adamant'], 0),
  Q('g2', 'ga', 'What number should replace the question mark?   2, 6, 12, 20, 30, ?',
    ['36', '40', '42', '44'], 2),
  Q('g3', 'ga', 'A train 180 m long crosses a pole in 12 seconds. Its speed is',
    ['48 km/h', '52 km/h', '54 km/h', '58 km/h'], 2),
  Q('g4', 'ga', 'If 40% of a number is 128, the number is',
    ['280', '300', '320', '340'], 2),
  Q('g5', 'ga', 'Select the option that best completes the sentence: “The committee ___ divided in its opinion, and ___ members could not agree.”',
    ['was / its', 'were / their', 'was / their', 'were / its'], 0),
  Q('g6', 'cs', 'The tightest upper bound on the time required to build a binary heap of n elements is',
    ['O(1)', 'O(log n)', 'O(n)', 'O(n log n)'], 2),
  Q('g7', 'cs', 'Which data structure is used by the breadth-first search algorithm?',
    ['Stack', 'Queue', 'Priority queue', 'Hash table'], 1),
  Q('g8', 'cs', 'The number of edges in a complete undirected graph with 9 vertices is',
    ['36', '45', '72', '81'], 0),
  Q('g9', 'cs', 'Which SQL clause is used to filter groups produced by GROUP BY?',
    ['WHERE', 'HAVING', 'ORDER BY', 'LIMIT'], 1),
  Q('g10', 'cs', 'Which of the following is NOT a page replacement algorithm?',
    ['LRU', 'FIFO', 'Optimal', 'Round Robin'], 3),
  Q('g11', 'cs', 'The worst-case time complexity of quicksort is',
    ['O(n)', 'O(n log n)', 'O(n²)', 'O(2ⁿ)'], 2),
  Q('g12', 'math', 'The sum of the first 20 positive integers is',
    ['190', '200', '210', '220'], 2),
  Q('g13', 'math', 'Two numbers are in the ratio 3 : 5. If 9 is subtracted from each, the ratio becomes 12 : 23. The smaller number is',
    ['27', '33', '39', '45'], 1),
  Q('g14', 'math', 'A bag contains 4 red, 5 blue and 3 green balls. The probability that a ball drawn at random is NOT blue is',
    ['7/12', '5/12', '1/2', '3/4'], 0),
  Q('g15', 'math', 'The minimum value of f(x) = x² − 4x + 7 is',
    ['1', '2', '3', '4'], 2),
];

/* ------------------------------------------------------------- UPSC Prelims */

const UPSC_BANK = [
  Q('u1', 'hist', 'The Battle of Plassey was fought in the year',
    ['1707', '1757', '1764', '1857'], 1),
  Q('u2', 'hist', 'Who founded the Servants of India Society in 1905?',
    ['Bal Gangadhar Tilak', 'Gopal Krishna Gokhale', 'Dadabhai Naoroji', 'Lala Lajpat Rai'], 1),
  Q('u3', 'hist', 'The Indus Valley site of Lothal is located in present-day',
    ['Punjab', 'Gujarat', 'Rajasthan', 'Haryana'], 1),
  Q('u4', 'pol', 'Which Article of the Constitution provides for the Right to Constitutional Remedies?',
    ['Article 19', 'Article 21', 'Article 32', 'Article 44'], 2),
  Q('u5', 'pol', 'The Finance Commission is constituted under which Article?',
    ['Article 263', 'Article 280', 'Article 324', 'Article 356'], 1),
  Q('u6', 'pol', 'The Repo Rate is the rate at which',
    ['RBI lends short-term funds to commercial banks', 'Commercial banks lend to the RBI',
     'Banks lend to their best customers', 'The RBI prints currency'], 0),
];

/* -------------------------------------------------------------------- CAT */

const CAT_BANK = [
  Q('c1', 'quant', 'If x + 1/x = 3, then x² + 1/x² equals',
    ['5', '7', '9', '11'], 1),
  Q('c2', 'quant', 'A shopkeeper marks up an article by 40% and then offers a 25% discount. His profit percentage is',
    ['5%', '10%', '15%', '15.5%'], 0),
  Q('c3', 'quant', 'The sum of the roots of the equation 2x² − 8x + 6 = 0 is',
    ['2', '3', '4', '6'], 2),
  Q('c4', 'di', 'A company’s revenue rises by 20% in one year and falls by 20% the next. The net change over two years is',
    ['No change', '2% decrease', '4% decrease', '4% increase'], 2),
  Q('c5', 'di', 'A and B invest in a business in the ratio 3 : 2. If the annual profit is ₹5,000, A’s share is',
    ['₹2,000', '₹2,500', '₹3,000', '₹3,500'], 2),
  Q('c6', 'di', 'The average of five numbers is 27. When one number is removed, the average of the remaining four becomes 25. The removed number is',
    ['31', '33', '35', '37'], 2),
];

/* ------------------------------------------------------------------- NEET */

const NEET_BANK = [
  Q('n1', 'cell', 'Which organelle is known as the powerhouse of the cell?',
    ['Ribosome', 'Mitochondrion', 'Golgi apparatus', 'Lysosome'], 1),
  Q('n2', 'cell', 'During DNA replication, which enzyme unwinds the double helix?',
    ['Ligase', 'Polymerase', 'Helicase', 'Primase'], 2),
  Q('n3', 'cell', 'Which blood group has no antigens on the surface of red blood cells?',
    ['A', 'B', 'AB', 'O'], 3),
  Q('n4', 'physio', 'The structural and functional unit of the kidney is the',
    ['Neuron', 'Nephron', 'Alveolus', 'Villus'], 1),
  Q('n5', 'physio', 'Which vitamin is synthesised in human skin on exposure to sunlight?',
    ['Vitamin A', 'Vitamin B12', 'Vitamin C', 'Vitamin D'], 3),
  Q('n6', 'physio', 'The number of chromosomes in a normal human somatic cell is',
    ['23', '44', '46', '48'], 2),
];

/* ------------------------------------------------------------------ EXAMS */

export const EXAMS = [
  {
    id: 'gate-cs',
    code: 'GATE',
    name: 'GATE — Computer Science',
    blurb: 'Graduate Aptitude Test in Engineering. General aptitude, core computer science and engineering mathematics.',
    sections: [
      { id: 'ga', name: 'General Aptitude', durationMin: 12 },
      { id: 'cs', name: 'Computer Science', durationMin: 24 },
      { id: 'math', name: 'Mathematics', durationMin: 14 },
    ],
    bank: GATE_BANK,
    papers: [
      { id: 'gate-cs-2024', year: 2024, difficulty: 'Hard', title: 'Full Length Paper', timerMode: 'sectional', durationMin: 50 },
      { id: 'gate-cs-2023', year: 2023, difficulty: 'Moderate', title: 'Full Length Paper', timerMode: 'total', durationMin: 45 },
      { id: 'gate-cs-2022', year: 2022, difficulty: 'Easy', title: 'Full Length Paper', timerMode: 'total', durationMin: 40 },
    ],
  },
  {
    id: 'upsc-prelims',
    code: 'UPSC',
    name: 'UPSC — Civil Services Prelims',
    blurb: 'General Studies Paper I. History and culture paired with polity and economy.',
    sections: [
      { id: 'hist', name: 'History & Culture', durationMin: 10 },
      { id: 'pol', name: 'Polity & Economy', durationMin: 10 },
    ],
    bank: UPSC_BANK,
    papers: [
      { id: 'upsc-2024', year: 2024, difficulty: 'Hard', title: 'GS Paper I', timerMode: 'sectional', durationMin: 20 },
      { id: 'upsc-2023', year: 2023, difficulty: 'Moderate', title: 'GS Paper I', timerMode: 'total', durationMin: 20 },
      { id: 'upsc-2022', year: 2022, difficulty: 'Moderate', title: 'GS Paper I', timerMode: 'total', durationMin: 20 },
    ],
  },
  {
    id: 'cat',
    code: 'CAT',
    name: 'CAT — Quantitative & DI',
    blurb: 'Common Admission Test. Arithmetic, algebra and data interpretation under pressure.',
    sections: [
      { id: 'quant', name: 'Quantitative Ability', durationMin: 10 },
      { id: 'di', name: 'Data Interpretation', durationMin: 10 },
    ],
    bank: CAT_BANK,
    papers: [
      { id: 'cat-2024', year: 2024, difficulty: 'Hard', title: 'Sectional Test', timerMode: 'sectional', durationMin: 20 },
      { id: 'cat-2023', year: 2023, difficulty: 'Moderate', title: 'Sectional Test', timerMode: 'total', durationMin: 20 },
      { id: 'cat-2022', year: 2022, difficulty: 'Easy', title: 'Sectional Test', timerMode: 'total', durationMin: 18 },
    ],
  },
  {
    id: 'neet',
    code: 'NEET',
    name: 'NEET — Biology',
    blurb: 'Cell biology and human physiology. Recall-heavy, precision-scored.',
    sections: [
      { id: 'cell', name: 'Cell Biology', durationMin: 10 },
      { id: 'physio', name: 'Human Physiology', durationMin: 10 },
    ],
    bank: NEET_BANK,
    papers: [
      { id: 'neet-2024', year: 2024, difficulty: 'Moderate', title: 'Biology Section', timerMode: 'sectional', durationMin: 20 },
      { id: 'neet-2023', year: 2023, difficulty: 'Moderate', title: 'Biology Section', timerMode: 'total', durationMin: 20 },
      { id: 'neet-2022', year: 2022, difficulty: 'Easy', title: 'Biology Section', timerMode: 'total', durationMin: 18 },
    ],
  },
];

export const PAPERS = EXAMS.flatMap((exam) =>
  exam.papers.map((p) => ({
    ...p,
    examId: exam.id,
    examCode: exam.code,
    examName: exam.name,
    sections: exam.sections,
    questions: exam.bank,
  }))
);

export const getExam = (id) => EXAMS.find((e) => e.id === id);
export const getPaper = (id) => PAPERS.find((p) => p.id === id);