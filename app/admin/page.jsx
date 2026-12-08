// app/admin/page.jsx
'use client';

import { useCallback, useEffect, useState } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import SiteHeader from '@/components/SiteHeader';
import Guard from '@/components/Guard';
import {
  createExamInDb,
  createPaperInDb,
  fetchAdminOverview,
} from '@/lib/data';

export default function AdminPage() {
  const router = useRouter();
  const [exams, setExams] = useState([]);
  const [papers, setPapers] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');

  const [showNewPaper, setShowNewPaper] = useState(false);
  const [showNewExam, setShowNewExam] = useState(false);

  const [examForm, setExamForm] = useState({
    code: '',
    name: '',
    blurb: '',
    accentColor: '#2952cc',
  });

  const [paperForm, setPaperForm] = useState({
    examId: '',
    title: '',
    year: 2026,
    difficulty: 'Moderate',
    timerMode: 'total',
    durationMin: 30,
    sectionName: 'General',
  });
  const [saving, setSaving] = useState(false);

  const load = useCallback(async () => {
    try {
      const data = await fetchAdminOverview();
      setExams(data.exams);
      setPapers(data.papers);
      setPaperForm((prev) => ({
        ...prev,
        examId: prev.examId || data.exams[0]?.id || '',
        year: new Date().getFullYear(),
      }));
      setError('');
    } catch (err) {
      setError(err?.message || 'Failed to load admin overview.');
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    let active = true;
    fetchAdminOverview()
      .then((data) => {
        if (!active) return;
        setExams(data.exams);
        setPapers(data.papers);
        setPaperForm((prev) => ({
          ...prev,
          examId: prev.examId || data.exams[0]?.id || '',
          year: new Date().getFullYear(),
        }));
        setError('');
      })
      .catch((err) => {
        if (!active) return;
        setError(err?.message || 'Failed to load admin overview.');
      })
      .finally(() => {
        if (active) setLoading(false);
      });
    return () => {
      active = false;
    };
  }, []);

  const totalQuestions = papers.reduce((n, p) => n + p.questionCount, 0);

  const handleCreateExam = async (e) => {
    e.preventDefault();
    if (!examForm.code.trim() || !examForm.name.trim()) return;
    setSaving(true);
    setError('');
    try {
      const created = await createExamInDb(examForm);
      setExamForm({ code: '', name: '', blurb: '', accentColor: '#2952cc' });
      setShowNewExam(false);
      await load();
      setPaperForm((prev) => ({ ...prev, examId: created.id }));
    } catch (err) {
      setError(err?.message || 'Failed to create examination.');
    } finally {
      setSaving(false);
    }
  };

  const handleCreatePaper = async (e) => {
    e.preventDefault();
    if (!paperForm.examId || !paperForm.title.trim()) return;
    setSaving(true);
    setError('');
    try {
      const created = await createPaperInDb(paperForm);
      setShowNewPaper(false);
      router.push(`/admin/${created.id}`);
    } catch (err) {
      setError(err?.message || 'Failed to create paper.');
      setSaving(false);
    }
  };

  return (
    <Guard role="admin">
      <SiteHeader />
      <main className="page">
        <Link href="/account" className="back-link">
          ← Account &amp; history
        </Link>

        <header className="page-head">
          <p className="eyebrow">Administration</p>
          <h1 className="display-2">Papers</h1>
          <p className="lede">
            Author examinations, create papers, set timers, and manage questions in Supabase.
          </p>
        </header>

        {error && (
          <div className="db-banner" role="alert">
            {error}
          </div>
        )}

        <div className="stat-grid">
          <div className="stat stat-cobalt">
            <p className="k">Papers</p>
            <p className="v">{papers.length}</p>
          </div>
          <div className="stat stat-ok">
            <p className="k">Questions</p>
            <p className="v">{totalQuestions}</p>
          </div>
          <div className="stat stat-amber">
            <p className="k">Examinations</p>
            <p className="v">{exams.length}</p>
          </div>
          <div className="stat stat-accent">
            <p className="k">Sectional papers</p>
            <p className="v">{papers.filter((p) => p.timerMode === 'sectional').length}</p>
          </div>
        </div>

        <section className="block">
          <div className="block-head">
            <p className="eyebrow">All papers</p>
            <div className="admin-actions">
              <button
                className="btn btn-ghost btn-xs"
                onClick={() => {
                  setShowNewExam((v) => !v);
                  setShowNewPaper(false);
                }}
              >
                {showNewExam ? 'Close' : '+ New exam'}
              </button>
              <button
                className="btn btn-primary btn-xs"
                disabled={exams.length === 0}
                onClick={() => {
                  setShowNewPaper((v) => !v);
                  setShowNewExam(false);
                }}
              >
                {showNewPaper ? 'Close' : '+ New paper'}
              </button>
            </div>
          </div>

          {showNewExam && (
            <form className="admin-panel" onSubmit={handleCreateExam}>
              <div className="field-row">
                <div className="field">
                  <label>Code</label>
                  <input
                    className="input"
                    placeholder="e.g. JEE"
                    value={examForm.code}
                    onChange={(e) => setExamForm((s) => ({ ...s, code: e.target.value }))}
                    required
                  />
                </div>
                <div className="field">
                  <label>Name</label>
                  <input
                    className="input"
                    placeholder="e.g. JEE — Main Physics & Maths"
                    value={examForm.name}
                    onChange={(e) => setExamForm((s) => ({ ...s, name: e.target.value }))}
                    required
                  />
                </div>
                <div className="field">
                  <label>Accent color</label>
                  <input
                    className="input input-color"
                    type="color"
                    value={examForm.accentColor}
                    onChange={(e) =>
                      setExamForm((s) => ({ ...s, accentColor: e.target.value }))
                    }
                  />
                </div>
              </div>
              <div className="field">
                <label>Description</label>
                <input
                  className="input"
                  placeholder="Short description of the examination"
                  value={examForm.blurb}
                  onChange={(e) => setExamForm((s) => ({ ...s, blurb: e.target.value }))}
                />
              </div>
              <button type="submit" className="btn btn-primary btn-xs" disabled={saving}>
                {saving ? 'Saving…' : 'Create examination'}
              </button>
            </form>
          )}

          {showNewPaper && (
            <form className="admin-panel" onSubmit={handleCreatePaper}>
              <div className="field-row">
                <div className="field">
                  <label>Examination</label>
                  <select
                    className="input"
                    value={paperForm.examId}
                    onChange={(e) => setPaperForm((s) => ({ ...s, examId: e.target.value }))}
                    required
                  >
                    {exams.map((ex) => (
                      <option key={ex.id} value={ex.id}>
                        {ex.code} — {ex.name}
                      </option>
                    ))}
                  </select>
                </div>
                <div className="field">
                  <label>Paper title</label>
                  <input
                    className="input"
                    placeholder="e.g. Full Length Mock"
                    value={paperForm.title}
                    onChange={(e) => setPaperForm((s) => ({ ...s, title: e.target.value }))}
                    required
                  />
                </div>
              </div>
              <div className="field-row">
                <div className="field">
                  <label>Year</label>
                  <input
                    className="input"
                    type="number"
                    value={paperForm.year}
                    onChange={(e) => setPaperForm((s) => ({ ...s, year: e.target.value }))}
                    required
                  />
                </div>
                <div className="field">
                  <label>Difficulty</label>
                  <select
                    className="input"
                    value={paperForm.difficulty}
                    onChange={(e) =>
                      setPaperForm((s) => ({ ...s, difficulty: e.target.value }))
                    }
                  >
                    <option>Easy</option>
                    <option>Moderate</option>
                    <option>Hard</option>
                  </select>
                </div>
                <div className="field">
                  <label>Timer mode</label>
                  <select
                    className="input"
                    value={paperForm.timerMode}
                    onChange={(e) =>
                      setPaperForm((s) => ({ ...s, timerMode: e.target.value }))
                    }
                  >
                    <option value="total">Total</option>
                    <option value="sectional">Sectional</option>
                  </select>
                </div>
                <div className="field">
                  <label>Duration (min)</label>
                  <input
                    className="input"
                    type="number"
                    value={paperForm.durationMin}
                    onChange={(e) =>
                      setPaperForm((s) => ({ ...s, durationMin: e.target.value }))
                    }
                    required
                  />
                </div>
              </div>
              <div className="field">
                <label>Initial section name</label>
                <input
                  className="input"
                  value={paperForm.sectionName}
                  onChange={(e) =>
                    setPaperForm((s) => ({ ...s, sectionName: e.target.value }))
                  }
                  required
                />
              </div>
              <button type="submit" className="btn btn-primary btn-xs" disabled={saving}>
                {saving ? 'Creating…' : 'Create & open editor →'}
              </button>
            </form>
          )}

          {loading ? (
            <p className="empty">Loading papers from database…</p>
          ) : papers.length === 0 ? (
            <p className="empty">No papers found. Click “+ New paper” to create one.</p>
          ) : (
            <div className="table-wrap">
              <table className="table">
              <thead>
                <tr>
                  <th>Exam</th>
                  <th>Paper</th>
                  <th>Questions</th>
                  <th>Timer</th>
                  <th />
                </tr>
              </thead>
              <tbody>
                {papers.map((p) => (
                  <tr key={p.id}>
                    <td className="mono muted">{p.examCode}</td>
                    <td>
                      <span className="row-title">{p.title}</span>
                      <span className="row-sub mono">
                        {p.year} · {p.difficulty}
                      </span>
                    </td>
                    <td className="mono">{p.questionCount}</td>
                    <td>
                      <span className="pill">{p.timerMode}</span>{' '}
                      <span className="mono muted">{p.durationMin} min</span>
                    </td>
                    <td className="ta-right">
                      <Link href={`/admin/${p.id}`} className="paper-go">
                        Edit →
                      </Link>
                    </td>
                  </tr>
                ))}
              </tbody>
              </table>
            </div>
          )}
        </section>
      </main>
    </Guard>
  );
}
