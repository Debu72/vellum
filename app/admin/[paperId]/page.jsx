// app/admin/[paperId]/page.jsx
'use client';

import { Suspense, useEffect, useState } from 'react';
import Link from 'next/link';
import { useParams, useRouter } from 'next/navigation';
import SiteHeader from '@/components/SiteHeader';
import Guard from '@/components/Guard';
import { deletePaperInDb, fetchPaperById, savePaperInDb } from '@/lib/data';

function PaperEditorContent() {
  const { paperId } = useParams();
  const router = useRouter();

  const [paper, setPaper] = useState(null);
  const [loading, setLoading] = useState(true);
  const [settings, setSettings] = useState(null);
  const [sections, setSections] = useState([]);
  const [questions, setQuestions] = useState([]);
  const [saving, setSaving] = useState(false);
  const [saved, setSaved] = useState(false);
  const [error, setError] = useState('');

  useEffect(() => {
    let active = true;
    fetchPaperById(paperId)
      .then((loaded) => {
        if (!active) return;
        setPaper(loaded);
        if (loaded) {
          setSettings({
            title: loaded.title,
            year: loaded.year,
            difficulty: loaded.difficulty,
            timerMode: loaded.timerMode,
            durationMin: loaded.durationMin,
          });
          setSections(loaded.sections.map((s) => ({ ...s })));
          setQuestions(loaded.questions.map((q) => ({ ...q, options: [...q.options] })));
        }
      })
      .catch((err) => {
        if (active) setError(err?.message || 'Failed to load paper.');
      })
      .finally(() => {
        if (active) setLoading(false);
      });
    return () => {
      active = false;
    };
  }, [paperId]);

  if (loading) {
    return (
      <Guard role="admin">
        <SiteHeader />
        <main className="page">
          <p className="lede">Loading paper…</p>
        </main>
      </Guard>
    );
  }

  if (!paper || !settings) {
    return (
      <Guard role="admin">
        <SiteHeader />
        <main className="page">
          <Link href="/admin" className="back-link">← All papers</Link>
          <p className="lede">Paper not found.</p>
        </main>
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

  const addQuestion = () => {
    const defaultSectionId = sections[0]?.id || '';
    setQuestions((prev) => [
      ...prev,
      {
        id: `${paperId}-q-${Date.now().toString(36)}`,
        sectionId: defaultSectionId,
        text: 'New question',
        options: ['Option A', 'Option B', 'Option C', 'Option D'],
        answer: 0,
        marks: 1,
      },
    ]);
  };

  const save = async () => {
    setSaving(true);
    setError('');
    try {
      await savePaperInDb({
        paperId,
        settings,
        sections,
        questions,
      });
      setSaved(true);
      setTimeout(() => setSaved(false), 2400);
    } catch (err) {
      setError(err?.message || 'Failed to save changes.');
    } finally {
      setSaving(false);
    }
  };

  const handleDelete = async () => {
    setSaving(true);
    setError('');
    try {
      await deletePaperInDb(paperId);
      router.push('/admin');
    } catch (err) {
      setError(err?.message || 'Failed to delete paper.');
      setSaving(false);
    }
  };

  return (
    <Guard role="admin">
      <SiteHeader />
      <main className="page">
        <Link href="/admin" className="back-link">← All papers</Link>

        {error && (
          <div className="db-banner" role="alert">
            {error}
          </div>
        )}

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
                  type="button"
                  className={settings.timerMode === 'total' ? 'on' : ''}
                  onClick={() => patchSettings({ timerMode: 'total' })}
                >
                  Total
                </button>
                <button
                  type="button"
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
                    type="button"
                    className="icon-btn"
                    onClick={() => setSections((prev) => prev.filter((_, idx) => idx !== i))}
                    aria-label="Remove section"
                  >
                    ×
                  </button>
                </div>
              ))}
              <button
                type="button"
                className="btn btn-ghost btn-xs"
                onClick={() =>
                  setSections((prev) => [
                    ...prev,
                    { id: `${paperId}-s-${Date.now().toString(36)}`, name: 'New section', durationMin: 10 },
                  ])
                }
              >
                + Add section
              </button>
            </div>

            <div className="field">
              <button
                type="button"
                className="btn btn-ghost btn-xs btn-danger"
                onClick={handleDelete}
                disabled={saving}
              >
                Delete paper
              </button>
            </div>
          </aside>

          <section className="split-main">
            <div className="split-head">
              <p className="eyebrow">Questions</p>
              <div className="admin-actions">
                <span className="mono muted">{questions.length} total</span>
                <button type="button" className="btn btn-ghost btn-xs" onClick={addQuestion}>
                  + Add question
                </button>
              </div>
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
                      <label>Image URL (optional)</label>
                      <input
                        className="input"
                        placeholder="/images/..."
                        value={q.imageUrl || ''}
                        onChange={(e) => patchQuestion(i, { imageUrl: e.target.value })}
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
                            type="button"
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

                    <div>
                      <button
                        type="button"
                        className="btn btn-ghost btn-xs btn-danger"
                        onClick={() =>
                          setQuestions((prev) => prev.filter((_, idx) => idx !== i))
                        }
                      >
                        Remove question
                      </button>
                    </div>
                  </div>
                </details>
              ))}
            </div>

            <div className="save-bar">
              <span className="mono muted">
                {saved ? 'Saved to database ✓' : 'Changes will be saved to Supabase'}
              </span>
              <button
                type="button"
                className="btn btn-primary"
                onClick={save}
                disabled={saving}
              >
                {saving ? 'Saving…' : saved ? 'Saved ✓' : 'Save changes'}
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
    <Suspense fallback={<div className="boot" />}>
      <PaperEditorContent />
    </Suspense>
  );
}
