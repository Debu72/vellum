// app/exams/page.jsx
'use client';

import { Suspense, useEffect, useMemo, useState } from 'react';
import Link from 'next/link';
import { useSearchParams } from 'next/navigation';
import SiteHeader from '@/components/SiteHeader';
import SiteFooter from '@/components/SiteFooter';
import Guard from '@/components/Guard';
import { fetchExams } from '@/lib/data';

function ExamsContent() {
  const searchParams = useSearchParams();
  const urlQuery = searchParams.get('q') || '';

  const [typedQuery, setTypedQuery] = useState(null);
  const query = typedQuery !== null ? typedQuery : urlQuery;
  const setQuery = (val) => setTypedQuery(val);

  const [exams, setExams] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');

  useEffect(() => {
    let active = true;
    fetchExams()
      .then((list) => {
        if (!active) return;
        setExams(list);
        setError('');
      })
      .catch((err) => {
        if (!active) return;
        setError(err?.message || 'Failed to load examinations from database.');
      })
      .finally(() => {
        if (active) setLoading(false);
      });
    return () => {
      active = false;
    };
  }, []);

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();
    if (!q) return exams;
    return exams.filter(
      (exam) =>
        exam.name.toLowerCase().includes(q) ||
        exam.code.toLowerCase().includes(q) ||
        exam.blurb.toLowerCase().includes(q) ||
        exam.papers.some(
          (p) =>
            p.title.toLowerCase().includes(q) ||
            String(p.year).includes(q) ||
            (p.tier || '').toLowerCase().includes(q)
        )
    );
  }, [exams, query]);

  return (
    <Guard>
      <SiteHeader searchQuery={query} onSearchChange={setQuery} />
      <main className="page">
        <header className="page-head">
          <p className="eyebrow">Archive</p>
          <h1 className="display-2">Examinations</h1>
          <p className="lede">
            {loading
              ? 'Loading your examination tracks…'
              : exams.length > 0
              ? `${exams.length} examination ${exams.length === 1 ? 'track' : 'tracks'} available. Choose one to drill into its years and available papers.`
              : 'No examinations found in the database yet.'}
          </p>
        </header>

        {loading && (
          <div className="exam-grid" aria-busy="true" aria-label="Loading examinations">
            {[0, 1, 2, 3].map((n) => (
              <div key={n} className="exam-card skel-card">
                <div className="exam-card-top">
                  <span className="skel" style={{ width: 64, height: 22 }} />
                  <span className="skel" style={{ width: 22, height: 14 }} />
                </div>
                <span className="skel" style={{ width: '70%', height: 28 }} />
                <span className="skel" style={{ width: '92%', height: 14 }} />
                <span className="skel" style={{ width: '58%', height: 14 }} />
                <div className="exam-card-meta">
                  <span className="skel" style={{ width: 70, height: 12 }} />
                  <span className="skel" style={{ width: 84, height: 12 }} />
                </div>
              </div>
            ))}
          </div>
        )}

        {error && (
          <div className="db-banner" role="alert">
            <strong>Database not ready:</strong> {error}. Run{' '}
            <code>supabase/schema.sql</code> in your Supabase SQL Editor to create
            and seed the tables.
          </div>
        )}

        {!loading && !error && exams.length === 0 && (
          <p className="empty">
            No examinations in the database yet. Create one in the Admin console or
            run <code>supabase/schema.sql</code>.
          </p>
        )}

        {!loading && !error && exams.length > 0 && filtered.length === 0 && (
          <p className="empty">
            No examinations match “{query.trim()}”.{' '}
            <button className="link-inline" onClick={() => setQuery('')}>
              Clear search
            </button>
          </p>
        )}

        {filtered.length > 0 && (
          <div className="exam-grid">
            {filtered.map((exam, i) => (
              <Link
                key={exam.id}
                href={`/exams/${exam.id}`}
                className="exam-card"
                style={{ '--exam-accent': exam.accentColor }}
              >
                <div className="exam-card-top">
                  <span className="exam-badge mono">{exam.code}</span>
                  <span className="mono muted">{String(i + 1).padStart(2, '0')}</span>
                  <span className="arrow">→</span>
                </div>
                <h2 className="exam-card-title">{exam.name}</h2>
                <p className="exam-card-blurb">{exam.blurb}</p>
                <div className="exam-card-meta">
                  <span>{exam.papers.length} papers</span>
                  <span className="dot-sep" />
                  <span>{exam.questionCount} questions</span>
                </div>
              </Link>
            ))}
          </div>
        )}
      </main>
      <SiteFooter />
    </Guard>
  );
}

export default function ExamsPage() {
  return (
    <Suspense fallback={<div className="boot" />}>
      <ExamsContent />
    </Suspense>
  );
}
