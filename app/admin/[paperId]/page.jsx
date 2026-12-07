// app/admin/[paperId]/page.jsx
'use client';

import { Suspense, useState } from 'react';
import Link from 'next/link';
import { useParams } from 'next/navigation';
import SiteHeader from '@/components/SiteHeader';
import Guard from '@/components/Guard';
import { getPaper } from '@/lib/data';

function PaperEditorContent() {
  const { paperId } = useParams();
  const paper = getPaper(paperId);

  const [settings, setSettings] = useState(
    paper
      ? {
          title: paper.title,
          year: paper.year,
          difficulty: paper.difficulty,
          timerMode: paper.timerMode,
          durationMin: paper.durationMin,
        }
      : null
  );
  const [sections, setSections] = useState(paper ? paper.sections.map((s) => ({ ...s })) : []);
  const [questions, setQuestions] = useState(
    paper ? paper.questions.map((q) => ({ ...q, options: [...q.options] })) : []
  );
  const [saved, setSaved] = useState(false);

  if (!paper || !settings) {
    return (
      <Guard role="admin">
        <SiteHeader />
        <main className="page"><p className="lede">Paper not found.</p></main>
      </Guard>
    );
  }

  const patchSettings = (patch) => setSettings((s) => ({ ...s, ...patch }));

  const patchSection = (i, patch) =>
    setSections((prev) => prev.map((s, idx) => (idx === i ? { ...s, ...patch } : s)));

  const patchQuestion = (i, patch) =>
    setQuestions((prev) => prev.map((q, idx) => (idx === i ? { ...q, ...patch } : q)));

  const patchOption = (i, oi, value) =>
    setQuestions((prev) =>
      prev.map((q, idx) =>
        idx === i ? { ...q, options: q.options.map((o, j) => (j === oi ? value : o)) } : q
      )
    );

  const save = () => {
    setSaved(true);
    setTimeout(() => setSaved(false), 2200);
  };

  return (
    <Guard role="admin">
      <SiteHeader />
      <main className="page">
        <Link href="/admin" className="back-link">← All papers</Link>

        <div className="split">
          <aside className="split-aside">
            <p className="eyebrow">{paper.examCode}</p>
            <h1 className="display-2 exam-title">Paper settings</h1>

            <div className="field">
              <label>Title</label>
              <input
                className="input"
                value={settings.title}
                onChange={(e) => patchSettings({ title: e.target.value })}
              />
            </div>

            <div className="field-row">
              <div className="field">
                <label>Year</label>
                <input
                  className="input"
                  type="number"
                  value={settings.year}
                  onChange={(e) => patchSettings({ year: Number(e.target.value) })}
                />
              </div>
              <div className="field">
                <label>Difficulty</label>
                <select
                  className="input"
                  value={settings.difficulty}
                  onChange={(e) => patchSettings({ difficulty: e.target.value })}
                >
                  <option>Easy</option>
                  <option>Moderate</option>
                  <option>Hard</option>
                </select>
              </div>
            </div>

            <div className="field">
              <label>Timer mode</label>
              <div className="seg seg-full">
                <button
                  className={settings.timerMode === 'total' ? 'on' : ''}
                  onClick={() => patchSettings({ timerMode: 'total' })}
                >
                  Total
                </button>
                <button
                  className={settings.timerMode === 'sectional' ? 'on' : ''}
                  onClick={() => patchSettings({ timerMode: 'sectional' })}
                >
                  Sectional
                </button>
              </div>
            </div>

            <div className="field">
              <label>Total duration (minutes)</label>
              <input
                className="input"
                type="number"
                value={settings.durationMin}
                onChange={(e) => patchSettings({ durationMin: Number(e.target.value) })}
              />
            </div>

            <div className="field">
              <label>Sections</label>
              {sections.map((s, i) => (
                <div key={s.id} className="section-edit">
                  <input
                    className="input"
                    value={s.name}
                    onChange={(e) => patchSection(i, { name: e.target.value })}
                  />
                  <input
                    className="input input-num"
                    type="number"
                    value={s.durationMin}
                    onChange={(e) => patchSection(i, { durationMin: Number(e.target.value) })}
                  />
                  <button
                    className="icon-btn"
                    onClick={() => setSections((prev) => prev.filter((_, idx) => idx !== i))}
                    aria-label="Remove section"
                  >
                    ×
                  </button>
                </div>
              ))}
              <button
                className="btn btn-ghost btn-xs"
                onClick={() =>
                  setSections((prev) => [
                    ...prev,
                    { id: `s${Date.now()}`, name: 'New section', durationMin: 10 },
                  ])
                }
              >
                + Add section
              </button>
            </div>
          </aside>

          <section className="split-main">
            <div className="split-head">
              <p className="eyebrow">Questions</p>
              <span className="mono muted">{questions.length} total</span>
            </div>

            <div className="q-editor">
              {questions.map((q, i) => (
                <details key={q.id} className="q-edit-row">
                  <summary>
                    <span className="mono rev-num">{String(i + 1).padStart(2, '0')}</span>
                    <span className="rev-text">{q.text}</span>
                    <span className="pill">{sections.find((s) => s.id === q.sectionId)?.name || '—'}</span>
                  </summary>

                  <div className="q-edit-body">
                    <div className="field">
                      <label>Question</label>
                      <textarea
                        className="input textarea"
                        rows={2}
                        value={q.text}
                        onChange={(e) => patchQuestion(i, { text: e.target.value })}
                      />
                    </div>

                    <div className="field">
                      <label>Section</label>
                      <select
                        className="input"
                        value={q.sectionId}
                        onChange={(e) => patchQuestion(i, { sectionId: e.target.value })}
                      >
                        {sections.map((s) => (
                          <option key={s.id} value={s.id}>{s.name}</option>
                        ))}
                      </select>
                    </div>

                    <div className="field">
                      <label>Options — mark the correct one</label>
                      {q.options.map((opt, oi) => (
                        <div key={oi} className="option-edit">
                          <button
                            className={`opt-dot ${q.answer === oi ? 'on' : ''}`}
                            onClick={() => patchQuestion(i, { answer: oi })}
                            aria-label={`Mark option ${oi + 1} correct`}
                          />
                          <input
                            className="input"
                            value={opt}
                            onChange={(e) => patchOption(i, oi, e.target.value)}
                          />
                        </div>
                      ))}
                    </div>
                  </div>
                </details>
              ))}
            </div>

            <div className="save-bar">
              <span className="mono muted">
                {saved ? 'Saved · local only' : 'Unsaved changes are local to this session'}
              </span>
              <button className="btn btn-primary" onClick={save}>
                {saved ? 'Saved ✓' : 'Save changes'}
              </button>
            </div>
          </section>
        </div>
      </main>
    </Guard>
  );
}

export default function PaperEditorPage() {
  return (
    <Suspense fallback={null}>
      <PaperEditorContent />
    </Suspense>
  );
}