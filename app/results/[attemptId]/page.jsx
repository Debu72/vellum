// app/results/[attemptId]/page.jsx
'use client';

import { Suspense } from 'react';
import Link from 'next/link';
import { useParams } from 'next/navigation';
import SiteHeader from '@/components/SiteHeader';
import Guard from '@/components/Guard';
import { useAuth } from '@/lib/auth';
import { getPaper } from '@/lib/data';
import { fmtDate, fmtTime } from '@/lib/format';

function ResultsContent() {
  const { attemptId } = useParams();
  const { attempts } = useAuth();
  const attempt = attempts.find((a) => a.id === attemptId);

  if (!attempt) {
    return (
      <Guard>
        <SiteHeader />
        <main className="page">
          <p className="lede">This attempt could not be found.</p>
        </main>
      </Guard>
    );
  }

  const paper = getPaper(attempt.paperId);
  const pct = Math.round((attempt.correct / attempt.total) * 100);
  const accuracy = attempt.correct + attempt.incorrect
    ? Math.round((attempt.correct / (attempt.correct + attempt.incorrect)) * 100)
    : 0;

  return (
    <Guard>
      <SiteHeader />
      <main className="page">
        <Link href="/account" className="back-link">← Attempt history</Link>

        <div className="score-hero">
          <div className="score-big">{pct}<span className="score-pct">%</span></div>
          <div className="score-meta">
            <p className="eyebrow">{attempt.examName} · {attempt.year}</p>
            <h1 className="display-3">{attempt.paperTitle}</h1>
            <p className="muted mono">
              {attempt.correct} of {attempt.total} correct · submitted {fmtDate(attempt.submittedAt)}
              {attempt.reason === 'time' ? ' · auto-submitted on timeout' : ''}
            </p>
          </div>
        </div>

        <div className="bar bar-lg">
          <span className="ok" style={{ width: `${(attempt.correct / attempt.total) * 100}%` }} />
          <span className="bad" style={{ width: `${(attempt.incorrect / attempt.total) * 100}%` }} />
          <span className="skip" style={{ width: `${(attempt.unattempted / attempt.total) * 100}%` }} />
        </div>

        <div className="stat-grid">
          <div className="stat"><p className="k">Correct</p><p className="v">{attempt.correct}</p></div>
          <div className="stat"><p className="k">Incorrect</p><p className="v">{attempt.incorrect}</p></div>
          <div className="stat"><p className="k">Unattempted</p><p className="v">{attempt.unattempted}</p></div>
          <div className="stat"><p className="k">Accuracy</p><p className="v">{accuracy}%</p></div>
          <div className="stat"><p className="k">Time taken</p><p className="v mono-v">{fmtTime(attempt.durationUsed)}</p></div>
        </div>

        <section className="block">
          <div className="block-head">
            <p className="eyebrow">Section breakdown</p>
          </div>
          <div className="sec-breakdown">
            {(attempt.sections?.length ? attempt.sections : paper.sections.map((s) => ({ id: s.id, name: s.name, total: 0, correct: 0 }))).map((s) => {
              const total = s.total || paper.questions.filter((q) => q.sectionId === s.id).length;
              const correct = s.correct || paper.questions.filter((q) => q.sectionId === s.id && attempt.answers[q.id] === q.answer).length;
              return (
                <div key={s.id} className="sec-row">
                  <span className="sec-name">{s.name}</span>
                  <div className="bar">
                    <span className="ok" style={{ width: `${(correct / total) * 100}%` }} />
                  </div>
                  <span className="mono sec-score">{correct}/{total}</span>
                </div>
              );
            })}
          </div>
        </section>

        <section className="block">
          <div className="block-head">
            <p className="eyebrow">Review</p>
          </div>

          <div className="rev-list">
            {paper.questions.map((q, i) => {
              const given = attempt.answers?.[q.id] ?? null;
              const ok = given === q.answer;
              const state = given === null ? 'skip' : ok ? 'ok' : 'bad';
              return (
                <details key={q.id} className="rev-row">
                  <summary>
                    <span className="mono rev-num">{String(i + 1).padStart(2, '0')}</span>
                    <span className="rev-text">{q.text}</span>
                    <span className={`rev-tag ${state}`}>
                      {state === 'ok' ? 'Correct' : state === 'bad' ? 'Incorrect' : 'Skipped'}
                    </span>
                  </summary>
                  <div className="rev-body">
                    {q.options.map((opt, oi) => {
                      const isCorrect = oi === q.answer;
                      const isGiven = oi === given;
                      return (
                        <div
                          key={oi}
                          className={`rev-opt ${isCorrect ? 'is-correct' : ''} ${isGiven && !isCorrect ? 'is-wrong' : ''}`}
                        >
                          <span className="qz-opt-key mono">{'ABCD'[oi]}</span>
                          <span>{opt}</span>
                          {isGiven && <em className="rev-note">your answer</em>}
                          {isCorrect && !isGiven && <em className="rev-note">correct answer</em>}
                        </div>
                      );
                    })}
                  </div>
                </details>
              );
            })}
          </div>
        </section>
      </main>
    </Guard>
  );
}

export default function ResultsPage() {
  return (
    <Suspense fallback={null}>
      <ResultsContent />
    </Suspense>
  );
}