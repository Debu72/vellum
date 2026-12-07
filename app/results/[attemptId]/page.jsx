// app/results/[attemptId]/page.jsx
'use client';

import { Suspense, useEffect, useState } from 'react';
import Link from 'next/link';
import { useParams } from 'next/navigation';
import SiteHeader from '@/components/SiteHeader';
import Guard from '@/components/Guard';
import { normalizeAttempt, useAuth } from '@/lib/auth';
import { fetchPaperById, scoreQuestion } from '@/lib/data';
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

  const sectionList = (paper?.sections?.length ? paper.sections : attempt.sections || []).map((s) => {
    if (paper?.questions?.length) {
      const secRows = paper.questions
        .filter((q) => q.sectionId === s.id)
        .map((q) => ({ q, res: scoreQuestion(q, attempt.answers?.[q.id]) }));
      const correct = secRows.filter((r) => r.res.state === 'ok').length;
      const partial = secRows.filter((r) => r.res.state === 'partial').length;
      const incorrect = secRows.filter((r) => r.res.state === 'bad').length;
      const unattempted = secRows.filter((r) => r.res.state === 'skip').length;
      const maxMarks = secRows.reduce((sum, r) => sum + r.res.maxMarks, 0);
      const marks = +secRows.reduce((sum, r) => sum + r.res.marks, 0).toFixed(2);
      return { id: s.id, name: s.name, total: secRows.length, correct, partial, incorrect, unattempted, maxMarks, marks };
    }
    const total = s.total || 0;
    const correct = s.correct || 0;
    const partial = s.partial || 0;
    const incorrect = s.incorrect || 0;
    const unattempted = s.unattempted ?? Math.max(0, total - correct - partial - incorrect);
    const maxMarks = s.maxMarks ?? total;
    const marks = s.earnedMarks ?? +(correct - incorrect * 0.25).toFixed(2);
    return { id: s.id, name: s.name, total, correct, partial, incorrect, unattempted, maxMarks, marks };
  });

  const totalMarks = +sectionList.reduce((sum, s) => sum + s.marks, 0).toFixed(2);
  const totalMaxMarks = sectionList.reduce((sum, s) => sum + s.maxMarks, 0) || attempt.total;
  const partialCount = sectionList.reduce((sum, s) => sum + s.partial, 0);

  const reviewItems = (paper?.questions || [])
    .map((q, i) => {
      const res = scoreQuestion(q, attempt.answers?.[q.id]);
      const correctList =
        Array.isArray(q.answers) && q.answers.length > 0 ? q.answers : [q.answer];
      return { q, index: i, res, correctList };
    })
    .filter((item) => item.res.state !== 'ok');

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
          <div className="stat stat-cobalt"><p className="k">Score</p><p className="v">{totalMarks}<span className="muted" style={{ fontSize: '0.5em' }}> / {totalMaxMarks}</span></p></div>
          <div className="stat stat-ok"><p className="k">Correct</p><p className="v">{attempt.correct}</p></div>
          {partialCount > 0 && (
            <div className="stat stat-cobalt"><p className="k">Partial (MSQ)</p><p className="v">{partialCount}</p></div>
          )}
          <div className="stat stat-accent"><p className="k">Incorrect</p><p className="v">{attempt.incorrect}</p></div>
          <div className="stat stat-amber"><p className="k">Unattempted</p><p className="v">{attempt.unattempted}</p></div>
          <div className="stat"><p className="k">Accuracy</p><p className="v">{accuracy}%</p></div>
          <div className="stat"><p className="k">Time taken</p><p className="v mono-v">{fmtTime(attempt.durationUsed)}</p></div>
        </div>

        {sectionList.length > 0 && (
          <section className="block">
            <div className="block-head">
              <p className="eyebrow">Sectional breakdown</p>
              <span className="mono muted">
                {partialCount > 0 || totalMaxMarks !== attempt.total
                  ? 'Section-wise marks & MSQ partial scoring'
                  : '+1 correct · −0.25 incorrect'}
              </span>
            </div>
            <div className="sec-breakdown">
              {sectionList.map((s) => {
                const total = s.total || 0;
                return (
                  <div key={s.id} className="sec-row">
                    <span className="sec-name">{s.name}</span>
                    <div className="bar">
                      <span className="ok" style={{ width: `${total ? (s.correct / total) * 100 : 0}%` }} />
                      <span className="partial" style={{ width: `${total ? (s.partial / total) * 100 : 0}%` }} />
                      <span className="bad" style={{ width: `${total ? (s.incorrect / total) * 100 : 0}%` }} />
                      <span className="skip" style={{ width: `${total ? (s.unattempted / total) * 100 : 0}%` }} />
                    </div>
                    <div className="sec-metrics mono">
                      <span className="sec-m-ok">✓ {s.correct}</span>
                      {s.partial > 0 && <span className="sec-m-partial">◐ {s.partial}</span>}
                      <span className="sec-m-bad">✗ {s.incorrect}</span>
                      <span className="sec-m-skip">— {s.unattempted}</span>
                      <span className="sec-m-marks">{s.marks}/{s.maxMarks}</span>
                    </div>
                  </div>
                );
              })}
            </div>
          </section>
        )}

        {paper && paper.questions.length > 0 && (
          <section className="block">
            <div className="block-head">
              <p className="eyebrow">Review — Incorrect, Partial &amp; Skipped</p>
              <span className="mono muted">{reviewItems.length} to review</span>
            </div>

            {reviewItems.length === 0 ? (
              <p className="empty">Every question answered correctly. Nothing to review!</p>
            ) : (
              <div className="rev-list">
                {reviewItems.map(({ q, index, res, correctList }) => (
                  <details key={q.id} className="rev-row" open={res.state === 'bad' || res.state === 'partial'}>
                    <summary>
                      <span className="mono rev-num">{String(index + 1).padStart(2, '0')}</span>
                      <span className="rev-text">{q.text}</span>
                      <span className={`rev-tag ${res.state}`}>
                        {res.state === 'bad'
                          ? 'Incorrect'
                          : res.state === 'partial'
                          ? `Partial (+${res.marks})`
                          : 'Skipped'}
                      </span>
                    </summary>
                    <div className="rev-body">
                      {q.imageUrl && (
                        <div className="qz-q-media">
                          <img src={q.imageUrl} alt="Question figure" className="qz-q-img" />
                        </div>
                      )}
                      {q.options.map((opt, oi) => {
                        const isCorrect = correctList.includes(oi);
                        const isGiven = res.selected.includes(oi);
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
                ))}
              </div>
            )}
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
