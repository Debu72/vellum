// components/QuizRunner.jsx
'use client';

import { useCallback, useEffect, useRef, useState } from 'react';
import { useRouter } from 'next/navigation';
import { useAuth } from '@/lib/auth';
import { scoreQuestion } from '@/lib/data';
import { fmtTime } from '@/lib/format';
import { ThemeToggle } from '@/lib/theme';

const hasAnswer = (val) => (Array.isArray(val) ? val.length > 0 : val != null);

export default function QuizRunner({ paper }) {
  const router = useRouter();
  const { saveAttempt } = useAuth();

  const questions = paper.questions;
  const sections = paper.sections;
  const allowSectional =
    paper.examId !== 'wbjeca' &&
    sections.length > 1 &&
    sections.some((s) => s.durationMin < paper.durationMin);

  const [mode, setMode] = useState(
    allowSectional ? paper.timerMode : 'total'
  ); // 'total' | 'sectional'
  const [secIdx, setSecIdx] = useState(0);
  const [qIdx, setQIdx] = useState(0);
  const [answers, setAnswers] = useState({});
  const [marked, setMarked] = useState({});
  const [totalLeft, setTotalLeft] = useState(paper.durationMin * 60);
  const [sectionLeft, setSectionLeft] = useState(() =>
    Object.fromEntries(sections.map((s) => [s.id, s.durationMin * 60]))
  );
  const [confirmOpen, setConfirmOpen] = useState(false);
  const [navOpen, setNavOpen] = useState(false);
  const [submitting, setSubmitting] = useState(false);
  const [submitError, setSubmitError] = useState('');

  const startedAt = useRef(0);
  const finishedRef = useRef(false);

  useEffect(() => {
    startedAt.current = Date.now();
  }, []);

  const section = sections[secIdx];
  const remaining = mode === 'total' ? totalLeft : sectionLeft[section.id];
  const current = questions[qIdx];
  const answeredCount = questions.filter((q) => hasAnswer(answers[q.id])).length;
  const markedCount = Object.keys(marked).filter((k) => marked[k]).length;

  const isOptionSelected = (q, optIdx) =>
    q.isMsq
      ? Array.isArray(answers[q.id]) && answers[q.id].includes(optIdx)
      : answers[q.id] === optIdx;

  const handleOptionClick = (q, optIdx) => {
    if (!q.isMsq) {
      setAnswers((prev) => ({ ...prev, [q.id]: optIdx }));
      return;
    }
    setAnswers((prev) => {
      const cur = Array.isArray(prev[q.id]) ? prev[q.id] : [];
      const exists = cur.includes(optIdx);
      const nextArr = exists
        ? cur.filter((x) => x !== optIdx)
        : [...cur, optIdx].sort((a, b) => a - b);
      const copy = { ...prev };
      if (nextArr.length === 0) delete copy[q.id];
      else copy[q.id] = nextArr;
      return copy;
    });
  };

  /* ------------------------------------------------------------- finishing */
  const finish = useCallback(
    async (reason) => {
      if (finishedRef.current) return;
      finishedRef.current = true;
      setSubmitting(true);
      setSubmitError('');

      const results = questions.map((q) => ({ q, res: scoreQuestion(q, answers[q.id]) }));
      const correctCount = results.filter((r) => r.res.state === 'ok').length;
      const partialCount = results.filter((r) => r.res.state === 'partial').length;
      const incorrectCount = results.filter((r) => r.res.state === 'bad').length;
      const unattemptedCount = results.filter((r) => r.res.state === 'skip').length;

      const attempt = {
        id: crypto.randomUUID(),
        paperId: paper.id,
        examId: paper.examId,
        examName: paper.examName,
        paperTitle: paper.title,
        year: paper.year,
        difficulty: paper.difficulty,
        submittedAt: Date.now(),
        reason,
        durationUsed: Math.round((Date.now() - startedAt.current) / 1000),
        total: questions.length,
        correct: correctCount,
        incorrect: incorrectCount,
        unattempted: unattemptedCount,
        answers,
        sections: sections.map((s) => {
          const secRows = results.filter((r) => r.q.sectionId === s.id);
          const secCorrect = secRows.filter((r) => r.res.state === 'ok').length;
          const secPartial = secRows.filter((r) => r.res.state === 'partial').length;
          const secIncorrect = secRows.filter((r) => r.res.state === 'bad').length;
          const secUnattempted = secRows.filter((r) => r.res.state === 'skip').length;
          const maxMarks = secRows.reduce((sum, r) => sum + r.res.maxMarks, 0);
          const earnedMarks = +secRows.reduce((sum, r) => sum + r.res.marks, 0).toFixed(2);
          return {
            id: s.id,
            name: s.name,
            total: secRows.length,
            correct: secCorrect,
            partial: secPartial,
            incorrect: secIncorrect,
            unattempted: secUnattempted,
            maxMarks,
            earnedMarks,
            partialCount,
          };
        }),
      };

      try {
        await saveAttempt(attempt);
        router.push(`/results/${attempt.id}`);
      } catch (err) {
        finishedRef.current = false;
        setSubmitting(false);
        setSubmitError(err?.message || 'Could not save attempt to database.');
      }
    },
    [answers, paper, questions, router, saveAttempt, sections]
  );

  /* ------------------------------------------------------------- countdown */
  useEffect(() => {
    if (finishedRef.current || remaining <= 0) return;
    const t = setTimeout(() => {
      const nextTotal = totalLeft - 1;
      const curSecLeft = sectionLeft[section.id] ?? 0;
      const nextSec = Math.max(0, curSecLeft - 1);

      setTotalLeft(Math.max(0, nextTotal));
      setSectionLeft((prev) => ({
        ...prev,
        [section.id]: nextSec,
      }));

      if (nextTotal <= 0) {
        finish('time');
        return;
      }

      if (mode === 'sectional' && curSecLeft <= 1) {
        if (secIdx < sections.length - 1) {
          const next = secIdx + 1;
          setSecIdx(next);
          const first = questions.findIndex((q) => q.sectionId === sections[next].id);
          if (first >= 0) setQIdx(first);
        } else {
          finish('time');
        }
      }
    }, 1000);
    return () => clearTimeout(t);
  }, [remaining, mode, section.id, totalLeft, sectionLeft, secIdx, sections, questions, finish]);

  /* ------------------------------------------------------------ navigation */
  const goTo = (index, sectionIndex) => {
    setQIdx(index);
    if (sectionIndex != null) setSecIdx(sectionIndex);
    setNavOpen(false);
  };

  const jumpToSection = (si) => {
    setSecIdx(si);
    const first = questions.findIndex((q) => q.sectionId === sections[si].id);
    if (first >= 0) setQIdx(first);
  };

  const tileClass = (q, index) => {
    const classes = ['tile'];
    if (hasAnswer(answers[q.id])) classes.push('answered');
    if (index === qIdx) classes.push('current');
    return classes.join(' ');
  };

  return (
    <div className="qz" style={{ '--exam-accent': paper.accentColor || '#2952cc' }}>
      <header className="qz-top">
        <div className="qz-left">
          <span className="qz-exam mono">
            {paper.examCode} · {paper.year} · {paper.difficulty}
          </span>
          <span className="qz-title">{paper.title}</span>
        </div>

        <div className="qz-mid">
          {allowSectional && (
            <div className="seg">
              <button
                className={mode === 'total' ? 'on' : ''}
                onClick={() => setMode('total')}
                title="One timer for the whole paper"
              >
                Total
              </button>
              <button
                className={mode === 'sectional' ? 'on' : ''}
                onClick={() => setMode('sectional')}
                title="Independent timer per section"
              >
                Sectional
              </button>
            </div>
          )}
        </div>

        <div className="qz-right">
          <div className={`timer ${remaining <= 60 ? 'warn' : ''}`}>
            <span className="t-label">
              {mode === 'total' ? 'Total time' : section.name}
            </span>
            <span className="t-val">{fmtTime(remaining)}</span>
          </div>

          <ThemeToggle />

          <button className="btn btn-primary qz-submit-btn" onClick={() => setConfirmOpen(true)}>
            Submit
          </button>

          <button
            className="btn btn-ghost qz-nav-toggle"
            onClick={() => setNavOpen((v) => !v)}
            aria-label="Open question navigator"
          >
            ☰
          </button>
        </div>
      </header>

      <div className="qz-body">
        <main className="qz-main">
          {mode === 'sectional' && (
            <div className="sec-strip">
              {sections.map((s, si) => (
                <button
                  key={s.id}
                  className={`sec-tab ${si === secIdx ? 'on' : ''}`}
                  onClick={() => jumpToSection(si)}
                >
                  <span className="n">{s.name}</span>
                  <span className="v">{fmtTime(sectionLeft[s.id])}</span>
                </button>
              ))}
            </div>
          )}

          <div className="qz-q-head">
            <span className="mono">
              Question {String(qIdx + 1).padStart(2, '0')}
            </span>
            <span className="mono muted">/ {questions.length}</span>
            <span className="pill">{sections.find((s) => s.id === current.sectionId)?.name}</span>
            {current.isMsq && <span className="pill pill-msq">MSQ · Multi-select</span>}
            {current.isMsq && <span className="pill">+{current.marks} · no −ve</span>}
            {marked[current.id] && <span className="pill pill-accent">Marked</span>}
          </div>

          <h2 className="qz-q-text">{current.text}</h2>

          {current.imageUrl && (
            <div className="qz-q-media">
              <img src={current.imageUrl} alt="Question figure" className="qz-q-img" />
            </div>
          )}

          <div className="qz-options">
            {current.options.map((opt, i) => {
              const optImg = current.optionImages?.[i];
              const selected = isOptionSelected(current, i);
              return (
                <button
                  key={i}
                  className={`qz-opt ${selected ? 'sel' : ''}`}
                  onClick={() => handleOptionClick(current, i)}
                >
                  <span className={`qz-opt-key mono ${current.isMsq ? 'msq' : ''}`}>
                    {current.isMsq && selected ? '✓' : 'ABCD'[i]}
                  </span>
                  {optImg ? (
                    <img src={optImg} alt={`Option ${'ABCD'[i]}`} className="qz-opt-img" />
                  ) : (
                    <span>{opt}</span>
                  )}
                </button>
              );
            })}
          </div>

          <div className="qz-actions">
            <button
              className="btn btn-ghost"
              disabled={qIdx === 0}
              onClick={() => setQIdx((i) => Math.max(0, i - 1))}
            >
              ← Previous
            </button>

            <button
              className="btn btn-ghost"
              onClick={() =>
                setMarked((prev) => ({ ...prev, [current.id]: !prev[current.id] }))
              }
            >
              {marked[current.id] ? 'Unmark' : 'Mark for review'}
            </button>

            <span className="spacer" />

            <button
              className="btn"
              disabled={qIdx === questions.length - 1}
              onClick={() => setQIdx((i) => Math.min(questions.length - 1, i + 1))}
            >
              Next →
            </button>
          </div>
        </main>

        {navOpen && (
          <div
            className="qz-nav-backdrop"
            onClick={() => setNavOpen(false)}
            aria-hidden="true"
          />
        )}

        <aside className={`qz-nav ${navOpen ? 'open' : ''}`}>
          <div className="qz-nav-head">
            <span className="eyebrow">Navigator</span>
            <button className="qz-nav-close" onClick={() => setNavOpen(false)}>
              ×
            </button>
          </div>

          {allowSectional && (
            <div className="qz-nav-mode">
              <span className="qz-nav-mode-label mono">Timer mode</span>
              <div className="seg seg-full">
                <button
                  type="button"
                  className={mode === 'total' ? 'on' : ''}
                  onClick={() => setMode('total')}
                >
                  Total ({fmtTime(totalLeft)})
                </button>
                <button
                  type="button"
                  className={mode === 'sectional' ? 'on' : ''}
                  onClick={() => setMode('sectional')}
                >
                  Sectional
                </button>
              </div>
            </div>
          )}

          {sections.map((s, si) => (
            <div key={s.id} className="qz-nav-section">
              <button
                type="button"
                className={`qz-nav-sec-head qz-nav-sec-btn ${si === secIdx ? 'on' : ''}`}
                onClick={() => {
                  jumpToSection(si);
                  setNavOpen(false);
                }}
              >
                <span>{s.name}</span>
                {mode === 'sectional' && (
                  <span className="mono">{fmtTime(sectionLeft[s.id])}</span>
                )}
              </button>
              <div className="qz-nav-grid">
                {questions.map(
                  (q, index) =>
                    q.sectionId === s.id && (
                      <button
                        key={q.id}
                        className={tileClass(q, index)}
                        onClick={() => goTo(index, si)}
                      >
                        {index + 1}
                        {marked[q.id] && <span className="mark" />}
                      </button>
                    )
                )}
              </div>
            </div>
          ))}

          <div className="qz-legend">
            <span><i className="sw answered" /> Answered</span>
            <span><i className="sw current" /> Current</span>
            <span><i className="sw marked" /> Marked</span>
            <span><i className="sw" /> Untouched</span>
          </div>

          <div className="qz-nav-foot">
            <div className="row">
              <span>Answered</span>
              <span className="mono">{answeredCount} / {questions.length}</span>
            </div>
            <div className="row">
              <span>Marked</span>
              <span className="mono">{markedCount}</span>
            </div>
          </div>
        </aside>
      </div>

      {confirmOpen && (
        <div className="overlay" onClick={() => !submitting && setConfirmOpen(false)}>
          <div className="modal" onClick={(e) => e.stopPropagation()}>
            <p className="eyebrow">Confirm</p>
            <h2 className="display-3">Submit this paper?</h2>
            <p className="modal-lede">
              Once submitted the paper is locked. Unanswered questions score zero.
            </p>

            <div className="modal-rows">
              <div className="row"><span>Answered</span><span className="mono">{answeredCount}</span></div>
              <div className="row"><span>Unanswered</span><span className="mono">{questions.length - answeredCount}</span></div>
              <div className="row"><span>Marked for review</span><span className="mono">{markedCount}</span></div>
              <div className="row"><span>Time remaining</span><span className="mono">{fmtTime(remaining)}</span></div>
            </div>

            {submitError && (
              <p className="auth-hint auth-error" role="alert">
                {submitError}
              </p>
            )}

            <div className="modal-actions">
              <button
                className="btn btn-ghost"
                disabled={submitting}
                onClick={() => setConfirmOpen(false)}
              >
                Keep going
              </button>
              <button
                className="btn btn-primary"
                disabled={submitting}
                onClick={() => finish('manual')}
              >
                {submitting ? 'Submitting…' : 'Submit paper'}
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
