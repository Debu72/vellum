// app/results/[attemptId]/page.jsx
'use client';

import { Suspense, useEffect, useState } from 'react';
import Link from 'next/link';
import { useParams } from 'next/navigation';
import SiteHeader from '@/components/SiteHeader';
import Guard from '@/components/Guard';
import { normalizeAttempt, useAuth } from '@/lib/auth';
import { fetchPaperById } from '@/lib/data';
import { supabase } from '@/lib/supabase';
import { fmtDate, fmtTime } from '@/lib/format';

function ResultsContent() {
  const { attemptId } = useParams();
  const { attempts } = useAuth();

  const cachedAttempt = attempts.find((a) => a.id === attemptId) || null;
  const [fetchedAttempt, setFetchedAttempt] = useState(null);
  const [paper, setPaper] = useState(null);
  const [loading, setLoading] = useState(true);

  const attempt = cachedAttempt || fetchedAttempt;

  useEffect(() => {
    let active = true;
    async function load() {
      setLoading(true);
      try {
        let target = cachedAttempt;
        if (!target) {
          const { data } = await supabase
            .from('attempts')
            .select('*')
            .eq('id', attemptId)
            .maybeSingle();
          target = normalizeAttempt(data);
          if (active) setFetchedAttempt(target);
        }
        if (target?.paperId) {
          const loadedPaper = await fetchPaperById(target.paperId);
          if (active) setPaper(loadedPaper);
        }
      } finally {
        if (active) setLoading(false);
      }
    }
    load();
    return () => {
      active = false;
    };
  }, [attemptId, cachedAttempt]);

  if (loading && !attempt) {
    return (
      <Guard>
        <SiteHeader />
        <main className="page">
          <p className="lede">Loading results…</p>
        </main>
      </Guard>
    );
  }

  if (!attempt) {
    return (
      <Guard>
        <SiteHeader />
        <main className="page">
          <Link href="/account" className="back-link">← Account &amp; history</Link>
          <p className="lede">This attempt could not be found.</p>
        </main>
      </Guard>
    );
  }

  const pct = attempt.total ? Math.round((attempt.correct / attempt.total) * 100) : 0;
  const accuracy = attempt.correct + attempt.incorrect
    ? Math.round((attempt.correct / (attempt.correct + attempt.incorrect)) * 100)
    : 0;

  const sectionList = attempt.sections?.length
    ? attempt.sections
    : (paper?.sections || []).map((s) => ({
        id: s.id,
        name: s.name,
        total: paper.questions.filter((q) => q.sectionId === s.id).length,
        correct: paper.questions.filter(
          (q) => q.sectionId === s.id && attempt.answers?.[q.id] === q.answer
        ).length,
      }));

  return (
    <Guard>
      <SiteHeader />
      <main className="page">
        <Link href="/account" className="back-link">← Account &amp; history</Link>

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
          <span className="ok" style={{ width: `${attempt.total ? (attempt.correct / attempt.total) * 100 : 0}%` }} />
          <span className="bad" style={{ width: `${attempt.total ? (attempt.incorrect / attempt.total) * 100 : 0}%` }} />
          <span className="skip" style={{ width: `${attempt.total ? (attempt.unattempted / attempt.total) * 100 : 0}%` }} />
        </div>

        <div className="stat-grid">
          <div className="stat stat-cobalt"><p className="k">Correct</p><p className="v">{attempt.correct}</p></div>
          <div className="stat stat-accent"><p className="k">Incorrect</p><p className="v">{attempt.incorrect}</p></div>
          <div className="stat stat-amber"><p className="k">Unattempted</p><p className="v">{attempt.unattempted}</p></div>
          <div className="stat stat-ok"><p className="k">Accuracy</p><p className="v">{accuracy}%</p></div>
          <div className="stat"><p className="k">Time taken</p><p className="v mono-v">{fmtTime(attempt.durationUsed)}</p></div>
        </div>

        {sectionList.length > 0 && (
          <section className="block">
            <div className="block-head">
              <p className="eyebrow">Section breakdown</p>
            </div>
            <div className="sec-breakdown">
              {sectionList.map((s) => {
                const total = s.total || 0;
                const correct = s.correct || 0;
                return (
                  <div key={s.id} className="sec-row">
                    <span className="sec-name">{s.name}</span>
                    <div className="bar">
                      <span className="ok" style={{ width: `${total ? (correct / total) * 100 : 0}%` }} />
                    </div>
                    <span className="mono sec-score">{correct}/{total}</span>
                  </div>
                );
              })}
            </div>
          </section>
        )}

        {paper && paper.questions.length > 0 && (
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
                      {q.imageUrl && (
                        <div className="qz-q-media">
                          <img src={q.imageUrl} alt="Question figure" className="qz-q-img" />
                        </div>
                      )}
                      {q.options.map((opt, oi) => {
                        const isCorrect = oi === q.answer;
                        const isGiven = oi === given;
                        const optImg = q.optionImages?.[oi];
                        return (
                          <div
                            key={oi}
                            className={`rev-opt ${isCorrect ? 'is-correct' : ''} ${isGiven && !isCorrect ? 'is-wrong' : ''}`}
                          >
                            <span className="qz-opt-key mono">{'ABCD'[oi]}</span>
                            {optImg ? (
                              <img src={optImg} alt={`Option ${'ABCD'[oi]}`} className="qz-opt-img" />
                            ) : (
                              <span>{opt}</span>
                            )}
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
        )}
      </main>
    </Guard>
  );
}

export default function ResultsPage() {
  return (
    <Suspense fallback={<div className="boot" />}>
      <ResultsContent />
    </Suspense>
  );
}
