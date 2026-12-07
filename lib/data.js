// lib/data.js
import { supabase } from './supabase';

const ACCENT_PALETTE = ['#2952cc', '#c84b24', '#1f7a4f', '#6d3fc0', '#0e7490', '#b45309'];
const STORAGE_BUCKET = 'question-images';

export function resolveImageUrl(url) {
  if (!url) return null;
  if (/^https?:\/\//i.test(url)) return url;
  const base = process.env.NEXT_PUBLIC_SUPABASE_URL;
  if (!base) return url;
  const clean = url.replace(/^\/+images\//, '').replace(/^\/+/, '');
  return `${base}/storage/v1/object/public/${STORAGE_BUCKET}/${clean}`;
}

export function resolveExamColor(exam, index = 0) {
  return exam?.accent_color || exam?.accentColor || ACCENT_PALETTE[index % ACCENT_PALETTE.length];
}

export function scoreQuestion(q, given) {
  const correctList =
    Array.isArray(q.answers) && q.answers.length > 0
      ? q.answers.map(Number)
      : [Number(q.answer ?? 0)];
  const correctSet = new Set(correctList);
  const isMsq = Boolean(q.isMsq) || correctList.length > 1;
  const maxMarks = Number(q.marks ?? 1);

  if (isMsq) {
    const selected = Array.isArray(given)
      ? given.map(Number)
      : given != null
      ? [Number(given)]
      : [];

    if (selected.length === 0) {
      return { state: 'skip', marks: 0, maxMarks, isMsq: true, selected };
    }

    const hasWrong = selected.some((idx) => !correctSet.has(idx));
    if (hasWrong) {
      // 0 marks if even a single wrong option is ticked; no negative marking
      return { state: 'bad', marks: 0, maxMarks, isMsq: true, selected };
    }

    if (selected.length === correctSet.size) {
      return { state: 'ok', marks: maxMarks, maxMarks, isMsq: true, selected };
    }

    const partialMarks = +(maxMarks * (selected.length / correctSet.size)).toFixed(2);
    return { state: 'partial', marks: partialMarks, maxMarks, isMsq: true, selected };
  }

  const chosen = Array.isArray(given) ? given[0] : given;
  if (chosen == null) {
    return { state: 'skip', marks: 0, maxMarks, isMsq: false, selected: [] };
  }
  if (Number(chosen) === correctList[0]) {
    return { state: 'ok', marks: maxMarks, maxMarks, isMsq: false, selected: [Number(chosen)] };
  }
  const neg = Number(q.negativeMarks) > 0 ? Number(q.negativeMarks) : 0.25;
  return { state: 'bad', marks: -neg, maxMarks, isMsq: false, selected: [Number(chosen)] };
}

function normalizePaper(row, exam) {
  const sections = [...(row.sections || [])].sort(
    (a, b) => (a.sort_order ?? 0) - (b.sort_order ?? 0)
  );
  const questions = [...(row.questions || [])].sort(
    (a, b) => (a.sort_order ?? 0) - (b.sort_order ?? 0)
  );

  return {
    id: row.id,
    examId: row.exam_id,
    examCode: exam?.code || '',
    examName: exam?.name || '',
    accentColor: resolveExamColor(exam),
    title: row.title,
    year: row.year,
    difficulty: row.difficulty,
    timerMode: row.timer_mode,
    durationMin: row.duration_min,
    sections: sections.map((s) => ({
      id: s.id,
      name: s.name,
      durationMin: s.duration_min,
      sortOrder: s.sort_order ?? 0,
    })),
    questions: questions.map((q) => {
      const correctAnswers =
        Array.isArray(q.answers) && q.answers.length > 0
          ? q.answers.map(Number)
          : [Number(q.answer ?? 0)];
      return {
        id: q.id,
        sectionId: q.section_id,
        text: q.text,
        imageUrl: resolveImageUrl(q.image_url),
        options: Array.isArray(q.options) ? q.options : [],
        optionImages: Array.isArray(q.option_images)
          ? q.option_images.map(resolveImageUrl)
          : null,
        answer: correctAnswers[0] ?? 0,
        answers: correctAnswers,
        isMsq: correctAnswers.length > 1,
        marks: Number(q.marks ?? 1),
        negativeMarks: Number(q.negative_marks ?? 0),
        sortOrder: q.sort_order ?? 0,
      };
    }),
  };
}

export async function fetchArchiveStats() {
  const [examsRes, papersRes, questionsRes] = await Promise.all([
    supabase.from('exams').select('*', { count: 'exact', head: true }),
    supabase.from('papers').select('*', { count: 'exact', head: true }),
    supabase.from('questions').select('*', { count: 'exact', head: true }),
  ]);

  if (examsRes.error || papersRes.error || questionsRes.error) {
    return {
      examsCount: 0,
      papersCount: 0,
      questionsCount: 0,
      error:
        examsRes.error?.message ||
        papersRes.error?.message ||
        questionsRes.error?.message,
    };
  }

  return {
    examsCount: examsRes.count || 0,
    papersCount: papersRes.count || 0,
    questionsCount: questionsRes.count || 0,
    error: null,
  };
}

export async function fetchExams() {
  const { data: exams, error: examsErr } = await supabase
    .from('exams')
    .select('id, code, name, blurb, accent_color, created_at')
    .order('created_at', { ascending: true });

  if (examsErr) throw examsErr;
  if (!exams?.length) return [];

  const [papersRes, questionsRes] = await Promise.all([
    supabase
      .from('papers')
      .select('id, exam_id, title, year, difficulty, timer_mode, duration_min')
      .order('year', { ascending: false }),
    supabase.from('questions').select('id, paper_id'),
  ]);

  if (papersRes.error) throw papersRes.error;
  if (questionsRes.error) throw questionsRes.error;

  const qCountByPaper = new Map();
  for (const q of questionsRes.data || []) {
    qCountByPaper.set(q.paper_id, (qCountByPaper.get(q.paper_id) || 0) + 1);
  }

  return exams.map((exam, index) => {
    const examPapers = (papersRes.data || [])
      .filter((p) => p.exam_id === exam.id)
      .map((p) => ({
        id: p.id,
        examId: p.exam_id,
        title: p.title,
        year: p.year,
        difficulty: p.difficulty,
        timerMode: p.timer_mode,
        durationMin: p.duration_min,
        questionCount: qCountByPaper.get(p.id) || 0,
      }));

    const totalQuestions = examPapers.reduce((sum, p) => sum + p.questionCount, 0);

    return {
      id: exam.id,
      code: exam.code,
      name: exam.name,
      blurb: exam.blurb,
      accentColor: resolveExamColor(exam, index),
      papers: examPapers,
      questionCount: totalQuestions,
    };
  });
}

export async function fetchExamById(examId) {
  const { data: exam, error: examErr } = await supabase
    .from('exams')
    .select('id, code, name, blurb, accent_color')
    .eq('id', examId)
    .maybeSingle();

  if (examErr) throw examErr;
  if (!exam) return null;

  const { data: papers, error: papersErr } = await supabase
    .from('papers')
    .select('id, exam_id, title, year, difficulty, timer_mode, duration_min, sections(id, name, duration_min, sort_order), questions(id)')
    .eq('exam_id', examId)
    .order('year', { ascending: false });

  if (papersErr) throw papersErr;

  const normalizedPapers = (papers || []).map((p) => ({
    id: p.id,
    examId: p.exam_id,
    title: p.title,
    year: p.year,
    difficulty: p.difficulty,
    timerMode: p.timer_mode,
    durationMin: p.duration_min,
    sections: [...(p.sections || [])]
      .sort((a, b) => (a.sort_order ?? 0) - (b.sort_order ?? 0))
      .map((s) => ({ id: s.id, name: s.name, durationMin: s.duration_min })),
    questionCount: (p.questions || []).length,
  }));

  const uniqueSectionNames = new Set(
    normalizedPapers.flatMap((p) => p.sections.map((s) => s.name))
  );
  const totalQuestions = normalizedPapers.reduce((n, p) => n + p.questionCount, 0);

  return {
    id: exam.id,
    code: exam.code,
    name: exam.name,
    blurb: exam.blurb,
    accentColor: resolveExamColor(exam),
    papers: normalizedPapers,
    sectionCount: uniqueSectionNames.size,
    questionCount: totalQuestions,
  };
}

export async function fetchPaperById(paperId) {
  const { data: paper, error } = await supabase
    .from('papers')
    .select(
      'id, exam_id, title, year, difficulty, timer_mode, duration_min, exams(id, code, name, blurb, accent_color), sections(id, name, duration_min, sort_order), questions(id, section_id, text, image_url, options, option_images, answer, answers, marks, negative_marks, sort_order)'
    )
    .eq('id', paperId)
    .maybeSingle();

  if (error) throw error;
  if (!paper) return null;

  return normalizePaper(paper, paper.exams);
}

export async function fetchAdminOverview() {
  const [examsRes, papersRes] = await Promise.all([
    supabase
      .from('exams')
      .select('id, code, name, blurb, accent_color, created_at')
      .order('created_at', { ascending: true }),
    supabase
      .from('papers')
      .select(
        'id, exam_id, title, year, difficulty, timer_mode, duration_min, exams(id, code, name, accent_color), questions(id)'
      )
      .order('year', { ascending: false }),
  ]);

  if (examsRes.error) throw examsRes.error;
  if (papersRes.error) throw papersRes.error;

  const exams = (examsRes.data || []).map((e, i) => ({
    id: e.id,
    code: e.code,
    name: e.name,
    blurb: e.blurb,
    accentColor: resolveExamColor(e, i),
  }));

  const papers = (papersRes.data || []).map((p) => ({
    id: p.id,
    examId: p.exam_id,
    examCode: p.exams?.code || '',
    examName: p.exams?.name || '',
    accentColor: resolveExamColor(p.exams),
    title: p.title,
    year: p.year,
    difficulty: p.difficulty,
    timerMode: p.timer_mode,
    durationMin: p.duration_min,
    questionCount: (p.questions || []).length,
  }));

  return { exams, papers };
}

export async function createExamInDb({ code, name, blurb, accentColor }) {
  const slug = code
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/(^-|-$)/g, '');
  const id = `${slug || 'exam'}-${Date.now().toString(36)}`;

  const { data, error } = await supabase
    .from('exams')
    .insert({
      id,
      code: code.trim().toUpperCase(),
      name: name.trim(),
      blurb: blurb.trim(),
      accent_color: accentColor || '#2952cc',
    })
    .select()
    .single();

  if (error) throw error;
  return data;
}

export async function createPaperInDb({
  examId,
  title,
  year,
  difficulty,
  timerMode,
  durationMin,
  sectionName,
}) {
  const slug = title
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/(^-|-$)/g, '');
  const id = `${examId}-${year}-${slug || 'paper'}-${Date.now().toString(36)}`;

  const { data: paper, error: paperErr } = await supabase
    .from('papers')
    .insert({
      id,
      exam_id: examId,
      title: title.trim(),
      year: Number(year),
      difficulty,
      timer_mode: timerMode,
      duration_min: Number(durationMin),
    })
    .select()
    .single();

  if (paperErr) throw paperErr;

  const secId = `${id}-s1`;
  const { error: secErr } = await supabase.from('sections').insert({
    id: secId,
    paper_id: id,
    name: (sectionName || 'General').trim(),
    duration_min: Number(durationMin),
    sort_order: 0,
  });

  if (secErr) throw secErr;
  return paper;
}

export async function savePaperInDb({ paperId, settings, sections, questions }) {
  const { error: paperErr } = await supabase
    .from('papers')
    .update({
      title: settings.title,
      year: Number(settings.year),
      difficulty: settings.difficulty,
      timer_mode: settings.timerMode,
      duration_min: Number(settings.durationMin),
    })
    .eq('id', paperId);

  if (paperErr) throw paperErr;

  // Replace sections and questions for this paper cleanly
  const { error: delQErr } = await supabase
    .from('questions')
    .delete()
    .eq('paper_id', paperId);
  if (delQErr) throw delQErr;

  const { error: delSErr } = await supabase
    .from('sections')
    .delete()
    .eq('paper_id', paperId);
  if (delSErr) throw delSErr;

  if (sections.length) {
    const secRows = sections.map((s, idx) => ({
      id: s.id,
      paper_id: paperId,
      name: s.name,
      duration_min: Number(s.durationMin) || 10,
      sort_order: idx,
    }));
    const { error: insSErr } = await supabase.from('sections').insert(secRows);
    if (insSErr) throw insSErr;
  }

  if (questions.length) {
    const qRows = questions.map((q, idx) => ({
      id: q.id,
      paper_id: paperId,
      section_id: q.sectionId,
      text: q.text,
      image_url: q.imageUrl || null,
      options: q.options,
      option_images: q.optionImages || null,
      answer: Number(q.answer) || 0,
      answers: Array.isArray(q.answers) && q.answers.length > 0 ? q.answers : [Number(q.answer) || 0],
      marks: Number(q.marks) || 1,
      negative_marks: Number(q.negativeMarks ?? 0),
      sort_order: idx,
    }));
    const { error: insQErr } = await supabase.from('questions').insert(qRows);
    if (insQErr) throw insQErr;
  }
}

export async function deletePaperInDb(paperId) {
  const { error } = await supabase.from('papers').delete().eq('id', paperId);
  if (error) throw error;
}
