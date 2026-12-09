// app/quiz/[paperId]/page.jsx
'use client';

import { Suspense, useEffect, useState } from 'react';
import Link from 'next/link';
import { useParams } from 'next/navigation';
import Guard from '@/components/Guard';
import SiteHeader from '@/components/SiteHeader';
import QuizRunner from '@/components/QuizRunner';
import { fetchPaperById } from '@/lib/data';

function QuizContent() {
  const { paperId } = useParams();
  const [paper, setPaper] = useState(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    let active = true;
    fetchPaperById(paperId)
      .then((res) => {
        if (active) setPaper(res);
      })
      .catch(() => {
        if (active) setPaper(null);
      })
      .finally(() => {
        if (active) setLoading(false);
      });
    return () => {
      active = false;
    };
  }, [paperId]);

  return (
    <Guard>
      {loading ? (
        <div className="qz" aria-busy="true" aria-label="Loading paper">
          <header className="qz-top">
            <div className="qz-left">
              <span className="skel" style={{ width: 110, height: 10, marginBottom: 5 }} />
              <span className="skel" style={{ width: 180, height: 17 }} />
            </div>
            <div className="qz-right" style={{ marginLeft: 'auto' }}>
              <span className="skel" style={{ width: 72, height: 26 }} />
            </div>
          </header>
          <div className="qz-body">
            <main className="qz-main">
              <div className="qz-q-scroll">
                <div className="qz-q-head">
                  <span className="skel" style={{ width: 96, height: 14 }} />
                  <span className="skel" style={{ width: 110, height: 20 }} />
                </div>
                <span className="skel" style={{ width: '90%', height: 22, marginBottom: 10 }} />
                <span className="skel" style={{ width: '72%', height: 22, marginBottom: 26 }} />
                <div className="qz-options">
                  {[0, 1, 2, 3].map((n) => (
                    <div key={n} className="qz-opt" style={{ pointerEvents: 'none' }}>
                      <span className="skel" style={{ width: 24, height: 24, flex: 'none' }} />
                      <span className="skel" style={{ width: `${55 + n * 8}%`, height: 15 }} />
                    </div>
                  ))}
                </div>
              </div>
            </main>
            <aside className="qz-nav">
              <div className="qz-nav-scroll">
                <span className="skel" style={{ width: 90, height: 12, marginBottom: 18 }} />
                <div className="qz-nav-grid">
                  {Array.from({ length: 15 }).map((_, i) => (
                    <span key={i} className="skel" style={{ aspectRatio: '1', width: '100%' }} />
                  ))}
                </div>
              </div>
            </aside>
          </div>
        </div>
      ) : paper && paper.questions.length > 0 && paper.sections.length > 0 ? (
        <QuizRunner paper={paper} />
      ) : (
        <>
          <SiteHeader />
          <main className="page">
            <Link href="/exams" className="back-link">
              ← All examinations
            </Link>
            <p className="lede">
              {paper
                ? 'This paper has no questions yet.'
                : 'That paper could not be found.'}
            </p>
          </main>
        </>
      )}
    </Guard>
  );
}

export default function QuizPage() {
  return (
    <Suspense fallback={<div className="boot" />}>
      <QuizContent />
    </Suspense>
  );
}
