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
        <main className="page">
          <p className="lede">Loading paper…</p>
        </main>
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
