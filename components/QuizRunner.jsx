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
  const [openInfoSec, setOpenInfoSec] = useState(null);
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

  const clearResponse = () => {
    setAnswers((prev) => {
      if (!(current.id in prev)) return prev;
      const copy = { ...prev };
      delete copy[current.id];
      return copy;
    });
  };

  const goByIndex = (targetIdx) => {
    const clamped = Math.max(0, Math.min(questions.length - 1, targetIdx));
    setQIdx(clamped);
    const targetQ = questions[clamped];
    if (targetQ) {
      const targetSec = sections.findIndex((s) => s.id === targetQ.sectionId);
      if (targetSec >= 0) setSecIdx(targetSec);
    }
  };

  const handleSaveAndNext = () => {
    if (qIdx < questions.length - 1) {
      goByIndex(qIdx + 1);
    }
  };

  const handleMarkAndNext = () => {
    setMarked((prev) => ({ ...prev, [current.id]: true }));
    if (qIdx < questions.length - 1) {
      goByIndex(qIdx + 1);
    }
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
        tier: paper.tier || null,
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

  const getSectionStats = (sectionId) => {
    const qs = questions.filter((q) => q.sectionId === sectionId);
    let answeredOnly = 0;
    let answeredMarked = 0;
    let markedOnly = 0;
    let notAnswered = 0;
    for (const q of qs) {
      const isAns = hasAnswer(answers[q.id]);
      const isMark = Boolean(marked[q.id]);
      if (isAns && isMark) answeredMarked += 1;
      else if (isAns) answeredOnly += 1;
      else if (isMark) markedOnly += 1;
      else notAnswered += 1;
    }
    return {
      total: qs.length,
      attempted: answeredOnly + answeredMarked,
      notAttempted: markedOnly + notAnswered,
      answeredOnly,
      answeredMarked,
      markedOnly,
      notAnswered,
    };
  };

  const tileClass = (q, index) => {
    const classes = ['tile'];
    const isAns = hasAnswer(answers[q.id]);
    const isMark = Boolean(marked[q.id]);
    if (isAns && isMark) classes.push('ans-marked');
    else if (isAns) classes.push('answered');
    else if (isMark) classes.push('marked-only');
    if (index === qIdx) classes.push('current');
    return classes.join(' ');
  };

  const currentAnswered = hasAnswer(answers[current.id]);

  return (
    <div className="qz" style={{ '--exam-accent': paper.accentColor || '#2952cc' }}>
      <header className="qz-top">
        <div className="qz-left">
          <span className="qz-exam mono">
            {paper.examCode} · {paper.year}{paper.tier ? ` · ${paper.tier}` : ''}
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

          <button
            className={`btn btn-ghost qz-nav-toggle ${navOpen ? 'is-open' : ''}`}
            onClick={() => setNavOpen((v) => !v)}
            aria-label={navOpen ? 'Close question navigator' : 'Open question navigator'}
            aria-expanded={navOpen}
          >
            <span className="burger" aria-hidden="true">
              <i />
              <i />
              <i />
            </span>
          </button>
        </div>
      </header>

      <div className="qz-body">
        <main className="qz-main">
          {sections.length > 0 && (
            <div className="sec-strip">
              {sections.map((s, si) => {
                const stats = getSectionStats(s.id);
                const infoOpen = openInfoSec === s.id;
                return (
                  <div
                    key={s.id}
                    className={`sec-tab-wrap ${si === secIdx ? 'on' : ''}`}
                    onMouseLeave={() => infoOpen && setOpenInfoSec(null)}
                  >
                    <button
                      type="button"
                      className={`sec-tab ${si === secIdx ? 'on' : ''}`}
                      onClick={() => jumpToSection(si)}
                    >
                      <span className="n">{s.name}</span>
                      <span className="v">
                        {mode === 'sectional'
                          ? fmtTime(sectionLeft[s.id])
                          : `${stats.attempted}/${stats.total} done`}
                      </span>
                    </button>

                    <button
                      type="button"
                      className="sec-info-btn mono"
                      onClick={(e) => {
                        e.stopPropagation();
                        setOpenInfoSec((cur) => (cur === s.id ? null : s.id));
                      }}
                      onMouseEnter={() => setOpenInfoSec(s.id)}
                      aria-label={`Section summary for ${s.name}`}
                      title="Section summary"
                    >
                      i
                    </button>

                    {infoOpen && (
                      <div className="sec-info-pop" role="tooltip">
                        <div className="sec-info-title mono">{s.name}</div>
                        <div className="sec-info-row">
                          <span><i className="sw answered" /> Attempted</span>
                          <span className="mono">{stats.attempted}</span>
                        </div>
                        <div className="sec-info-row">
                          <span><i className="sw" /> Not attempted</span>
                          <span className="mono">{stats.notAttempted}</span>
                        </div>
                        <div className="sec-info-row">
                          <span><i className="sw marked-only" /> Marked only</span>
                          <span className="mono">{stats.markedOnly}</span>
                        </div>
                        <div className="sec-info-row">
                          <span><i className="sw ans-marked" /> Ans &amp; Marked</span>
                          <span className="mono">{stats.answeredMarked}</span>
                        </div>
                      </div>
                    )}
                  </div>
                );
              })}
            </div>
          )}

          <div className="qz-q-scroll">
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
          </div>

          <div className="qz-actions">
            <div className="qz-act-group">
              <button
                type="button"
                className="btn btn-ghost"
                onClick={handleMarkAndNext}
              >
                Mark for Review &amp; Next
              </button>
              <button
                type="button"
                className="btn btn-ghost"
                disabled={!currentAnswered}
                onClick={clearResponse}
              >
                Clear Response
              </button>
            </div>

            <div className="qz-act-group qz-act-right">
              <button
                type="button"
                className="btn btn-ghost"
                disabled={qIdx === 0}
                onClick={() => goByIndex(qIdx - 1)}
              >
                ← Previous
              </button>
              <button
                type="button"
                className="btn btn-primary"
                disabled={qIdx === questions.length - 1}
                onClick={handleSaveAndNext}
              >
                Save &amp; Next →
              </button>
            </div>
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
          <div className="qz-nav-scroll">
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
                          {hasAnswer(answers[q.id]) && marked[q.id] && (
                            <span className="mark-dot" aria-hidden="true" />
                          )}
                        </button>
                      )
                  )}
                </div>
              </div>
            ))}

            <div className="qz-legend">
              <span><i className="sw answered" /> Answered</span>
              <span><i className="sw ans-marked" /> Ans &amp; Marked</span>
              <span><i className="sw marked-only" /> Marked</span>
              <span><i className="sw" /> Not Answered</span>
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
          </div>

          <div className="qz-nav-submit">
            <button
              type="button"
              className="btn btn-primary btn-block"
              onClick={() => {
                setNavOpen(false);
                setConfirmOpen(true);
              }}
            >
              Submit
            </button>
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
