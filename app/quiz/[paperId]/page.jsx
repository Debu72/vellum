// app/quiz/[paperId]/page.jsx
'use client';

import { Suspense } from 'react';
import { useParams } from 'next/navigation';
import Guard from '@/components/Guard';
import QuizRunner from '@/components/QuizRunner';
import { getPaper } from '@/lib/data';

function QuizContent() {
  const { paperId } = useParams();
  const paper = getPaper(paperId);

  return (
    <Guard>
      {paper ? (
        <QuizRunner paper={paper} />
      ) : (
        <main className="page">
          <p className="lede">That paper could not be found.</p>
        </main>
      )}
    </Guard>
  );
}

export default function QuizPage() {
  return (
    <Suspense fallback={null}>
      <QuizContent />
    </Suspense>
  );
}