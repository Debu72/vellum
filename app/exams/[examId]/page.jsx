// app/exams/[examId]/page.jsx
'use client';

import Link from 'next/link';
import { useParams } from 'next/navigation';
import { Suspense, useMemo, useState } from 'react';
import SiteHeader from '@/components/SiteHeader';
import Guard from '@/components/Guard';
import { PAPERS, getExam } from '@/lib/data';

function ExamDetailContent() {
  const { examId } = useParams();
  const exam = getExam(examId);

  const [year, setYear] = useState('all');
  const [difficulty, setDifficulty] = useState('all');

  const papers = useMemo(() => {
    if (!exam) return [];
    return PAPERS.filter((p) => p.examId === exam.id)
      .filter((p) => (year === 'all' ? true : p.year === Number(year)))
      .filter((p) => (difficulty === 'all' ? true : p.difficulty === difficulty));
  }, [exam, year, difficulty]);

  if (!exam) {
    return (
      <Guard>
        <SiteHeader />
        <main className="page">
          <p className="lede">That examination does not exist.</p>
        </main>
      </Guard>
    );
  }

  const years = [...new Set(exam.papers.map((p) => p.year))].sort((a, b) => b - a);

  return (
    <Guard>
      <SiteHeader />
      <main className="page">
        <Link href="/exams" className="back-link">
          ← All examinations
        </Link>

        <div className="split">
          <aside className="split-aside">
            <p className="eyebrow">{exam.code}</p>
            <h1 className="display-2 exam-title">{exam.name}</h1>
            <p className="lede">{exam.blurb}</p>

            <div className="filter-group">
              <span className="filter-label">Year</span>
              <div className="chips">
                <button
                  className={`chip ${year === 'all' ? 'on' : ''}`}
                  onClick={() => setYear('all')}
                >
                  All
                </button>
                {years.map((y) => (
                  <button
                    key={y}
                    className={`chip ${year === y ? 'on' : ''}`}
                    onClick={() => setYear(y)}
                  >
                    {y}
                  </button>
                ))}
              </div>
            </div>

            <div className="filter-group">
              <span className="filter-label">Difficulty</span>
              <div className="chips">
                {['all', 'Easy', 'Moderate', 'Hard'].map((d) => (
                  <button
                    key={d}
                    className={`chip ${difficulty === d ? 'on' : ''}`}
                    onClick={() => setDifficulty(d)}
                  >
                    {d === 'all' ? 'All' : d}
                  </button>
                ))}
              </div>
            </div>

            <div className="aside-meta">
              <div>
                <span className="mono muted">{exam.sections.length}</span>
                <span className="aside-meta-k">Sections</span>
              </div>
              <div>
                <span className="mono muted">{exam.bank.length}</span>
                <span className="aside-meta-k">Questions</span>
              </div>
            </div>
          </aside>

          <section className="split-main">
            <div className="split-head">
              <p className="eyebrow">Papers</p>
              <span className="mono muted">{papers.length} available</span>
            </div>

            {papers.length === 0 ? (
              <p className="empty">No papers match those filters.</p>
            ) : (
              <div className="paper-list">
                {papers.map((p) => (
                  <Link key={p.id} href={`/quiz/${p.id}`} className="paper-row">
                    <div className="paper-row-main">
                      <span className="paper-year mono">{p.year}</span>
                      <h3 className="paper-title">{p.title}</h3>
                      <p className="paper-meta mono">
                        {p.questions.length} questions · {p.sections.length} sections ·{' '}
                        {p.durationMin} min · {p.timerMode} timer
                      </p>
                    </div>
                    <div className="paper-row-side">
                      <span className="pill">{p.difficulty}</span>
                      <span className="paper-go">Begin →</span>
                    </div>
                  </Link>
                ))}
              </div>
            )}
          </section>
        </div>
      </main>
    </Guard>
  );
}

export default function ExamDetailPage() {
  return (
    <Suspense fallback={null}>
      <ExamDetailContent />
    </Suspense>
  );
}