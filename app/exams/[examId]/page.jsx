// app/exams/[examId]/page.jsx
'use client';

import { Suspense, useEffect, useMemo, useState } from 'react';
import Link from 'next/link';
import { useParams } from 'next/navigation';
import SiteHeader from '@/components/SiteHeader';
import Guard from '@/components/Guard';
import { fetchExamById } from '@/lib/data';

function ExamDetailContent() {
  const { examId } = useParams();
  const [exam, setExam] = useState(null);
  const [loading, setLoading] = useState(true);
  const [year, setYear] = useState('all');
  const [difficulty, setDifficulty] = useState('all');

  useEffect(() => {
    let active = true;
    fetchExamById(examId)
      .then((res) => {
        if (active) setExam(res);
      })
      .catch(() => {
        if (active) setExam(null);
      })
      .finally(() => {
        if (active) setLoading(false);
      });
    return () => {
      active = false;
    };
  }, [examId]);

  const papers = useMemo(() => {
    if (!exam) return [];
    return exam.papers
      .filter((p) => (year === 'all' ? true : p.year === Number(year)))
      .filter((p) => (difficulty === 'all' ? true : p.difficulty === difficulty));
  }, [exam, year, difficulty]);

  if (loading) {
    return (
      <Guard>
        <SiteHeader />
        <main className="page">
          <p className="lede">Loading examination…</p>
        </main>
      </Guard>
    );
  }

  if (!exam) {
    return (
      <Guard>
        <SiteHeader />
        <main className="page">
          <Link href="/exams" className="back-link">
            ← All examinations
          </Link>
          <p className="lede">That examination does not exist.</p>
        </main>
      </Guard>
    );
  }

  const years = [...new Set(exam.papers.map((p) => p.year))].sort((a, b) => b - a);

  return (
    <Guard>
      <SiteHeader />
      <main className="page" style={{ '--exam-accent': exam.accentColor }}>
        <Link href="/exams" className="back-link">
          ← All examinations
        </Link>

        <div className="split">
          <aside className="split-aside">
            <p className="eyebrow eyebrow-accent">{exam.code}</p>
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
                <span className="mono muted">{exam.sectionCount}</span>
                <span className="aside-meta-k">Sections</span>
              </div>
              <div>
                <span className="mono muted">{exam.questionCount}</span>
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
                        {p.questionCount} questions · {p.sections.length} sections ·{' '}
                        {p.durationMin} min · {p.timerMode} timer
                      </p>
                    </div>
                    <div className="paper-row-side">
                      <span className={`pill pill-diff pill-${p.difficulty.toLowerCase()}`}>
                        {p.difficulty}
                      </span>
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
    <Suspense fallback={<div className="boot" />}>
      <ExamDetailContent />
    </Suspense>
  );
}
