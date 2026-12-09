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
  const [tier, setTier] = useState('all');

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
      .filter((p) => (tier === 'all' ? true : p.tier === tier));
  }, [exam, year, tier]);

  if (loading) {
    return (
      <Guard>
        <SiteHeader />
        <main className="page" aria-busy="true" aria-label="Loading examination">
          <span className="skel" style={{ width: 120, height: 14, marginBottom: 34 }} />
          <div className="split">
            <aside className="split-aside">
              <span className="skel" style={{ width: 64, height: 12, marginBottom: 12 }} />
              <span className="skel" style={{ width: '85%', height: 38, marginBottom: 14 }} />
              <span className="skel" style={{ width: '95%', height: 16, marginBottom: 8 }} />
              <span className="skel" style={{ width: '70%', height: 16, marginBottom: 30 }} />
              <span className="skel" style={{ width: 160, height: 30, marginBottom: 16 }} />
              <span className="skel" style={{ width: 140, height: 30 }} />
            </aside>
            <section className="split-main">
              <div className="split-head">
                <span className="skel" style={{ width: 64, height: 12 }} />
                <span className="skel" style={{ width: 72, height: 12 }} />
              </div>
              <div className="paper-list">
                {[0, 1, 2].map((n) => (
                  <div key={n} className="paper-row">
                    <div className="paper-row-main" style={{ flex: 1 }}>
                      <span className="skel" style={{ width: 44, height: 12, marginBottom: 8 }} />
                      <span className="skel" style={{ width: '55%', height: 22, marginBottom: 8 }} />
                      <span className="skel" style={{ width: '75%', height: 13 }} />
                    </div>
                    <span className="skel" style={{ width: 72, height: 20 }} />
                  </div>
                ))}
              </div>
            </section>
          </div>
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
  const tiers = [...new Set(exam.papers.map((p) => p.tier).filter(Boolean))];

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

            {tiers.length > 0 && (
              <div className="filter-group">
                <span className="filter-label">Tier</span>
                <div className="chips">
                  <button
                    className={`chip ${tier === 'all' ? 'on' : ''}`}
                    onClick={() => setTier('all')}
                  >
                    All
                  </button>
                  {tiers.map((t) => (
                    <button
                      key={t}
                      className={`chip ${tier === t ? 'on' : ''}`}
                      onClick={() => setTier(t)}
                    >
                      {t}
                    </button>
                  ))}
                </div>
              </div>
            )}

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
                      {p.tier && <span className="pill pill-role">{p.tier}</span>}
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
